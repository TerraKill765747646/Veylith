--[[
	Veylith (VLTH) :: Public Caching Loader
	------------------------------------------------------------------------------------------------
	Intended for PUBLIC / open-source Roblox scripts.
	For PRIVATE / OBFUSCATED hubs (Luraph / MoonSec / Prometheus), DO NOT use this loader:
	embed `dist/Veylith.luau` directly into your hub before obfuscation instead.

	Features:
	  * Smart local disk cache in `VeylithCache/loader/` (`Veylith.luau` + `version.txt`)
	  * Checks remote `version.txt`; falls back silently to local cache if GitHub/network is down
	  * Validates downloaded code with `loadstring(code)` BEFORE writing to disk (blocks 404/HTML)
	  * Falls back cleanly to in-memory `loadstring(game:HttpGet(...))` if filesystem APIs are absent
]]

-- Configure your fork / repository raw base URL (must end with `/`):
local REPO_BASE_URL = "https://raw.githubusercontent.com/TerraKill765747646/Veylith/main/"
local BUNDLE_PATH = "dist/Veylith.luau"
local VERSION_PATH = "version.txt"

local CACHE_ROOT = "VeylithCache"
local CACHE_DIR = CACHE_ROOT .. "/loader"
local CACHE_FILE = CACHE_DIR .. "/Veylith.luau"
local VERSION_FILE = CACHE_DIR .. "/version.txt"

-- Optional runtime overrides when invoked with a config table: loader({ BaseUrl = "...", ForceRefresh = true })
local loaderArgs = ...
local baseUrl = REPO_BASE_URL
local forceRefresh = false
if type(loaderArgs) == "table" then
	if type(loaderArgs.BaseUrl) == "string" and loaderArgs.BaseUrl ~= "" then
		baseUrl = loaderArgs.BaseUrl
		if string.sub(baseUrl, -1) ~= "/" then
			baseUrl = baseUrl .. "/"
		end
	end
	forceRefresh = loaderArgs.ForceRefresh == true
end

local BUNDLE_URL = baseUrl .. BUNDLE_PATH
local VERSION_URL = baseUrl .. VERSION_PATH

local SCRIPT_ENV = getfenv()
local function GetEnvFn(name: string): any
	if type(SCRIPT_ENV) == "table" and SCRIPT_ENV[name] ~= nil then
		return SCRIPT_ENV[name]
	end
	local ok, env0 = pcall(function()
		return getfenv(0)
	end)
	if ok and type(env0) == "table" then
		return env0[name]
	end
	return nil
end

local isfileFn = GetEnvFn("isfile")
local readfileFn = GetEnvFn("readfile")
local writefileFn = GetEnvFn("writefile")
local isfolderFn = GetEnvFn("isfolder")
local makefolderFn = GetEnvFn("makefolder")
local loadstringFn = GetEnvFn("loadstring")
local requestFn = GetEnvFn("request") or GetEnvFn("http_request")

if type(loadstringFn) ~= "function" then
	error("[Veylith Loader] Executor does not provide loadstring.", 2)
end

local hasFs = type(isfileFn) == "function"
	and type(readfileFn) == "function"
	and type(writefileFn) == "function"

local function Trim(s: any): string
	if type(s) ~= "string" then
		return ""
	end
	local trimmed = string.match(s, "^%s*(.-)%s*$")
	return trimmed or ""
end

local function UrlEncode(s: string): string
	local clean = Trim(s)
	local encoded = string.gsub(clean, "([^%w%-_%.~])", function(c)
		return string.format("%%%02X", string.byte(c))
	end)
	return encoded
end

local function WithCacheBuster(url: string, key: string, val: string): string
	local sep = if string.find(url, "?", 1, true) then "&" else "?"
	return url .. sep .. key .. "=" .. UrlEncode(val)
end

local function EnsureCacheFolders(): boolean
	if not hasFs then
		return false
	end
	if type(isfolderFn) ~= "function" or type(makefolderFn) ~= "function" then
		return false
	end
	local ok1, ex1 = pcall(isfolderFn, CACHE_ROOT)
	if not (ok1 and ex1 == true) then
		local mk1 = pcall(makefolderFn, CACHE_ROOT)
		if not mk1 then
			return false
		end
	end
	local ok2, ex2 = pcall(isfolderFn, CACHE_DIR)
	if not (ok2 and ex2 == true) then
		local mk2 = pcall(makefolderFn, CACHE_DIR)
		if not mk2 then
			return false
		end
	end
	return true
end

local function SafeReadFile(path: string): string?
	if not hasFs then
		return nil
	end
	local okEx, exists = pcall(isfileFn, path)
	if not (okEx and exists == true) then
		return nil
	end
	local okRead, content = pcall(readfileFn, path)
	if okRead and type(content) == "string" and content ~= "" then
		return content
	end
	return nil
end

local function HttpGetText(url: string): string?
	local ok, body = pcall(function()
		return game:HttpGet(url)
	end)
	if ok and type(body) == "string" and #body > 0 then
		return body
	end
	if type(requestFn) == "function" then
		local okReq, res = pcall(requestFn, { Url = url, Method = "GET" })
		if okReq and type(res) == "table" then
			local status = tonumber(res.StatusCode)
			local resBody = res.Body
			if (status == nil or (status >= 200 and status < 300)) and type(resBody) == "string" and #resBody > 0 then
				return resBody
			end
		end
	end
	return nil
end

local function LooksLikeHtmlOrError(text: string): boolean
	local head = string.lower(string.sub(Trim(text), 1, 64))
	if string.find(head, "<!doctype", 1, true)
		or string.find(head, "<html", 1, true)
		or string.find(head, "404: not found", 1, true) then
		return true
	end
	return false
end

local function CompileBundle(code: string?): ((() -> any)?, string?)
	if type(code) ~= "string" or #code < 256 then
		return nil, "Empty or truncated bundle payload"
	end
	if LooksLikeHtmlOrError(code) then
		return nil, "Remote endpoint returned HTML/404 instead of Luau bundle"
	end
	local fn, err = loadstringFn(code)
	if type(fn) ~= "function" then
		return nil, tostring(err or "Luau syntax validation failed")
	end
	return fn, nil
end

local function IsValidVersion(ver: string): boolean
	if ver == "" or #ver > 32 then
		return false
	end
	if string.find(ver, "<", 1, true) or string.find(ver, "\n", 1, true) then
		return false
	end
	return string.match(ver, "^[%w%.%-_]+$") ~= nil
end

-- 1) Read local disk cache (if filesystem APIs exist)
local localVersion = ""
local cachedCode: string? = nil
local cacheReady = EnsureCacheFolders()
local cacheFilePath = if cacheReady then CACHE_FILE else "veylith_loader_bundle.luau"
local versionFilePath = if cacheReady then VERSION_FILE else "veylith_loader_version.txt"

if hasFs then
	localVersion = Trim(SafeReadFile(versionFilePath))
	cachedCode = SafeReadFile(cacheFilePath)
end

-- 2) Query remote version.txt with timestamp cache-buster (bypasses GitHub's 5-min CDN cache!)
local remoteVersion = ""
local rawRemoteVer = HttpGetText(WithCacheBuster(VERSION_URL, "t", tostring(os.time())))
if rawRemoteVer then
	local parsed = Trim(rawRemoteVer)
	if IsValidVersion(parsed) then
		remoteVersion = parsed
	end
end

-- 3) Decide whether we need to download a fresh bundle
local needDownload = forceRefresh
	or (cachedCode == nil)
	or (remoteVersion ~= "" and remoteVersion ~= localVersion)

local function ResolveFreshBundleUrl(): string
	if remoteVersion ~= "" then
		return WithCacheBuster(BUNDLE_URL, "v", remoteVersion)
	end
	return WithCacheBuster(BUNDLE_URL, "t", tostring(os.time()))
end

if needDownload then
	local downloaded = HttpGetText(ResolveFreshBundleUrl())
	local compiledFn, compileErr = CompileBundle(downloaded)
	if compiledFn and downloaded then
		-- Validated Luau code -> safe to persist to disk cache
		if hasFs then
			pcall(writefileFn, cacheFilePath, downloaded)
			if remoteVersion ~= "" then
				pcall(writefileFn, versionFilePath, remoteVersion)
			end
		end
		return compiledFn()
	end

	-- Download or validation failed -> fall back cleanly to valid local cache if available
	if cachedCode then
		local cachedFn = CompileBundle(cachedCode)
		if cachedFn then
			return cachedFn()
		end
	end

	error("[Veylith Loader] Failed to load dist/Veylith.luau: " .. tostring(compileErr or "Network error"), 2)
end

-- 4) Use up-to-date local cache (validate before executing; re-download if corrupted)
local cachedFn = CompileBundle(cachedCode)
if cachedFn then
	return cachedFn()
end

local freshCode = HttpGetText(ResolveFreshBundleUrl())
local freshFn, freshErr = CompileBundle(freshCode)
if freshFn and freshCode then
	if hasFs then
		pcall(writefileFn, cacheFilePath, freshCode)
		if remoteVersion ~= "" then
			pcall(writefileFn, versionFilePath, remoteVersion)
		end
	end
	return freshFn()
end

error("[Veylith Loader] Cache corrupted and re-download failed: " .. tostring(freshErr or "Network error"), 2)
