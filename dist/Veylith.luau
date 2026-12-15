--!nocheck
--[[
    Veylith (VLTH) UI Library - Standalone Obfuscation-Ready Bundle
    Built automatically by build.py from src/*.luau
    * Embedded Lucide PNG icon atlas (Base64 -> writefile -> getcustomasset)
    * Zero runtime loadstring / zero code HttpGet / zero Unicode emoji
    * Private closure state & table.freeze public facade
    * Default Theme: Crimson Crystal (Obsidian Glass + Living Ruby Facets)
]]

return (function()
  local __vlth_modules = {}
  local __vlth_cache = {}
  local __vlth_loading = {}

  local function __vlth_import(id)
    id = id:gsub('%.luau$', '')
    local cached = __vlth_cache[id]
    if cached ~= nil then
      return cached
    end
    local loader = __vlth_modules[id]
    if not loader then
      error('[Veylith] Missing bundled module: ' .. tostring(id), 2)
    end
    if __vlth_loading[id] then
      error('[Veylith] Circular module require: ' .. tostring(id), 2)
    end
    __vlth_loading[id] = true
    local res = loader(__vlth_import)
    __vlth_loading[id] = nil
    __vlth_cache[id] = if res == nil then true else res
    return __vlth_cache[id]
  end

  -- ============================================================================
  -- Module: src/Theme
  -- ============================================================================
  __vlth_modules["src/Theme"] = function(...)
    -- Veylith (VLTH) :: Theme Engine
    -- Default palette: Crimson Crystal (Dense Obsidian Glass + Ruby Facets)

    local TweenService = game:GetService("TweenService")

    export type Palette = {
    	Background: Color3,
    	Sidebar: Color3,
    	TopBar: Color3,
    	Surface: Color3,
    	SurfaceHover: Color3,
    	SurfaceActive: Color3,
    	Elevated: Color3,
    	Muted: Color3,
    	Stroke: Color3,
    	StrokeHover: Color3,
    	Accent: Color3,
    	AccentBright: Color3,
    	AccentDark: Color3,
    	AccentGlow: Color3,
    	AccentHover: Color3,
    	AccentActive: Color3,
    	AccentText: Color3,
    	Text: Color3,
    	SubText: Color3,
    	Disabled: Color3,
    	DisabledText: Color3,
    	Success: Color3,
    	Warning: Color3,
    	Error: Color3,
    	DangerHover: Color3,
    	DangerActive: Color3,
    	Info: Color3,
    	WindowTransparency: number?,
    	CardTransparency: number?,
    	DefaultMotion: string?,
    	Motif: string?,
    }

    export type MotionProfile = {
    	Duration: number,
    	OpenDuration: number,
    	CloseDuration: number,
    	Fast: number,
    	Slow: number,
    	Style: Enum.EasingStyle,
    	OpenStyle: Enum.EasingStyle,
    	CloseStyle: Enum.EasingStyle,
    	Direction: Enum.EasingDirection,
    	ColorStyle: Enum.EasingStyle,
    	SlideOffset: number,
    	TabSlideOffset: number,
    }

    local Theme: { [string]: any } = {
    	Palettes = {} :: { [string]: Palette },
    	Motions = {} :: { [string]: MotionProfile },
    	PaletteName = "CrimsonCrystal",
    	MotionName = "Crystal",
    	AccentOverride = nil :: Color3?,
    	MotifOverride = nil :: string?,
    	WindowTransparencyOverride = nil :: number?,
    }

    local MOTIF_LIST = { "Auto", "Crystal", "Frost", "Amethyst", "Prism", "Filigree", "None" }
    local MOTIF_NORM: { [string]: string } = {
    	auto = "Auto",
    	crystal = "Crystal",
    	frost = "Frost",
    	amethyst = "Amethyst",
    	prism = "Prism",
    	filigree = "Filigree",
    	none = "None",
    }

    -- Strong maps cleaned on Instance.Destroying (prevents Luau GC from evicting unreferenced UIGradient/UIStroke bindings!)
    local Bindings: { [Instance]: { [string]: any } } = {}
    local GradientBindings: { [UIGradient]: (Palette) -> ColorSequence } = {}
    local Listeners: { [(string, string) -> ()]: boolean } = {}
    local ActiveColorTweens: { [Instance]: { [string]: Tween } } = setmetatable({}, { __mode = "k" }) :: any

    local function MixColor(a: Color3, b: Color3, alpha: number): Color3
    	return Color3.new(
    		a.R + (b.R - a.R) * alpha,
    		a.G + (b.G - a.G) * alpha,
    		a.B + (b.B - a.B) * alpha
    	)
    end

    local function Luminance(c: Color3): number
    	return 0.2126 * c.R + 0.7152 * c.G + 0.0722 * c.B
    end

    local function DeriveTokens(palette: { [string]: any }, overrides: { [string]: boolean })
    	local isLight = Luminance(palette.Background) > 0.5
    	local liftTarget = if isLight then Color3.fromRGB(20, 14, 18) else Color3.fromRGB(255, 255, 255)
    	local pressTarget = if isLight then Color3.fromRGB(12, 8, 12) else Color3.fromRGB(0, 0, 0)

    	if not overrides.Sidebar then
    		palette.Sidebar = MixColor(palette.Background, palette.Surface, 0.22)
    	end
    	if not overrides.TopBar then
    		palette.TopBar = MixColor(palette.Background, palette.Surface, 0.42)
    	end
    	if not overrides.Muted then
    		palette.Muted = MixColor(palette.Background, palette.Surface, if isLight then 0.35 else 0.45)
    	end
    	if not overrides.SurfaceHover then
    		palette.SurfaceHover = MixColor(palette.Surface, palette.Elevated, 0.65)
    	end
    	if not overrides.SurfaceActive then
    		palette.SurfaceActive = MixColor(palette.Surface, palette.Background, 0.38)
    	end
    	if not overrides.StrokeHover then
    		palette.StrokeHover = MixColor(palette.Stroke, palette.Accent, 0.42)
    	end
    	if not overrides.AccentBright then
    		palette.AccentBright = MixColor(palette.Accent, Color3.fromRGB(255, 255, 255), 0.14)
    	end
    	if not overrides.AccentDark then
    		palette.AccentDark = MixColor(palette.Accent, Color3.fromRGB(0, 0, 0), 0.42)
    	end
    	if not overrides.AccentGlow then
    		palette.AccentGlow = MixColor(palette.Accent, Color3.fromRGB(255, 255, 255), 0.58)
    	end
    	if not overrides.AccentHover then
    		palette.AccentHover = MixColor(palette.Accent, liftTarget, if isLight then 0.1 else 0.14)
    	end
    	if not overrides.AccentActive then
    		palette.AccentActive = MixColor(palette.Accent, pressTarget, 0.2)
    	end
    	if not overrides.DangerHover then
    		palette.DangerHover = MixColor(palette.Error, liftTarget, 0.14)
    	end
    	if not overrides.DangerActive then
    		palette.DangerActive = MixColor(palette.Error, pressTarget, 0.22)
    	end
    	if not overrides.Disabled then
    		palette.Disabled = MixColor(palette.Background, palette.Surface, 0.3)
    	end
    	if not overrides.DisabledText then
    		palette.DisabledText = MixColor(palette.SubText, palette.Surface, 0.42)
    	end
    	if not overrides.WindowTransparency then
    		palette.WindowTransparency = 0.04
    	end
    	if not overrides.CardTransparency then
    		palette.CardTransparency = 0.02
    	end
    	if type(palette.Motif) ~= "string" or palette.Motif == "" then
    		palette.Motif = "Crystal"
    	end
    end

    ----------------------------------------------------------------------------------------------------
    -- Built-in Crystal Palettes (Dense obsidian surfaces so 3D world nametags don't bleed through)
    ----------------------------------------------------------------------------------------------------

    Theme.Palettes.CrimsonCrystal = {
    	Background = Color3.fromRGB(10, 8, 10),         -- #0A080A
    	Sidebar = Color3.fromRGB(13, 9, 12),            -- #0D090C
    	TopBar = Color3.fromRGB(15, 11, 14),            -- #0F0B0E
    	Surface = Color3.fromRGB(21, 16, 20),           -- #151014
    	SurfaceHover = Color3.fromRGB(30, 21, 27),      -- #1E151B
    	SurfaceActive = Color3.fromRGB(17, 12, 16),     -- #110C10
    	Elevated = Color3.fromRGB(27, 18, 24),          -- #1B1218
    	Muted = Color3.fromRGB(16, 11, 15),             -- #100B0F
    	Stroke = Color3.fromRGB(60, 35, 48),            -- #3C2330
    	StrokeHover = Color3.fromRGB(136, 50, 80),      -- #883250
    	Accent = Color3.fromRGB(225, 29, 72),           -- #E11D48
    	AccentBright = Color3.fromRGB(255, 42, 85),     -- #FF2A55
    	AccentDark = Color3.fromRGB(136, 19, 55),       -- #881337
    	AccentGlow = Color3.fromRGB(253, 164, 175),     -- #FDA4AF
    	AccentHover = Color3.fromRGB(244, 52, 94),
    	AccentActive = Color3.fromRGB(184, 20, 58),
    	AccentText = Color3.fromRGB(255, 248, 250),
    	Text = Color3.fromRGB(246, 238, 241),
    	SubText = Color3.fromRGB(166, 142, 154),
    	Disabled = Color3.fromRGB(14, 10, 13),
    	DisabledText = Color3.fromRGB(104, 86, 96),
    	Success = Color3.fromRGB(52, 211, 153),
    	Warning = Color3.fromRGB(251, 191, 36),
    	Error = Color3.fromRGB(239, 48, 84),
    	DangerHover = Color3.fromRGB(255, 68, 102),
    	DangerActive = Color3.fromRGB(190, 28, 58),
    	Info = Color3.fromRGB(96, 165, 250),
    	WindowTransparency = 0.04,
    	CardTransparency = 0.02,
    	DefaultMotion = "Crystal",
    	Motif = "Crystal",
    }

    Theme.Palettes.AmethystShard = {
    	Background = Color3.fromRGB(10, 9, 15),
    	Sidebar = Color3.fromRGB(13, 11, 20),
    	TopBar = Color3.fromRGB(15, 13, 24),
    	Surface = Color3.fromRGB(20, 17, 32),
    	SurfaceHover = Color3.fromRGB(29, 24, 46),
    	SurfaceActive = Color3.fromRGB(16, 14, 26),
    	Elevated = Color3.fromRGB(27, 22, 43),
    	Muted = Color3.fromRGB(15, 13, 25),
    	Stroke = Color3.fromRGB(56, 46, 90),
    	StrokeHover = Color3.fromRGB(112, 84, 180),
    	Accent = Color3.fromRGB(147, 82, 245),
    	AccentBright = Color3.fromRGB(174, 116, 255),
    	AccentDark = Color3.fromRGB(76, 36, 148),
    	AccentGlow = Color3.fromRGB(216, 184, 255),
    	AccentHover = Color3.fromRGB(164, 104, 255),
    	AccentActive = Color3.fromRGB(118, 60, 212),
    	AccentText = Color3.fromRGB(252, 250, 255),
    	Text = Color3.fromRGB(242, 239, 252),
    	SubText = Color3.fromRGB(158, 150, 186),
    	Disabled = Color3.fromRGB(14, 12, 22),
    	DisabledText = Color3.fromRGB(98, 92, 124),
    	Success = Color3.fromRGB(52, 211, 153),
    	Warning = Color3.fromRGB(251, 191, 36),
    	Error = Color3.fromRGB(239, 68, 92),
    	DangerHover = Color3.fromRGB(252, 92, 114),
    	DangerActive = Color3.fromRGB(194, 44, 68),
    	Info = Color3.fromRGB(96, 165, 250),
    	WindowTransparency = 0.04,
    	CardTransparency = 0.02,
    	DefaultMotion = "Crystal",
    	Motif = "Amethyst",
    }

    Theme.Palettes.SapphireFrost = {
    	Background = Color3.fromRGB(8, 11, 17),
    	Sidebar = Color3.fromRGB(10, 14, 22),
    	TopBar = Color3.fromRGB(12, 17, 26),
    	Surface = Color3.fromRGB(16, 22, 34),
    	SurfaceHover = Color3.fromRGB(23, 32, 49),
    	SurfaceActive = Color3.fromRGB(13, 18, 28),
    	Elevated = Color3.fromRGB(22, 30, 46),
    	Muted = Color3.fromRGB(12, 17, 27),
    	Stroke = Color3.fromRGB(40, 58, 90),
    	StrokeHover = Color3.fromRGB(74, 120, 192),
    	Accent = Color3.fromRGB(56, 144, 248),
    	AccentBright = Color3.fromRGB(92, 172, 255),
    	AccentDark = Color3.fromRGB(24, 72, 148),
    	AccentGlow = Color3.fromRGB(168, 216, 255),
    	AccentHover = Color3.fromRGB(80, 162, 255),
    	AccentActive = Color3.fromRGB(38, 118, 218),
    	AccentText = Color3.fromRGB(248, 252, 255),
    	Text = Color3.fromRGB(236, 243, 252),
    	SubText = Color3.fromRGB(142, 162, 192),
    	Disabled = Color3.fromRGB(11, 15, 24),
    	DisabledText = Color3.fromRGB(88, 104, 130),
    	Success = Color3.fromRGB(52, 211, 153),
    	Warning = Color3.fromRGB(251, 191, 36),
    	Error = Color3.fromRGB(239, 68, 92),
    	DangerHover = Color3.fromRGB(252, 92, 114),
    	DangerActive = Color3.fromRGB(194, 44, 68),
    	Info = Color3.fromRGB(96, 186, 255),
    	WindowTransparency = 0.04,
    	CardTransparency = 0.02,
    	DefaultMotion = "Crystal",
    	Motif = "Frost",
    }

    Theme.Palettes.EmeraldPrism = {
    	Background = Color3.fromRGB(7, 13, 12),
    	Sidebar = Color3.fromRGB(9, 17, 15),
    	TopBar = Color3.fromRGB(11, 20, 18),
    	Surface = Color3.fromRGB(14, 25, 22),
    	SurfaceHover = Color3.fromRGB(20, 36, 31),
    	SurfaceActive = Color3.fromRGB(11, 20, 18),
    	Elevated = Color3.fromRGB(19, 34, 30),
    	Muted = Color3.fromRGB(10, 19, 17),
    	Stroke = Color3.fromRGB(36, 66, 57),
    	StrokeHover = Color3.fromRGB(58, 130, 104),
    	Accent = Color3.fromRGB(16, 196, 134),
    	AccentBright = Color3.fromRGB(52, 224, 164),
    	AccentDark = Color3.fromRGB(10, 96, 68),
    	AccentGlow = Color3.fromRGB(148, 244, 208),
    	AccentHover = Color3.fromRGB(40, 216, 154),
    	AccentActive = Color3.fromRGB(12, 164, 112),
    	AccentText = Color3.fromRGB(6, 22, 16),
    	Text = Color3.fromRGB(234, 248, 242),
    	SubText = Color3.fromRGB(134, 172, 158),
    	Disabled = Color3.fromRGB(9, 17, 15),
    	DisabledText = Color3.fromRGB(82, 112, 102),
    	Success = Color3.fromRGB(52, 211, 153),
    	Warning = Color3.fromRGB(251, 191, 36),
    	Error = Color3.fromRGB(239, 68, 92),
    	DangerHover = Color3.fromRGB(252, 92, 114),
    	DangerActive = Color3.fromRGB(194, 44, 68),
    	Info = Color3.fromRGB(96, 165, 250),
    	WindowTransparency = 0.04,
    	CardTransparency = 0.02,
    	DefaultMotion = "Crystal",
    	Motif = "Prism",
    }

    Theme.Palettes.ObsidianGold = {
    	Background = Color3.fromRGB(12, 10, 8),
    	Sidebar = Color3.fromRGB(16, 13, 10),
    	TopBar = Color3.fromRGB(19, 16, 12),
    	Surface = Color3.fromRGB(24, 20, 15),
    	SurfaceHover = Color3.fromRGB(34, 28, 21),
    	SurfaceActive = Color3.fromRGB(19, 16, 12),
    	Elevated = Color3.fromRGB(32, 26, 19),
    	Muted = Color3.fromRGB(18, 15, 11),
    	Stroke = Color3.fromRGB(68, 56, 40),
    	StrokeHover = Color3.fromRGB(148, 112, 54),
    	Accent = Color3.fromRGB(242, 176, 52),
    	AccentBright = Color3.fromRGB(255, 202, 88),
    	AccentDark = Color3.fromRGB(134, 88, 18),
    	AccentGlow = Color3.fromRGB(255, 232, 172),
    	AccentHover = Color3.fromRGB(252, 194, 78),
    	AccentActive = Color3.fromRGB(206, 144, 34),
    	AccentText = Color3.fromRGB(20, 14, 4),
    	Text = Color3.fromRGB(248, 243, 234),
    	SubText = Color3.fromRGB(172, 158, 138),
    	Disabled = Color3.fromRGB(15, 13, 10),
    	DisabledText = Color3.fromRGB(108, 98, 84),
    	Success = Color3.fromRGB(52, 211, 153),
    	Warning = Color3.fromRGB(251, 191, 36),
    	Error = Color3.fromRGB(239, 68, 84),
    	DangerHover = Color3.fromRGB(252, 92, 108),
    	DangerActive = Color3.fromRGB(194, 44, 58),
    	Info = Color3.fromRGB(96, 165, 250),
    	WindowTransparency = 0.04,
    	CardTransparency = 0.02,
    	DefaultMotion = "Crystal",
    	Motif = "Filigree",
    }

    ----------------------------------------------------------------------------------------------------
    -- Snappy Motion Profiles (Exponential / Quint Out — crisp & responsive)
    ----------------------------------------------------------------------------------------------------

    Theme.Motions.Crystal = {
    	Duration = 0.18,
    	OpenDuration = 0.18,
    	CloseDuration = 0.13,
    	Fast = 0.12,
    	Slow = 0.24,
    	Style = Enum.EasingStyle.Quint,
    	OpenStyle = Enum.EasingStyle.Exponential,
    	CloseStyle = Enum.EasingStyle.Quint,
    	Direction = Enum.EasingDirection.Out,
    	ColorStyle = Enum.EasingStyle.Quad,
    	SlideOffset = 10,
    	TabSlideOffset = 6,
    }

    Theme.Motions.Snappy = {
    	Duration = 0.13,
    	OpenDuration = 0.13,
    	CloseDuration = 0.09,
    	Fast = 0.08,
    	Slow = 0.16,
    	Style = Enum.EasingStyle.Quint,
    	OpenStyle = Enum.EasingStyle.Exponential,
    	CloseStyle = Enum.EasingStyle.Quint,
    	Direction = Enum.EasingDirection.Out,
    	ColorStyle = Enum.EasingStyle.Quad,
    	SlideOffset = 8,
    	TabSlideOffset = 4,
    }

    Theme.Motions.Instant = {
    	Duration = 0,
    	OpenDuration = 0,
    	CloseDuration = 0,
    	Fast = 0,
    	Slow = 0,
    	Style = Enum.EasingStyle.Linear,
    	OpenStyle = Enum.EasingStyle.Linear,
    	CloseStyle = Enum.EasingStyle.Linear,
    	Direction = Enum.EasingDirection.Out,
    	ColorStyle = Enum.EasingStyle.Linear,
    	SlideOffset = 0,
    	TabSlideOffset = 0,
    }

    Theme.Current = Theme.Palettes.CrimsonCrystal
    Theme.Motion = Theme.Motions.Crystal

    local TWEENABLE = { Color3 = true, number = true, UDim2 = true, UDim = true, Vector2 = true }

    local function Resolve(value: any): any
    	if type(value) == "function" then
    		return value(Theme.Current)
    	elseif type(value) == "string" then
    		return (Theme.Current :: any)[value]
    	end
    	return value
    end

    local function PlayColorTween(inst: Instance, props: { [string]: any })
    	local m = Theme.Motion
    	if m.Fast <= 0 then
    		local target: any = inst
    		for k, v in props do
    			target[k] = v
    		end
    		return
    	end
    	local map = ActiveColorTweens[inst]
    	if not map then
    		map = {}
    		ActiveColorTweens[inst] = map
    		inst.Destroying:Once(function()
    			local current = ActiveColorTweens[inst]
    			if current then
    				local seen: { [Tween]: boolean } = {}
    				for _, t in current do
    					if not seen[t] then
    						seen[t] = true
    						t:Cancel()
    					end
    				end
    				ActiveColorTweens[inst] = nil
    			end
    		end)
    	end
    	local cancelled: { [Tween]: boolean } = {}
    	for k in props do
    		local prev = map[k]
    		if prev and not cancelled[prev] then
    			cancelled[prev] = true
    			prev:Cancel()
    		end
    	end
    	local tween = TweenService:Create(inst, TweenInfo.new(m.Fast, m.ColorStyle, m.Direction), props)
    	for k in props do
    		map[k] = tween
    	end
    	tween.Completed:Once(function()
    		local current = ActiveColorTweens[inst]
    		if current then
    			for k in props do
    				if current[k] == tween then
    					current[k] = nil
    				end
    			end
    		end
    	end)
    	tween:Play()
    end

    local function Emit(kind: string, name: string)
    	for fn in table.clone(Listeners) do
    		task.spawn(fn, kind, name)
    	end
    end

    function Theme:Bind(inst: Instance, props: { [string]: any }): Instance
    	local binding = Bindings[inst]
    	if not binding then
    		binding = {}
    		Bindings[inst] = binding
    		inst.Destroying:Once(function()
    			Bindings[inst] = nil
    		end)
    	end
    	local target: any = inst
    	for k, v in props do
    		binding[k] = v
    		local resolved = Resolve(v)
    		if resolved ~= nil then
    			target[k] = resolved
    		end
    	end
    	return inst
    end

    function Theme:Unbind(inst: Instance)
    	Bindings[inst] = nil
    	if inst:IsA("UIGradient") then
    		GradientBindings[inst] = nil
    	end
    end

    -- Explicitly binds a UIGradient's ColorSequence to live palette changes (strong ref + Destroying cleanup)
    function Theme:BindGradient(grad: UIGradient, builderFn: (Palette) -> ColorSequence): UIGradient
    	if not GradientBindings[grad] then
    		grad.Destroying:Once(function()
    			GradientBindings[grad] = nil
    		end)
    	end
    	GradientBindings[grad] = builderFn
    	local ok, seq = pcall(builderFn, self.Current)
    	if ok and typeof(seq) == "ColorSequence" then
    		grad.Color = seq
    	end
    	return grad
    end

    function Theme:Refresh(inst: Instance, animate: boolean?)
    	if inst:IsA("UIGradient") then
    		local gradBuilder = GradientBindings[inst]
    		if gradBuilder then
    			local ok, seq = pcall(gradBuilder, self.Current)
    			if ok and typeof(seq) == "ColorSequence" then
    				inst.Color = seq
    			end
    		end
    	end
    	local binding = Bindings[inst]
    	if not binding then
    		return
    	end
    	local goal: { [string]: any } = {}
    	local direct: { [string]: any } = {}
    	for k, v in binding do
    		local resolved = Resolve(v)
    		if resolved ~= nil then
    			if animate and TWEENABLE[typeof(resolved)] then
    				goal[k] = resolved
    			else
    				direct[k] = resolved
    			end
    		end
    	end
    	local target: any = inst
    	for k, v in direct do
    		target[k] = v
    	end
    	if next(goal) ~= nil then
    		PlayColorTween(inst, goal)
    	end
    end

    function Theme:Get(key: string): any
    	return (self.Current :: any)[key]
    end

    function Theme:CrystalSequence(p: Palette?): ColorSequence
    	local pal = p or self.Current
    	return ColorSequence.new({
    		ColorSequenceKeypoint.new(0, pal.AccentGlow),
    		ColorSequenceKeypoint.new(0.28, pal.Accent),
    		ColorSequenceKeypoint.new(0.68, pal.Stroke),
    		ColorSequenceKeypoint.new(1, pal.AccentDark),
    	})
    end

    function Theme:AccentSequence(p: Palette?): ColorSequence
    	local pal = p or self.Current
    	return ColorSequence.new({
    		ColorSequenceKeypoint.new(0, pal.AccentGlow),
    		ColorSequenceKeypoint.new(0.45, pal.AccentBright),
    		ColorSequenceKeypoint.new(1, pal.AccentDark),
    	})
    end

    function Theme:SetMotion(name: string)
    	local motion = self.Motions[name]
    	if not motion then
    		error("[Veylith] Unknown motion profile: " .. tostring(name), 2)
    	end
    	self.Motion = motion
    	self.MotionName = name
    	Emit("Motion", name)
    end

    local function BuildEffectivePalette(base: Palette): Palette
    	local eff: { [string]: any } = table.clone(base)
    	local customAccent: Color3? = Theme.AccentOverride
    	if typeof(customAccent) == "Color3" then
    		local c = customAccent :: Color3
    		local white = Color3.fromRGB(255, 255, 255)
    		local black = Color3.fromRGB(0, 0, 0)
    		local luma = 0.299 * c.R + 0.587 * c.G + 0.114 * c.B
    		eff.Accent = c
    		eff.AccentBright = MixColor(c, white, 0.18)
    		eff.AccentDark = MixColor(c, black, 0.44)
    		eff.AccentGlow = MixColor(c, white, 0.56)
    		eff.AccentHover = MixColor(c, white, 0.14)
    		eff.AccentActive = MixColor(c, black, 0.20)
    		eff.StrokeHover = MixColor(eff.Stroke, c, 0.48)
    		eff.AccentText = if luma > 0.62 then Color3.fromRGB(16, 14, 18) else Color3.fromRGB(252, 250, 255)
    	end
    	if type(Theme.MotifOverride) == "string" and Theme.MotifOverride ~= "" and Theme.MotifOverride ~= "Auto" then
    		eff.Motif = Theme.MotifOverride
    	end
    	if type(Theme.WindowTransparencyOverride) == "number" then
    		eff.WindowTransparency = math.clamp(Theme.WindowTransparencyOverride, 0, 0.35)
    	end
    	return eff :: any
    end

    local function RefreshAllBindings(palette: Palette, animate: boolean)
    	for inst in table.clone(Bindings) do
    		if inst.Parent then
    			Theme:Refresh(inst, animate)
    		else
    			Theme:Refresh(inst, false)
    		end
    	end
    	for grad, builderFn in table.clone(GradientBindings) do
    		local ok, seq = pcall(builderFn, palette)
    		if ok and typeof(seq) == "ColorSequence" then
    			grad.Color = seq
    		end
    	end
    end

    function Theme:SetPalette(name: string, keepMotion: boolean?)
    	local palette = self.Palettes[name]
    	if not palette then
    		error("[Veylith] Unknown palette: " .. tostring(name), 2)
    	end
    	-- Switching palettes clears custom accent override so the chosen palette renders authentically
    	self.AccentOverride = nil
    	self.PaletteName = name
    	local effective = BuildEffectivePalette(palette)
    	self.Current = effective
    	if not keepMotion and palette.DefaultMotion and self.Motions[palette.DefaultMotion] then
    		self:SetMotion(palette.DefaultMotion)
    	end
    	RefreshAllBindings(effective, true)
    	Emit("Palette", name)
    end

    function Theme:SetAccent(color: Color3?)
    	if color ~= nil then
    		assert(typeof(color) == "Color3", "[Veylith] SetAccent expects a Color3 or nil")
    	end
    	self.AccentOverride = color
    	local base = self.Palettes[self.PaletteName] or self.Palettes.CrimsonCrystal
    	local effective = BuildEffectivePalette(base)
    	self.Current = effective
    	RefreshAllBindings(effective, true)
    	Emit("Palette", self.PaletteName)
    end

    function Theme:GetAccent(): Color3
    	return self.Current.Accent
    end

    function Theme:SetMotif(motif: string?)
    	local key = string.lower(tostring(motif or "Auto"))
    	local norm = MOTIF_NORM[key] or "Auto"
    	self.MotifOverride = if norm == "Auto" then nil else norm
    	local base = self.Palettes[self.PaletteName] or self.Palettes.CrimsonCrystal
    	local effective = BuildEffectivePalette(base)
    	self.Current = effective
    	Emit("Palette", self.PaletteName)
    end

    function Theme:GetMotifSetting(): string
    	return self.MotifOverride or "Auto"
    end

    function Theme:ListMotifs(): { string }
    	return table.clone(MOTIF_LIST)
    end

    function Theme:SetWindowTransparency(transparency: number?)
    	if transparency == nil then
    		self.WindowTransparencyOverride = nil
    	else
    		self.WindowTransparencyOverride = math.clamp(tonumber(transparency) or 0.04, 0, 0.35)
    	end
    	local base = self.Palettes[self.PaletteName] or self.Palettes.CrimsonCrystal
    	local effective = BuildEffectivePalette(base)
    	self.Current = effective
    	RefreshAllBindings(effective, true)
    end

    function Theme:GetWindowTransparency(): number
    	return self.Current.WindowTransparency or 0.04
    end

    function Theme:RegisterPalette(name: string, overrides: { [string]: any }): Palette
    	assert(type(name) == "string" and name ~= "", "[Veylith] Palette name must be a non-empty string")
    	assert(type(overrides) == "table", "[Veylith] Palette definition must be a table")
    	local cloned: { [string]: any } = table.clone(self.Palettes.CrimsonCrystal)
    	cloned.DefaultMotion = nil
    	cloned.Motif = "Crystal"
    	local seen: { [string]: boolean } = {}
    	for k, v in overrides do
    		if k == "DefaultMotion" or k == "Motif" then
    			assert(type(v) == "string", "[Veylith] " .. tostring(k) .. " must be a string")
    		elseif k == "WindowTransparency" or k == "CardTransparency" then
    			assert(type(v) == "number", "[Veylith] Transparency key '" .. tostring(k) .. "' must be a number")
    		else
    			assert(typeof(v) == "Color3", "[Veylith] Palette key '" .. tostring(k) .. "' must be a Color3")
    		end
    		cloned[k] = v
    		seen[k] = true
    	end
    	DeriveTokens(cloned, seen)
    	self.Palettes[name] = cloned :: any
    	return cloned :: any
    end

    function Theme:ListPalettes(): { string }
    	local out = {}
    	for name in self.Palettes do
    		table.insert(out, name)
    	end
    	table.sort(out)
    	return out
    end

    function Theme:ListMotions(): { string }
    	local out = {}
    	for name in self.Motions do
    		table.insert(out, name)
    	end
    	table.sort(out)
    	return out
    end

    function Theme:OnChanged(fn: (string, string) -> ())
    	assert(type(fn) == "function", "[Veylith] OnChanged expects a function")
    	Listeners[fn] = true
    	return {
    		Disconnect = function()
    			Listeners[fn] = nil
    		end,
    	}
    end

    function Theme:Clear()
    	local seen: { [Tween]: boolean } = {}
    	for _, map in ActiveColorTweens do
    		for _, tween in map do
    			if not seen[tween] then
    				seen[tween] = true
    				tween:Cancel()
    			end
    		end
    	end
    	table.clear(ActiveColorTweens)
    	table.clear(Bindings)
    	table.clear(GradientBindings)
    	table.clear(Listeners)
    end

    return Theme
  end

  -- ============================================================================
  -- Module: src/Animations
  -- ============================================================================
  __vlth_modules["src/Animations"] = function(...)
    -- Veylith (VLTH) :: Snappy Animation Engine with Permanent Rest-Transparency Cache
    -- * Never overwrites resting transparency during a fade tween (fixes invisible Dropdowns on reopen!)
    -- * Single RenderStepped interpolator per active fade (zero Tween churn, zero CanvasGroup blur, zero UIStroke clipping)

    local Import = ...
    local Theme = Import("src/Theme")

    local TweenService = game:GetService("TweenService")
    local RunService = game:GetService("RunService")
    local UserInputService = game:GetService("UserInputService")

    local Animations: { [string]: any } = {}
    local ActiveTweens: { [Instance]: { [string]: Tween } } = setmetatable({}, { __mode = "k" }) :: any

    type MiniBurstParticle = {
    	Inst: Frame,
    	X: number,
    	Y: number,
    	Vx: number,
    	Vy: number,
    	Rot: number,
    	VRot: number,
    	Life: number,
    	MaxLife: number,
    }
    local miniBurstPool: { MiniBurstParticle } = {}
    local miniBurstConn: RBXScriptConnection? = nil

    -- Permanent resting transparency store per Instance (captured ONCE at rest, NEVER overwritten mid-tween!)
    local PermanentRest: { [Instance]: { [string]: number } } = setmetatable({}, { __mode = "k" }) :: any

    type PropEntry = {
    	Inst: Instance,
    	Prop: string,
    	Rest: number,
    }

    type FadeRecord = {
    	Entries: { PropEntry },
    	State: string, -- "open" | "opening" | "closing" | "closed"
    	Conn: RBXScriptConnection?,
    	Alpha: number,
    }

    local FadeRecords: { [GuiObject]: FadeRecord } = setmetatable({}, { __mode = "k" }) :: any
    local LiveFadeConns: { [RBXScriptConnection]: boolean } = {}

    ----------------------------------------------------------------------------------------------------
    -- Standard Property Tween Helper
    ----------------------------------------------------------------------------------------------------

    function Animations:Info(speed: (number | string)?, style: Enum.EasingStyle?, direction: Enum.EasingDirection?): TweenInfo
    	local m = Theme.Motion
    	local duration: number
    	if type(speed) == "number" then
    		duration = speed
    	elseif speed == "Fast" then
    		duration = m.Fast
    	elseif speed == "Open" then
    		duration = m.OpenDuration
    	elseif speed == "Close" then
    		duration = m.CloseDuration
    	elseif speed == "Slow" then
    		duration = m.Slow
    	else
    		duration = m.Duration
    	end
    	return TweenInfo.new(duration, style or m.Style, direction or m.Direction)
    end

    function Animations:Tween(inst: Instance, props: { [string]: any }, speed: (number | string)?, style: Enum.EasingStyle?, direction: Enum.EasingDirection?): Tween?
    	local info = self:Info(speed, style, direction)
    	if info.Time <= 0 then
    		self:Cancel(inst)
    		local target: any = inst
    		for k, v in props do
    			target[k] = v
    		end
    		return nil
    	end

    	local map = ActiveTweens[inst]
    	if not map then
    		map = {}
    		ActiveTweens[inst] = map
    		inst.Destroying:Once(function()
    			local current = ActiveTweens[inst]
    			if current then
    				local seen: { [Tween]: boolean } = {}
    				for _, t in current do
    					if not seen[t] then
    						seen[t] = true
    						t:Cancel()
    					end
    				end
    				ActiveTweens[inst] = nil
    			end
    		end)
    	end

    	local cancelled: { [Tween]: boolean } = {}
    	for k in props do
    		local prev = map[k]
    		if prev and not cancelled[prev] then
    			cancelled[prev] = true
    			prev:Cancel()
    		end
    	end

    	local tween = TweenService:Create(inst, info, props)
    	for k in props do
    		map[k] = tween
    	end
    	tween.Completed:Once(function()
    		local current = ActiveTweens[inst]
    		if not current then
    			return
    		end
    		for k in props do
    			if current[k] == tween then
    				current[k] = nil
    			end
    		end
    	end)
    	tween:Play()
    	return tween
    end

    function Animations:Cancel(inst: Instance, propName: string?)
    	local map = ActiveTweens[inst]
    	if not map then
    		return
    	end
    	if propName then
    		local prev = map[propName]
    		if prev then
    			prev:Cancel()
    			map[propName] = nil
    		end
    		return
    	end
    	local seen: { [Tween]: boolean } = {}
    	for k, tween in map do
    		if not seen[tween] then
    			seen[tween] = true
    			tween:Cancel()
    		end
    		map[k] = nil
    	end
    end

    ----------------------------------------------------------------------------------------------------
    -- Permanent Rest-Transparency Registry + Slide-Fade Engine
    ----------------------------------------------------------------------------------------------------

    local function StopFadeLoop(rec: FadeRecord)
    	if rec.Conn then
    		LiveFadeConns[rec.Conn] = nil
    		rec.Conn:Disconnect()
    		rec.Conn = nil
    	end
    end

    -- Explicitly records or updates an instance's resting transparency (e.g., active tab button state)
    function Animations:SetRestTransparency(inst: Instance, prop: string, value: number)
    	local store = PermanentRest[inst]
    	if not store then
    		store = {}
    		PermanentRest[inst] = store
    		inst.Destroying:Once(function()
    			PermanentRest[inst] = nil
    		end)
    	end
    	store[prop] = value
    end

    local function CaptureOrReadRest(inst: Instance, prop: string): number?
    	local store = PermanentRest[inst]
    	if store and store[prop] ~= nil then
    		return store[prop]
    	end
    	local currentVal = (inst :: any)[prop]
    	if type(currentVal) == "number" and currentVal < 1 then
    		if not store then
    			store = {}
    			PermanentRest[inst] = store
    			inst.Destroying:Once(function()
    				PermanentRest[inst] = nil
    			end)
    		end
    		store[prop] = currentVal
    		return currentVal
    	end
    	return nil
    end

    local function CollectEntries(root: GuiObject): { PropEntry }
    	local entries: { PropEntry } = {}

    	local function Scan(inst: Instance)
    		if inst:IsA("GuiObject") then
    			local bg = CaptureOrReadRest(inst, "BackgroundTransparency")
    			if bg ~= nil and bg < 1 then
    				table.insert(entries, { Inst = inst, Prop = "BackgroundTransparency", Rest = bg })
    			end
    			if inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then
    				local tx = CaptureOrReadRest(inst, "TextTransparency")
    				if tx ~= nil and tx < 1 then
    					table.insert(entries, { Inst = inst, Prop = "TextTransparency", Rest = tx })
    				end
    			elseif inst:IsA("ImageLabel") or inst:IsA("ImageButton") then
    				local im = CaptureOrReadRest(inst, "ImageTransparency")
    				if im ~= nil and im < 1 then
    					table.insert(entries, { Inst = inst, Prop = "ImageTransparency", Rest = im })
    				end
    			elseif inst:IsA("ScrollingFrame") then
    				local sb = CaptureOrReadRest(inst, "ScrollBarImageTransparency")
    				if sb ~= nil and sb < 1 then
    					table.insert(entries, { Inst = inst, Prop = "ScrollBarImageTransparency", Rest = sb })
    				end
    			end
    		elseif inst:IsA("UIStroke") then
    			local st = CaptureOrReadRest(inst, "Transparency")
    			if st ~= nil and st < 1 then
    				table.insert(entries, { Inst = inst, Prop = "Transparency", Rest = st })
    			end
    		end
    	end

    	local function Walk(parent: Instance)
    		for _, child in parent:GetChildren() do
    			if child:IsA("GuiObject") and not child.Visible then
    				continue
    			end
    			Scan(child)
    			Walk(child)
    		end
    	end

    	Scan(root)
    	Walk(root)
    	return entries
    end

    local function ApplyAlpha(entries: { PropEntry }, visibilityAlpha: number)
    	local inv = 1 - visibilityAlpha
    	for i = 1, #entries do
    		local e = entries[i]
    		local inst = e.Inst
    		if inst.Parent then
    			local target: any = inst
    			target[e.Prop] = e.Rest + (1 - e.Rest) * inv
    		end
    	end
    end

    local function OffsetUDim2(base: UDim2, dx: number, dy: number): UDim2
    	return UDim2.new(base.X.Scale, base.X.Offset + dx, base.Y.Scale, base.Y.Offset + dy)
    end

    -- Immediately hides a container while restoring every child's resting transparency cleanly
    -- (Used when forcefully closing Dropdowns/Popups on Window hide so they NEVER reopen invisible!)
    function Animations:HideImmediate(root: GuiObject, restPos: UDim2?)
    	local rec = FadeRecords[root]
    	if rec then
    		StopFadeLoop(rec)
    		ApplyAlpha(rec.Entries, 1)
    		rec.State = "closed"
    		rec.Alpha = 0
    	end
    	root.Visible = false
    	if restPos then
    		root.Position = restPos
    	end
    end

    -- Smoothly opens a Frame via Position Y-slide (+offsetY -> 0) and permanent cached rest-transparency fade.
    function Animations:FadeSlideIn(
    	root: GuiObject,
    	targetPos: UDim2,
    	offsetY: number?,
    	customDuration: number?,
    	customStyle: Enum.EasingStyle?
    )
    	local m = Theme.Motion
    	local dur = if customDuration ~= nil then customDuration else m.OpenDuration
    	local dy = if offsetY ~= nil then offsetY else m.SlideOffset

    	local rec = FadeRecords[root]
    	if not rec then
    		rec = {
    			Entries = CollectEntries(root),
    			State = "closed",
    			Conn = nil,
    			Alpha = 0,
    		}
    		FadeRecords[root] = rec
    		root.Destroying:Once(function()
    			local current = FadeRecords[root]
    			if current then
    				StopFadeLoop(current)
    				FadeRecords[root] = nil
    			end
    		end)
    	else
    		StopFadeLoop(rec)
    		-- CollectEntries reads PermanentRest (never corrupted by mid-tween 1.0 values) + discovers newly added children
    		rec.Entries = CollectEntries(root)
    		if rec.State == "open" then
    			rec.Alpha = 0
    		end
    	end

    	root.Visible = true
    	if dur <= 0 then
    		rec.State = "open"
    		rec.Alpha = 1
    		root.Position = targetPos
    		ApplyAlpha(rec.Entries, 1)
    		return
    	end

    	local startAlpha = rec.Alpha
    	local startPos = if startAlpha <= 0.01 then OffsetUDim2(targetPos, 0, dy) else root.Position
    	root.Position = startPos
    	ApplyAlpha(rec.Entries, startAlpha)
    	rec.State = "opening"

    	local started = os.clock()
    	local style = customStyle or m.OpenStyle
    	local dir = m.Direction

    	local conn: RBXScriptConnection
    	conn = RunService.RenderStepped:Connect(function()
    		if not root.Parent then
    			StopFadeLoop(rec)
    			return
    		end
    		local t = math.clamp((os.clock() - started) / dur, 0, 1)
    		local eased = TweenService:GetValue(t, style, dir)
    		local visAlpha = startAlpha + (1 - startAlpha) * eased
    		rec.Alpha = visAlpha

    		local curY = startPos.Y.Offset + (targetPos.Y.Offset - startPos.Y.Offset) * eased
    		local curX = startPos.X.Offset + (targetPos.X.Offset - startPos.X.Offset) * eased
    		root.Position = UDim2.new(targetPos.X.Scale, math.round(curX), targetPos.Y.Scale, math.round(curY))
    		ApplyAlpha(rec.Entries, visAlpha)

    		if t >= 1 then
    			StopFadeLoop(rec)
    			rec.State = "open"
    			rec.Alpha = 1
    			root.Position = targetPos
    			ApplyAlpha(rec.Entries, 1)
    		end
    	end)
    	rec.Conn = conn
    	LiveFadeConns[conn] = true
    end

    -- Smoothly closes a Frame via Position Y-slide (0 -> +offsetY) and property fade (Rest -> 1).
    function Animations:FadeSlideOut(
    	root: GuiObject,
    	restPos: UDim2,
    	offsetY: number?,
    	onFinished: (() -> ())?,
    	customDuration: number?,
    	customStyle: Enum.EasingStyle?
    )
    	local m = Theme.Motion
    	local dur = if customDuration ~= nil then customDuration else m.CloseDuration
    	local dy = if offsetY ~= nil then offsetY else m.SlideOffset

    	local rec = FadeRecords[root]
    	if not rec then
    		rec = {
    			Entries = CollectEntries(root),
    			State = "open",
    			Conn = nil,
    			Alpha = 1,
    		}
    		FadeRecords[root] = rec
    		root.Destroying:Once(function()
    			local current = FadeRecords[root]
    			if current then
    				StopFadeLoop(current)
    				FadeRecords[root] = nil
    			end
    		end)
    	else
    		StopFadeLoop(rec)
    		if rec.State == "open" then
    			rec.Entries = CollectEntries(root)
    			rec.Alpha = 1
    		end
    	end

    	if dur <= 0 then
    		rec.State = "closed"
    		rec.Alpha = 0
    		root.Visible = false
    		ApplyAlpha(rec.Entries, 1)
    		root.Position = restPos
    		if onFinished then
    			onFinished()
    		end
    		return
    	end

    	local startAlpha = rec.Alpha
    	local startPos = root.Position
    	local endPos = OffsetUDim2(restPos, 0, dy)
    	rec.State = "closing"

    	local started = os.clock()
    	local style = customStyle or m.CloseStyle
    	local dir = m.Direction

    	local conn: RBXScriptConnection
    	conn = RunService.RenderStepped:Connect(function()
    		if not root.Parent then
    			StopFadeLoop(rec)
    			return
    		end
    		local t = math.clamp((os.clock() - started) / dur, 0, 1)
    		local eased = TweenService:GetValue(t, style, dir)
    		local visAlpha = startAlpha * (1 - eased)
    		rec.Alpha = visAlpha

    		local curY = startPos.Y.Offset + (endPos.Y.Offset - startPos.Y.Offset) * eased
    		local curX = startPos.X.Offset + (endPos.X.Offset - startPos.X.Offset) * eased
    		root.Position = UDim2.new(restPos.X.Scale, math.round(curX), restPos.Y.Scale, math.round(curY))
    		ApplyAlpha(rec.Entries, visAlpha)

    		if t >= 1 then
    			StopFadeLoop(rec)
    			rec.State = "closed"
    			rec.Alpha = 0
    			root.Visible = false
    			-- Restore resting transparencies while invisible so children are never stuck at 1.0!
    			ApplyAlpha(rec.Entries, 1)
    			root.Position = restPos
    			if onFinished then
    				onFinished()
    			end
    		end
    	end)
    	rec.Conn = conn
    	LiveFadeConns[conn] = true
    end

    function Animations:CancelAll()
    	local seen: { [Tween]: boolean } = {}
    	for _, map in ActiveTweens do
    		for _, tween in map do
    			if not seen[tween] then
    				seen[tween] = true
    				tween:Cancel()
    			end
    		end
    	end
    	table.clear(ActiveTweens)

    	for conn in table.clone(LiveFadeConns) do
    		pcall(conn.Disconnect, conn)
    	end
    	table.clear(LiveFadeConns)
    	table.clear(FadeRecords)
    	if miniBurstConn then
    		pcall(miniBurstConn.Disconnect, miniBurstConn)
    		miniBurstConn = nil
    	end
    	for _, p in miniBurstPool do
    		if p.Inst.Parent then
    			p.Inst:Destroy()
    		end
    	end
    	table.clear(miniBurstPool)
    end

    function Animations:Shake(guiObj: GuiObject)
    	local origin = guiObj.Position
    	local offsets = { -9, 8, -6, 4, -2, 0 }
    	task.spawn(function()
    		for _, dx in offsets do
    			if not guiObj.Parent then
    				return
    			end
    			guiObj.Position = UDim2.new(origin.X.Scale, origin.X.Offset + dx, origin.Y.Scale, origin.Y.Offset)
    			task.wait(0.028)
    		end
    		if guiObj.Parent then
    			guiObj.Position = origin
    		end
    	end)
    end

    function Animations:Ripple(parent: GuiObject, color: Color3?)
    	local wave = Instance.new("Frame")
    	wave.Name = "Ripple"
    	wave.AnchorPoint = Vector2.new(0.5, 0.5)
    	wave.Position = UDim2.fromScale(0.5, 0.5)
    	wave.Size = UDim2.fromScale(0.18, 0.18)
    	wave.BackgroundColor3 = color or Theme.Current.AccentGlow
    	wave.BackgroundTransparency = 0.72
    	wave.BorderSizePixel = 0
    	wave.ZIndex = parent.ZIndex + 1
    	local corner = Instance.new("UICorner")
    	corner.CornerRadius = UDim.new(1, 0)
    	corner.Parent = wave
    	wave.Parent = parent

    	local tween = self:Tween(wave, {
    		Size = UDim2.fromScale(1.15, 2.2),
    		BackgroundTransparency = 1,
    	}, 0.26, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    	if tween then
    		tween.Completed:Once(function()
    			wave:Destroy()
    		end)
    	else
    		wave:Destroy()
    	end
    end

    ----------------------------------------------------------------------------------------------------
    -- Cinematic Unload Effects
    -- ("Random" | "Thanos" | "Shatter" | "Implode" | "Glitch" | "Collapse" | "Explosion" | "Instant")
    ----------------------------------------------------------------------------------------------------

    export type UnloadElementSnap = {
    	Inst: GuiObject,
    	Pos: Vector2,
    	Size: Vector2,
    	Color: Color3,
    }

    export type UnloadSnapshot = {
    	GuiParent: Instance,
    	Wrapper: GuiObject,
    	WrapperScale: UIScale?,
    	MainWindow: GuiObject?,
    	Sidebar: GuiObject?,
    	RestPos: UDim2,
    	MainPos: Vector2,
    	MainSize: Vector2,
    	SidePos: Vector2?,
    	SideSize: Vector2?,
    	SectionRects: { { Pos: Vector2, Size: Vector2 } },
    	Elements: { UnloadElementSnap }?,
    	DetachElements: { UnloadElementSnap }?,
    }

    local UNLOAD_EFFECT_POOL = { "Thanos", "Shatter", "Implode", "Glitch", "Collapse", "Explosion" }
    local fxRng = Random.new()

    local function MakeFxBox(parent: Instance, x: number, y: number, w: number, h: number, color: Color3, rot: number?, cornerRad: number?, z: number?): Frame
    	local f = Instance.new("Frame")
    	f.AnchorPoint = Vector2.new(0.5, 0.5)
    	f.Position = UDim2.fromOffset(math.round(x), math.round(y))
    	f.Size = UDim2.fromOffset(math.max(1, math.round(w)), math.max(1, math.round(h)))
    	f.BackgroundColor3 = color
    	f.BorderSizePixel = 0
    	f.Rotation = rot or 0
    	f.ZIndex = z or 10
    	if cornerRad and cornerRad > 0 then
    		local c = Instance.new("UICorner")
    		c.CornerRadius = UDim.new(0, cornerRad)
    		c.Parent = f
    	end
    	f.Parent = parent
    	return f
    end

    function Animations:PlayUnloadEffect(mode: string?, snapshots: { UnloadSnapshot }, onDone: () -> ())
    	local cleaned = false
    	local fxConn: RBXScriptConnection? = nil
    	local fxGui: ScreenGui? = nil

    	local function FinishOnce()
    		if cleaned then
    			return
    		end
    		cleaned = true
    		if fxConn then
    			pcall(fxConn.Disconnect, fxConn)
    			fxConn = nil
    		end
    		if fxGui then
    			pcall(fxGui.Destroy, fxGui)
    			fxGui = nil
    		end
    		pcall(onDone)
    	end

    	local raw = string.lower(tostring(mode or "Random"))
    	if raw == "instant" or Theme.Motion.Duration <= 0 or #snapshots == 0 then
    		FinishOnce()
    		return
    	end

    	local chosen = "thanos"
    	if raw == "random" then
    		chosen = string.lower(UNLOAD_EFFECT_POOL[fxRng:NextInteger(1, #UNLOAD_EFFECT_POOL)])
    	elseif raw == "thanos"
    		or raw == "shatter"
    		or raw == "implode"
    		or raw == "glitch"
    		or raw == "collapse"
    		or raw == "explosion" then
    		chosen = raw
    	else
    		chosen = string.lower(UNLOAD_EFFECT_POOL[fxRng:NextInteger(1, #UNLOAD_EFFECT_POOL)])
    	end

    	local snap = snapshots[1]
    	if not snap or not snap.GuiParent or not snap.Wrapper.Parent then
    		FinishOnce()
    		return
    	end

    	-- Hide any secondary windows smoothly
    	for i = 2, #snapshots do
    		local extra = snapshots[i]
    		if extra.Wrapper and extra.Wrapper.Parent then
    			extra.Wrapper.Visible = false
    		end
    	end

    	-- Hard safety failsafe guarantees FinalizeUnload ALWAYS runs even under extreme lag
    	task.delay(2.3, FinishOnce)

    	local overlay = Instance.new("ScreenGui")
    	overlay.Name = "VLTH_UnloadFX_" .. tostring(fxRng:NextInteger(100000, 999999))
    	overlay.DisplayOrder = 420
    	overlay.ResetOnSpawn = false
    	overlay.IgnoreGuiInset = true
    	overlay.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    	local okParent = pcall(function()
    		overlay.Parent = snap.GuiParent
    	end)
    	if not okParent or not overlay.Parent then
    		pcall(overlay.Destroy, overlay)
    		FinishOnce()
    		return
    	end
    	fxGui = overlay

    	local p = Theme.Current
    	local minX = snap.MainPos.X
    	local minY = snap.MainPos.Y
    	local maxX = snap.MainPos.X + snap.MainSize.X
    	local maxY = snap.MainPos.Y + snap.MainSize.Y
    	if snap.SidePos and snap.SideSize then
    		minX = math.min(minX, snap.SidePos.X)
    		minY = math.min(minY, snap.SidePos.Y)
    		maxX = math.max(maxX, snap.SidePos.X + snap.SideSize.X)
    		maxY = math.max(maxY, snap.SidePos.Y + snap.SideSize.Y)
    	end
    	local totalW = math.max(120, maxX - minX)
    	local totalH = math.max(120, maxY - minY)
    	local cx = minX + totalW * 0.5
    	local cy = minY + totalH * 0.5

    	local palettePool = { p.Surface, p.Elevated, p.Accent, p.AccentBright, p.AccentGlow, p.Stroke }
    	local started = os.clock()

    	------------------------------------------------------------------------------------------------
    	-- 1) Thanos (Diagonal Top-Right -> Bottom-Left Wave Front + 450-650 Dense Ash & Crystal Shards)
    	--    Zero per-particle Tweens: entire particle pool runs inside ONE lightweight Heartbeat loop!
    	------------------------------------------------------------------------------------------------
    	if chosen == "thanos" then
    		local function WaveCoord(px: number, py: number): number
    			local nx = math.clamp((px - minX) / totalW, 0, 1)
    			local ny = math.clamp((py - minY) / totalH, 0, 1)
    			return (1 - nx) * 0.72 + ny * 0.28
    		end

    		type WaveTarget = {
    			Inst: GuiObject?,
    			Pos: Vector2,
    			Size: Vector2,
    			Color: Color3,
    			Coord: number,
    			Budget: number,
    			Triggered: boolean,
    		}

    		local waveTargets: { WaveTarget } = {}
    		local rawElements = snap.Elements or {}
    		local totalArea = 0

    		for _, el in rawElements do
    			local area = math.max(120, el.Size.X * el.Size.Y)
    			totalArea += area
    			local ecx = el.Pos.X + el.Size.X * 0.5
    			local ecy = el.Pos.Y + el.Size.Y * 0.5
    			table.insert(waveTargets, {
    				Inst = el.Inst,
    				Pos = el.Pos,
    				Size = el.Size,
    				Color = el.Color,
    				Coord = WaveCoord(ecx, ecy),
    				Budget = area,
    				Triggered = false,
    			})
    		end

    		-- Dense 10x6 shell tiles across MainWindow & Sidebar so the diagonal front emits a continuous dense cloud
    		local shellCols = 10
    		local shellRows = 6
    		local cellW = totalW / shellCols
    		local cellH = totalH / shellRows
    		for r = 0, shellRows - 1 do
    			for c = 0, shellCols - 1 do
    				local sx = minX + c * cellW
    				local sy = minY + r * cellH
    				local area = cellW * cellH * 0.72
    				totalArea += area
    				table.insert(waveTargets, {
    					Inst = nil,
    					Pos = Vector2.new(sx, sy),
    					Size = Vector2.new(cellW, cellH),
    					Color = if (r + c) % 3 == 0 then p.Accent else p.Surface,
    					Coord = WaveCoord(sx + cellW * 0.5, sy + cellH * 0.5),
    					Budget = area,
    					Triggered = false,
    				})
    			end
    		end

    		table.sort(waveTargets, function(a, b)
    			return a.Coord < b.Coord
    		end)

    		-- High-density budget: 450-650 particles proportional to window area
    		local targetTotal = math.clamp(math.round((totalW * totalH) / 860), 450, 650)
    		local allocated = 0
    		for _, wt in waveTargets do
    			local share = math.max(4, math.round((wt.Budget / math.max(1, totalArea)) * targetTotal))
    			wt.Budget = math.min(28, share)
    			allocated += wt.Budget
    		end
    		if allocated > 650 then
    			local ratio = 640 / allocated
    			for _, wt in waveTargets do
    				wt.Budget = math.max(3, math.floor(wt.Budget * ratio))
    			end
    		elseif allocated < 450 and #waveTargets > 0 then
    			local ratio = 460 / math.max(1, allocated)
    			for _, wt in waveTargets do
    				wt.Budget = math.max(4, math.ceil(wt.Budget * ratio))
    			end
    		end

    		type DustParticle = {
    			frame: Frame,
    			x: number,
    			y: number,
    			vx: number,
    			vy: number,
    			ax: number,
    			rot: number,
    			vrot: number,
    			age: number,
    			life: number,
    			freq: number,
    			amp: number,
    			phase: number,
    			bw: number,
    			bh: number,
    		}
    		local activeParticles: { DustParticle } = {}
    		local thanosPalette = { p.Surface, p.Elevated, p.Accent, p.AccentBright, p.AccentGlow }

    		-- Ultra-lightweight particle creator (zero UIStroke/UICorner overhead for 450-650 particles at 60 FPS!)
    		local function MakeFastDust(px: number, py: number, w: number, h: number, col: Color3, rot: number): Frame
    			local f = Instance.new("Frame")
    			f.AnchorPoint = Vector2.new(0.5, 0.5)
    			f.Position = UDim2.fromOffset(math.round(px), math.round(py))
    			f.Size = UDim2.fromOffset(math.max(2, math.round(w)), math.max(2, math.round(h)))
    			f.BackgroundColor3 = col
    			f.BackgroundTransparency = 0.06
    			f.BorderSizePixel = 0
    			f.Rotation = rot
    			f.ZIndex = 13
    			f.Parent = overlay
    			return f
    		end

    		local function SpawnBurstForTarget(wt: WaveTarget, curWave: number)
    			local count = wt.Budget
    			local x0 = wt.Pos.X
    			local y0 = wt.Pos.Y
    			local w = math.max(8, wt.Size.X)
    			local h = math.max(8, wt.Size.Y)

    			for i = 1, count do
    				local ry = fxRng:NextNumber(0, 1)
    				local py = y0 + ry * h
    				-- Tightly pack particles right along the moving diagonal front line u == curWave
    				local frontNx = 1 - math.clamp((curWave - ((py - minY) / totalH) * 0.28) / 0.72, 0, 1)
    				local frontX = minX + frontNx * totalW
    				local px: number
    				if frontX >= x0 - 20 and frontX <= x0 + w + 20 then
    					px = math.clamp(frontX + fxRng:NextNumber(-16, 14), x0, x0 + w)
    				else
    					px = x0 + fxRng:NextNumber(0, 1) * w
    				end

    				-- ~80% fine 2x2-4x4 ash dots, ~20% larger 5x8 rotating crystal shards
    				local isShard = (i % 5 == 0)
    				local bw: number
    				local bh: number
    				local initRot: number
    				if isShard then
    					bw = fxRng:NextNumber(4.5, 6.2)
    					bh = fxRng:NextNumber(6.5, 8.8)
    					initRot = fxRng:NextNumber(0, 360)
    				else
    					local dotSz = fxRng:NextNumber(2.0, 4.0)
    					bw = dotSz
    					bh = dotSz
    					initRot = fxRng:NextNumber(0, 90)
    				end

    				local roll = fxRng:NextNumber()
    				local col: Color3
    				if roll < 0.34 then
    					col = wt.Color
    				elseif roll < 0.64 then
    					col = p.Accent
    				elseif roll < 0.86 then
    					col = p.AccentGlow
    				else
    					col = thanosPalette[fxRng:NextInteger(1, #thanosPalette)]
    				end

    				local frame = MakeFastDust(px, py, bw, bh, col, initRot)
    				table.insert(activeParticles, {
    					frame = frame,
    					x = px,
    					y = py,
    					vx = fxRng:NextNumber(62, 195),
    					vy = fxRng:NextNumber(-185, -42),
    					ax = fxRng:NextNumber(32, 85),
    					rot = initRot,
    					vrot = if isShard then fxRng:NextNumber(-460, 460) else fxRng:NextNumber(-180, 180),
    					age = 0,
    					life = fxRng:NextNumber(0.36, 0.56),
    					freq = fxRng:NextNumber(7, 14),
    					amp = fxRng:NextNumber(18, 48),
    					phase = fxRng:NextNumber(0, 6.28),
    					bw = bw,
    					bh = bh,
    				})
    			end
    		end

    		-- In-place dissolution helper (fades element & descendants to 1.0 WITHOUT toggling Visible -> zero UIListLayout reflow!)
    		type FadeProp = { Inst: Instance, Prop: string, Start: number }
    		type DissolveTask = { Props: { FadeProp }, Age: number, Dur: number }
    		local dissolveTasks: { DissolveTask } = {}
    		local dissolvedInsts: { [Instance]: boolean } = {}

    		local function QueueDissolve(rootObj: GuiObject?, dur: number)
    			if not rootObj or not rootObj.Parent or dissolvedInsts[rootObj] then
    				return
    			end
    			dissolvedInsts[rootObj] = true
    			local list: { FadeProp } = {}

    			local function Capture(inst: Instance)
    				if inst:IsA("GuiObject") then
    					if inst.BackgroundTransparency < 0.99 then
    						table.insert(list, { Inst = inst, Prop = "BackgroundTransparency", Start = inst.BackgroundTransparency })
    					end
    					if inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then
    						if inst.TextTransparency < 0.99 then
    							table.insert(list, { Inst = inst, Prop = "TextTransparency", Start = inst.TextTransparency })
    						end
    					elseif inst:IsA("ImageLabel") or inst:IsA("ImageButton") then
    						if inst.ImageTransparency < 0.99 then
    							table.insert(list, { Inst = inst, Prop = "ImageTransparency", Start = inst.ImageTransparency })
    						end
    					elseif inst:IsA("ScrollingFrame") then
    						if inst.ScrollBarImageTransparency < 0.99 then
    							table.insert(list, { Inst = inst, Prop = "ScrollBarImageTransparency", Start = inst.ScrollBarImageTransparency })
    						end
    					end
    				elseif inst:IsA("UIStroke") then
    					if inst.Transparency < 0.99 then
    						table.insert(list, { Inst = inst, Prop = "Transparency", Start = inst.Transparency })
    					end
    				end
    			end

    			Capture(rootObj)
    			for _, desc in rootObj:GetDescendants() do
    				if not dissolvedInsts[desc] then
    					dissolvedInsts[desc] = true
    					Capture(desc)
    				end
    			end

    			if #list > 0 then
    				table.insert(dissolveTasks, { Props = list, Age = 0, Dur = dur })
    			end
    		end

    		-- Subtle diagonal luminous wave front bar sweeping Top-Right -> Bottom-Left in sync with wave
    		local waveDiagLen = math.sqrt(totalW * totalW + totalH * totalH) * 1.1
    		local waveFront = MakeFxBox(overlay, maxX, minY, 24, waveDiagLen, p.AccentGlow, 21, 12, 12)
    		waveFront.BackgroundTransparency = 0.80
    		local waveGrad = Instance.new("UIGradient")
    		waveGrad.Transparency = NumberSequence.new({
    			NumberSequenceKeypoint.new(0, 1),
    			NumberSequenceKeypoint.new(0.5, 0.42),
    			NumberSequenceKeypoint.new(1, 1),
    		})
    		waveGrad.Parent = waveFront

    		local mainDissolved = false
    		local sideDissolved = false
    		local nextIdx = 1
    		local waveDuration = 0.72
    		local lastT = started

    		fxConn = RunService.Heartbeat:Connect(function()
    			local now = os.clock()
    			local dt = math.min(0.05, now - lastT)
    			lastT = now
    			local elapsed = now - started
    			local wave = math.clamp(elapsed / waveDuration, 0, 1)

    			local fx = maxX - totalW * wave
    			local fy = minY + totalH * wave
    			waveFront.Position = UDim2.fromOffset(math.round(fx), math.round(fy))
    			waveFront.BackgroundTransparency = if wave >= 1 then 1 else (0.74 + math.abs(wave - 0.5) * 0.44)

    			-- Dissolve each element in place & spawn dense wave-front dust right as wave crosses it
    			while nextIdx <= #waveTargets and waveTargets[nextIdx].Coord <= wave do
    				local wt = waveTargets[nextIdx]
    				nextIdx += 1
    				if not wt.Triggered then
    					wt.Triggered = true
    					QueueDissolve(wt.Inst, 0.14)
    					SpawnBurstForTarget(wt, wave)
    				end
    			end

    			if not mainDissolved and wave >= 0.45 then
    				mainDissolved = true
    				QueueDissolve(snap.MainWindow, 0.26)
    			end
    			if not sideDissolved and wave >= 0.78 then
    				sideDissolved = true
    				QueueDissolve(snap.Sidebar, 0.18)
    			end

    			-- Step in-place element dissolutions
    			for i = #dissolveTasks, 1, -1 do
    				local taskItem = dissolveTasks[i]
    				taskItem.Age += dt
    				local k = math.clamp(taskItem.Age / taskItem.Dur, 0, 1)
    				local eased = TweenService:GetValue(k, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    				for _, entry in taskItem.Props do
    					if entry.Inst.Parent then
    						local targetObj: any = entry.Inst
    						targetObj[entry.Prop] = entry.Start + (1 - entry.Start) * eased
    					end
    				end
    				if k >= 1 then
    					table.remove(dissolveTasks, i)
    				end
    			end

    			-- Single lightweight Heartbeat loop updating all 450-650 particles (turbulent drift + mild gravity/lift + fade)
    			local aliveCount = 0
    			for i = #activeParticles, 1, -1 do
    				local m = activeParticles[i]
    				m.age += dt
    				if m.age >= m.life then
    					m.frame.Visible = false
    					table.remove(activeParticles, i)
    				else
    					aliveCount += 1
    					local k = m.age / m.life
    					m.vx += m.ax * dt
    					-- Subtle upward breeze transitioning slightly with gentle drag
    					m.vy += 45 * dt
    					local turbY = math.sin(elapsed * m.freq + m.phase) * m.amp
    					local turbX = math.cos(elapsed * (m.freq * 0.8) + m.phase) * (m.amp * 0.55)
    					m.x += (m.vx + turbX) * dt
    					m.y += (m.vy + turbY) * dt
    					m.rot += m.vrot * dt
    					local scaleF = 1 - k * 0.58
    					m.frame.Position = UDim2.fromOffset(math.round(m.x), math.round(m.y))
    					m.frame.Size = UDim2.fromOffset(math.max(1, math.round(m.bw * scaleF)), math.max(1, math.round(m.bh * scaleF)))
    					m.frame.Rotation = m.rot
    					m.frame.BackgroundTransparency = math.clamp(0.06 + (k * k) * 0.94, 0, 1)
    				end
    			end

    			if (wave >= 1 and aliveCount == 0 and #dissolveTasks == 0) or elapsed >= 1.45 then
    				FinishOnce()
    			end
    		end)
    		return
    	end

    	------------------------------------------------------------------------------------------------
    	-- 2) Shatter (Micro-Shake + Fracture Flashes + Gravity Glass Shards)
    	------------------------------------------------------------------------------------------------
    	if chosen == "shatter" then
    		local cracks: { Frame } = {}
    		local crackSpecs = {
    			{ x = cx - totalW * 0.08, y = cy - totalH * 0.04, len = totalW * 0.85, rot = -24 },
    			{ x = cx + totalW * 0.06, y = cy + totalH * 0.05, len = totalW * 0.72, rot = 31 },
    			{ x = cx - totalW * 0.14, y = cy + totalH * 0.02, len = totalH * 0.88, rot = -64 },
    		}
    		for _, spec in crackSpecs do
    			local line = MakeFxBox(overlay, spec.x, spec.y, spec.len, 2, p.AccentGlow, spec.rot, 1, 15)
    			line.BackgroundTransparency = 0.12
    			table.insert(cracks, line)
    		end

    		type Shard = {
    			Box: Frame,
    			Stroke: UIStroke,
    			X: number,
    			Y: number,
    			VX: number,
    			VY: number,
    			Rot: number,
    			RotV: number,
    		}
    		local shards: { Shard } = {}
    		local shattered = false
    		local origPos = snap.Wrapper.Position

    		local function SpawnShards()
    			shattered = true
    			for _, cr in cracks do
    				cr.Visible = false
    			end
    			if snap.Wrapper.Parent then
    				snap.Wrapper.Visible = false
    			end
    			local cols = 7
    			local rows = 5
    			local cellW = totalW / cols
    			local cellH = totalH / rows
    			for r = 0, rows - 1 do
    				for c = 0, cols - 1 do
    					local sx = minX + (c + 0.5) * cellW + fxRng:NextNumber(-cellW * 0.25, cellW * 0.25)
    					local sy = minY + (r + 0.5) * cellH + fxRng:NextNumber(-cellH * 0.25, cellH * 0.25)
    					local sw = fxRng:NextNumber(11, 24)
    					local sh = fxRng:NextNumber(8, 16)
    					local col = palettePool[fxRng:NextInteger(1, #palettePool)]
    					local box = MakeFxBox(overlay, sx, sy, sw, sh, col, fxRng:NextNumber(-40, 40), 2, 14)
    					box.BackgroundTransparency = 0.14
    					local st = Instance.new("UIStroke")
    					st.Thickness = 1
    					st.Color = if fxRng:NextNumber() > 0.4 then p.AccentGlow else p.Stroke
    					st.Transparency = 0.18
    					st.Parent = box

    					local dx = sx - cx
    					local dy = sy - cy
    					local dist = math.max(24, math.sqrt(dx * dx + dy * dy))
    					local burst = fxRng:NextNumber(120, 260)
    					table.insert(shards, {
    						Box = box,
    						Stroke = st,
    						X = sx,
    						Y = sy,
    						VX = (dx / dist) * burst + fxRng:NextNumber(-75, 75),
    						VY = (dy / dist) * (burst * 0.65) - fxRng:NextNumber(70, 185),
    						Rot = box.Rotation,
    						RotV = fxRng:NextNumber(-440, 440),
    					})
    				end
    			end
    		end

    		local lastT = started
    		fxConn = RunService.RenderStepped:Connect(function()
    			local now = os.clock()
    			local dt = math.min(0.05, now - lastT)
    			lastT = now
    			local elapsed = now - started

    			if elapsed < 0.09 then
    				local jx = fxRng:NextInteger(-7, 7)
    				local jy = fxRng:NextInteger(-5, 5)
    				if snap.Wrapper.Parent then
    					snap.Wrapper.Position = OffsetUDim2(origPos, jx, jy)
    				end
    				for _, cr in cracks do
    					cr.BackgroundTransparency = fxRng:NextNumber(0.02, 0.32)
    				end
    				return
    			end

    			if not shattered then
    				SpawnShards()
    			end

    			local shardAge = elapsed - 0.09
    			local fadeT = math.clamp((shardAge - 0.30) / 0.38, 0, 1)
    			local alphaTrans = 0.14 + fadeT * 0.86

    			for _, s in shards do
    				s.VY += 980 * dt
    				s.X += s.VX * dt
    				s.Y += s.VY * dt
    				s.Rot += s.RotV * dt
    				s.Box.Position = UDim2.fromOffset(math.round(s.X), math.round(s.Y))
    				s.Box.Rotation = s.Rot
    				s.Box.BackgroundTransparency = alphaTrans
    				s.Stroke.Transparency = math.clamp(0.18 + fadeT * 0.82, 0, 1)
    			end

    			if elapsed >= 0.78 then
    				FinishOnce()
    			end
    		end)
    		return
    	end

    	------------------------------------------------------------------------------------------------
    	-- 3) Implode (Singularity Collapse + Vortex Motes + Core Flash)
    	------------------------------------------------------------------------------------------------
    	if chosen == "implode" then
    		local coreHalo = MakeFxBox(overlay, cx, cy, 12, 12, p.Accent, 0, 999, 13)
    		coreHalo.BackgroundTransparency = 0.35
    		local coreBright = MakeFxBox(overlay, cx, cy, 6, 6, p.AccentGlow, 0, 999, 14)
    		coreBright.BackgroundTransparency = 0.08

    		local shockRing = MakeFxBox(overlay, cx, cy, 14, 14, p.AccentGlow, 0, 999, 15)
    		shockRing.BackgroundTransparency = 1
    		shockRing.Visible = false
    		local shockStroke = Instance.new("UIStroke")
    		shockStroke.Thickness = 2
    		shockStroke.Color = p.AccentGlow
    		shockStroke.Transparency = 0
    		shockStroke.Parent = shockRing

    		type VortexMote = {
    			Box: Frame,
    			Angle: number,
    			Radius: number,
    			Swirl: number,
    			Size: number,
    		}
    		local vortex: { VortexMote } = {}
    		local baseRad = math.sqrt((totalW * 0.5) ^ 2 + (totalH * 0.5) ^ 2)
    		for i = 1, 36 do
    			local ang = (i / 36) * math.pi * 2 + fxRng:NextNumber(-0.15, 0.15)
    			local rad = baseRad * fxRng:NextNumber(0.45, 1.05)
    			local sz = fxRng:NextNumber(3, 6)
    			local col = if (i % 2 == 0) then p.AccentGlow else p.AccentBright
    			local box = MakeFxBox(overlay, cx + math.cos(ang) * rad, cy + math.sin(ang) * rad, sz, sz, col, 45, 2, 12)
    			table.insert(vortex, {
    				Box = box,
    				Angle = ang,
    				Radius = rad,
    				Swirl = fxRng:NextNumber(2.2, 3.6),
    				Size = sz,
    			})
    		end

    		local scaleInst = snap.WrapperScale
    		local startScale = if scaleInst then scaleInst.Scale else 1
    		if scaleInst then
    			self:Tween(scaleInst, { Scale = 0.02 }, 0.42, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)
    		end
    		self:FadeSlideOut(snap.Wrapper, snap.RestPos, 0, nil, 0.40, Enum.EasingStyle.Quad)

    		local burstTriggered = false
    		fxConn = RunService.RenderStepped:Connect(function()
    			local elapsed = os.clock() - started
    			if elapsed < 0.44 then
    				local k = math.clamp(elapsed / 0.44, 0, 1)
    				local pull = TweenService:GetValue(k, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    				local haloSz = 12 + pull * 42
    				coreHalo.Size = UDim2.fromOffset(math.round(haloSz), math.round(haloSz))
    				coreHalo.BackgroundTransparency = 0.55 - pull * 0.35
    				local brightSz = 6 + pull * 18
    				coreBright.Size = UDim2.fromOffset(math.round(brightSz), math.round(brightSz))

    				for _, m in vortex do
    					local curR = m.Radius * (1 - pull)
    					local curA = m.Angle + pull * m.Swirl
    					m.Box.Position = UDim2.fromOffset(
    						math.round(cx + math.cos(curA) * curR),
    						math.round(cy + math.sin(curA) * curR)
    					)
    					m.Box.BackgroundTransparency = math.clamp(0.15 + pull * 0.5, 0, 1)
    				end
    			else
    				if not burstTriggered then
    					burstTriggered = true
    					if snap.Wrapper.Parent then
    						snap.Wrapper.Visible = false
    					end
    					for _, m in vortex do
    						m.Box.Visible = false
    					end
    					shockRing.Visible = true
    				end
    				local b = math.clamp((elapsed - 0.44) / 0.28, 0, 1)
    				local eased = TweenService:GetValue(b, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    				local ringSz = 16 + eased * 136
    				shockRing.Size = UDim2.fromOffset(math.round(ringSz), math.round(ringSz))
    				shockStroke.Transparency = eased
    				local coreCollapse = math.max(0, 54 * (1 - eased))
    				coreHalo.Size = UDim2.fromOffset(math.round(coreCollapse), math.round(coreCollapse))
    				coreHalo.BackgroundTransparency = 0.2 + eased * 0.8
    				local innerCollapse = math.max(0, 24 * (1 - eased))
    				coreBright.Size = UDim2.fromOffset(math.round(innerCollapse), math.round(innerCollapse))
    				coreBright.BackgroundTransparency = eased
    			end

    			if elapsed >= 0.72 then
    				FinishOnce()
    			end
    		end)
    		return
    	end

    	------------------------------------------------------------------------------------------------
    	-- 4 & 5) Detached UI Physics: "Collapse" (Slice + Gravity Drop) & "Explosion" (Radial Detonation)
    	-- Detaches REAL live UI controls into a UIScale-matched FXOverlay so fonts & graphics stay razor-sharp!
    	------------------------------------------------------------------------------------------------
    	if chosen == "collapse" or chosen == "explosion" then
    		local scale = if snap.WrapperScale then math.max(0.5, snap.WrapperScale.Scale) else 1
    		local fxOverlay = Instance.new("Frame")
    		fxOverlay.Name = "FXOverlay"
    		fxOverlay.Size = UDim2.fromScale(1, 1)
    		fxOverlay.BackgroundTransparency = 1
    		fxOverlay.ClipsDescendants = false
    		fxOverlay.ZIndex = 999
    		fxOverlay.Active = false
    		pcall(function()
    			local anyOverlay: any = fxOverlay
    			anyOverlay.Interactable = false
    		end)
    		fxOverlay.Parent = overlay

    		local fxScale = Instance.new("UIScale")
    		fxScale.Scale = scale
    		fxScale.Parent = fxOverlay

    		local overlayOrigin = fxOverlay.AbsolutePosition
    		local viewSize = overlay.AbsoluteSize
    		local screenW = math.max(320, viewSize.X / scale)
    		local screenH = math.max(240, viewSize.Y / scale)
    		local winCenterX = (cx - overlayOrigin.X) / scale
    		local winCenterY = (cy - overlayOrigin.Y) / scale

    		type PhysicsBody = {
    			Inst: GuiObject,
    			X: number,
    			Y: number,
    			HalfW: number,
    			HalfH: number,
    			Vx: number,
    			Vy: number,
    			Rot: number,
    			VRot: number,
    			Delay: number,
    			Settled: boolean,
    		}

    		type SparkItem = {
    			Inst: Frame,
    			X: number,
    			Y: number,
    			Vx: number,
    			Vy: number,
    			Rot: number,
    			VRot: number,
    			Life: number,
    			MaxLife: number,
    		}

    		local bodies: { PhysicsBody } = {}
    		local sparks: { SparkItem } = {}
    		local sliceLines: { { Inst: Frame, StartAt: number, TargetW: number } } = {}
    		local flashRing: Frame? = nil
    		local flashStroke: UIStroke? = nil
    		local flashCore: Frame? = nil

    		local origPos = snap.Wrapper.Position
    		local origScaleVal = if snap.WrapperScale then snap.WrapperScale.Scale else 1
    		local detached = false
    		local fadeEntries: { PropEntry }? = nil

    		local function SpawnGlassPanel(absX: number, absY: number, absW: number, absH: number, col: Color3): PhysicsBody
    			local uW = math.max(16, absW / scale)
    			local uH = math.max(16, absH / scale)
    			local uCx = (absX - overlayOrigin.X + absW * 0.5) / scale
    			local uCy = (absY - overlayOrigin.Y + absH * 0.5) / scale

    			local panel = Instance.new("Frame")
    			panel.Name = "DetachedGlassPanel"
    			panel.AnchorPoint = Vector2.new(0.5, 0.5)
    			panel.Position = UDim2.fromOffset(math.round(uCx), math.round(uCy))
    			panel.Size = UDim2.fromOffset(math.round(uW), math.round(uH))
    			panel.BackgroundColor3 = col
    			panel.BackgroundTransparency = 0.08
    			panel.BorderSizePixel = 0
    			panel.Active = false
    			panel.ZIndex = 2
    			local c = Instance.new("UICorner")
    			c.CornerRadius = UDim.new(0, 10)
    			c.Parent = panel
    			local st = Instance.new("UIStroke")
    			st.Color = p.Stroke
    			st.Thickness = 1
    			st.Transparency = 0.25
    			st.Parent = panel
    			panel.Parent = fxOverlay

    			return {
    				Inst = panel,
    				X = uCx,
    				Y = uCy,
    				HalfW = uW * 0.5,
    				HalfH = uH * 0.5,
    				Vx = 0,
    				Vy = 0,
    				Rot = 0,
    				VRot = 0,
    				Delay = 0,
    				Settled = false,
    			}
    		end

    		local function DetachAllBodies()
    			if detached then
    				return
    			end
    			detached = true

    			-- Refresh overlay origin & viewport metrics right at detachment
    			overlayOrigin = fxOverlay.AbsolutePosition
    			viewSize = overlay.AbsoluteSize
    			screenW = math.max(320, viewSize.X / scale)
    			screenH = math.max(240, viewSize.Y / scale)
    			winCenterX = (cx - overlayOrigin.X) / scale
    			winCenterY = (cy - overlayOrigin.Y) / scale

    			-- 1) Capture ALL live AbsolutePosition / AbsoluteSize BEFORE reparenting anything!
    			local sourceList = snap.DetachElements or snap.Elements or {}
    			type CapturedItem = {
    				Inst: GuiObject,
    				AbsPos: Vector2,
    				AbsSize: Vector2,
    			}
    			local captured: { CapturedItem } = {}
    			local seenInst: { [Instance]: boolean } = {}
    			for _, elem in sourceList do
    				local inst = elem.Inst
    				if inst and inst.Parent and not seenInst[inst] then
    					local sz = inst.AbsoluteSize
    					if sz.X >= 8 and sz.Y >= 8 then
    						seenInst[inst] = true
    						table.insert(captured, {
    							Inst = inst,
    							AbsPos = inst.AbsolutePosition,
    							AbsSize = sz,
    						})
    					end
    				end
    			end

    			-- 2) Split the background glass shell of MainWindow & Sidebar into 3-4 falling glass chunks
    			local mx0, my0, mw0, mh0 = snap.MainPos.X, snap.MainPos.Y, snap.MainSize.X, snap.MainSize.Y
    			if chosen == "collapse" then
    				local stripH = mh0 / 3
    				for sIdx = 0, 2 do
    					local pb = SpawnGlassPanel(mx0, my0 + sIdx * stripH, mw0, stripH - 2, p.Background)
    					table.insert(bodies, pb)
    				end
    			else
    				local hw = mw0 * 0.5
    				local hh = mh0 * 0.5
    				for gy = 0, 1 do
    					for gx = 0, 1 do
    						local pb = SpawnGlassPanel(mx0 + gx * hw, my0 + gy * hh, hw - 2, hh - 2, p.Background)
    						table.insert(bodies, pb)
    					end
    				end
    			end
    			if snap.SidePos and snap.SideSize then
    				local sb = SpawnGlassPanel(snap.SidePos.X, snap.SidePos.Y, snap.SideSize.X, snap.SideSize.Y, p.Sidebar)
    				table.insert(bodies, sb)
    			end

    			-- 3) Reparent real UI controls into FXOverlay with exact scale-compensated geometry
    			for _, cap in captured do
    				local inst = cap.Inst
    				local uW = math.max(8, cap.AbsSize.X / scale)
    				local uH = math.max(8, cap.AbsSize.Y / scale)
    				local uCx = (cap.AbsPos.X - overlayOrigin.X + cap.AbsSize.X * 0.5) / scale
    				local uCy = (cap.AbsPos.Y - overlayOrigin.Y + cap.AbsSize.Y * 0.5) / scale

    				inst.AutomaticSize = Enum.AutomaticSize.None
    				inst.Size = UDim2.fromOffset(math.round(uW), math.round(uH))
    				inst.AnchorPoint = Vector2.new(0.5, 0.5)
    				inst.Position = UDim2.fromOffset(math.round(uCx), math.round(uCy))
    				inst.Active = false
    				inst.ZIndex = 10
    				pcall(function()
    					local anyInst: any = inst
    					anyInst.Interactable = false
    				end)
    				inst.Parent = fxOverlay

    				table.insert(bodies, {
    					Inst = inst,
    					X = uCx,
    					Y = uCy,
    					HalfW = uW * 0.5,
    					HalfH = uH * 0.5,
    					Vx = 0,
    					Vy = 0,
    					Rot = inst.Rotation,
    					VRot = 0,
    					Delay = 0,
    					Settled = false,
    				})
    			end

    			-- 4) Hide emptied Wrapper shell cleanly
    			if snap.WrapperScale then
    				snap.WrapperScale.Scale = origScaleVal
    			end
    			if snap.Wrapper.Parent then
    				snap.Wrapper.Position = origPos
    				snap.Wrapper.Visible = false
    			end

    			-- 5) Assign initial velocities & release timings
    			local topU = (minY - overlayOrigin.Y) / scale
    			local botU = (maxY - overlayOrigin.Y) / scale
    			local spanY = math.max(1, botU - topU)

    			for _, body in bodies do
    				if chosen == "collapse" then
    					-- Bottom-to-top cascade (0.00s .. 0.16s) so lower elements collapse first
    					local fracFromBottom = math.clamp((botU - body.Y) / spanY, 0, 1)
    					body.Delay = fracFromBottom * 0.14 + fxRng:NextNumber(0, 0.025)
    					body.Vx = fxRng:NextNumber(-85, 85)
    					body.Vy = fxRng:NextNumber(-35, 45)
    					body.VRot = fxRng:NextNumber(-95, 95)
    				else
    					-- Radial detonation impulse from window center
    					local dx = body.X - winCenterX
    					local dy = body.Y - winCenterY
    					local dist = math.sqrt(dx * dx + dy * dy)
    					local dirX: number
    					local dirY: number
    					if dist < 10 then
    						local a = fxRng:NextNumber(0, math.pi * 2)
    						dirX = math.cos(a)
    						dirY = math.sin(a)
    					else
    						dirX = dx / dist
    						dirY = dy / dist
    					end
    					-- Add slight angular jitter for organic scatter
    					local jitter = fxRng:NextNumber(-0.22, 0.22)
    					local cosJ, sinJ = math.cos(jitter), math.sin(jitter)
    					local rdx = dirX * cosJ - dirY * sinJ
    					local rdy = dirX * sinJ + dirY * cosJ
    					local speed = fxRng:NextNumber(550, 1100)
    					body.Vx = rdx * speed
    					body.Vy = rdy * speed - fxRng:NextNumber(90, 240)
    					body.VRot = fxRng:NextNumber(-240, 240)
    					body.Delay = 0
    				end
    			end
    		end

    		if chosen == "collapse" then
    			-- Phase 1 visual: 3 sharp accent slice lines sweeping across the window
    			local slashSpecs = {
    				{ yFrac = 0.26, rot = -7, startAt = 0.00 },
    				{ yFrac = 0.56, rot = 5, startAt = 0.04 },
    				{ yFrac = 0.80, rot = -4, startAt = 0.08 },
    			}
    			for _, spec in slashSpecs do
    				local sy = (minY - overlayOrigin.Y + totalH * spec.yFrac) / scale
    				local sw = (totalW / scale) * 1.08
    				local line = Instance.new("Frame")
    				line.AnchorPoint = Vector2.new(0.5, 0.5)
    				line.Position = UDim2.fromOffset(math.round(winCenterX), math.round(sy))
    				line.Size = UDim2.fromOffset(4, 2)
    				line.Rotation = spec.rot
    				line.BackgroundColor3 = p.AccentGlow
    				line.BackgroundTransparency = 1
    				line.BorderSizePixel = 0
    				line.ZIndex = 40
    				line.Parent = fxOverlay
    				local st = Instance.new("UIStroke")
    				st.Color = p.AccentBright
    				st.Thickness = 1
    				st.Transparency = 0.35
    				st.Parent = line
    				table.insert(sliceLines, { Inst = line, StartAt = spec.startAt, TargetW = sw })
    			end
    		else
    			-- Phase 1 visual: bright center flash + shockwave ring + 42 flying sparks
    			local fCore = Instance.new("Frame")
    			fCore.AnchorPoint = Vector2.new(0.5, 0.5)
    			fCore.Position = UDim2.fromOffset(math.round(winCenterX), math.round(winCenterY))
    			fCore.Size = UDim2.fromOffset(42, 42)
    			fCore.BackgroundColor3 = p.AccentGlow
    			fCore.BackgroundTransparency = 0.15
    			fCore.BorderSizePixel = 0
    			fCore.ZIndex = 42
    			local fCoreC = Instance.new("UICorner")
    			fCoreC.CornerRadius = UDim.new(1, 0)
    			fCoreC.Parent = fCore
    			fCore.Parent = fxOverlay
    			flashCore = fCore

    			local fRing = Instance.new("Frame")
    			fRing.AnchorPoint = Vector2.new(0.5, 0.5)
    			fRing.Position = UDim2.fromOffset(math.round(winCenterX), math.round(winCenterY))
    			fRing.Size = UDim2.fromOffset(36, 36)
    			fRing.BackgroundTransparency = 1
    			fRing.ZIndex = 41
    			local fRingC = Instance.new("UICorner")
    			fRingC.CornerRadius = UDim.new(1, 0)
    			fRingC.Parent = fRing
    			local fRingSt = Instance.new("UIStroke")
    			fRingSt.Color = p.AccentGlow
    			fRingSt.Thickness = 2.6
    			fRingSt.Transparency = 0.05
    			fRingSt.Parent = fRing
    			fRing.Parent = fxOverlay
    			flashRing = fRing
    			flashStroke = fRingSt

    			local sparkCols = { p.AccentGlow, p.AccentBright, p.Accent, p.AccentText }
    			for i = 1, 42 do
    				local sz = if (i % 3 == 0) then 4 else 3
    				local sp = Instance.new("Frame")
    				sp.AnchorPoint = Vector2.new(0.5, 0.5)
    				sp.Position = UDim2.fromOffset(math.round(winCenterX), math.round(winCenterY))
    				sp.Size = UDim2.fromOffset(sz, sz)
    				sp.BackgroundColor3 = sparkCols[fxRng:NextInteger(1, #sparkCols)]
    				sp.BackgroundTransparency = 0.08
    				sp.BorderSizePixel = 0
    				local r0 = fxRng:NextNumber(0, 360)
    				sp.Rotation = r0
    				sp.ZIndex = 43
    				sp.Parent = fxOverlay

    				local ang = ((i - 1) / 42) * math.pi * 2 + fxRng:NextNumber(-0.15, 0.15)
    				local spd = fxRng:NextNumber(340, 860)
    				table.insert(sparks, {
    					Inst = sp,
    					X = winCenterX,
    					Y = winCenterY,
    					Vx = math.cos(ang) * spd,
    					Vy = math.sin(ang) * spd - fxRng:NextNumber(40, 140),
    					Rot = r0,
    					VRot = fxRng:NextNumber(-460, 460),
    					Life = 0,
    					MaxLife = fxRng:NextNumber(0.42, 0.72),
    				})
    			end
    		end

    		local phase1End = if chosen == "collapse" then 0.14 else 0.06
    		local phase2End = if chosen == "collapse" then 1.15 else 1.25
    		local totalDur = if chosen == "collapse" then 1.50 else 1.55
    		local lastClock = started

    		fxConn = RunService.Heartbeat:Connect(function()
    			local now = os.clock()
    			local dt = math.clamp(now - lastClock, 0.001, 0.04)
    			lastClock = now
    			local elapsed = now - started

    			-- Phase 1: Slice lines (Collapse) OR Detonation flash (Explosion)
    			if elapsed < phase1End then
    				if chosen == "collapse" then
    					if snap.Wrapper.Parent then
    						local jx = fxRng:NextInteger(-2, 2)
    						local jy = fxRng:NextInteger(-2, 2)
    						snap.Wrapper.Position = OffsetUDim2(origPos, jx, jy)
    					end
    					for _, sl in sliceLines do
    						local lk = math.clamp((elapsed - sl.StartAt) / 0.09, 0, 1)
    						if lk > 0 then
    							sl.Inst.Size = UDim2.fromOffset(math.round(math.max(4, sl.TargetW * lk)), 2)
    							sl.Inst.BackgroundTransparency = math.clamp(0.05 + lk * 0.45, 0, 1)
    						end
    					end
    				else
    					local k = math.clamp(elapsed / phase1End, 0, 1)
    					if snap.WrapperScale then
    						snap.WrapperScale.Scale = origScaleVal * (1 + 0.03 * k)
    					end
    					if flashCore then
    						local sz = math.round(42 + 120 * k)
    						flashCore.Size = UDim2.fromOffset(sz, sz)
    						flashCore.BackgroundTransparency = 0.15 + 0.35 * k
    					end
    					if flashRing then
    						local sz = math.round(36 + 150 * k)
    						flashRing.Size = UDim2.fromOffset(sz, sz)
    					end
    				end
    			else
    				if not detached then
    					DetachAllBodies()
    				end

    				-- Fade out slice lines / detonation shockwave cleanly during Phase 2
    				local p2Elapsed = elapsed - phase1End
    				if chosen == "collapse" then
    					local sFade = math.clamp(p2Elapsed / 0.14, 0, 1)
    					for _, sl in sliceLines do
    						if sl.Inst.Visible then
    							sl.Inst.BackgroundTransparency = math.clamp(0.45 + 0.55 * sFade, 0, 1)
    							if sFade >= 1 then
    								sl.Inst.Visible = false
    							end
    						end
    					end
    				else
    					if flashCore and flashCore.Visible then
    						local cf = math.clamp(p2Elapsed / 0.18, 0, 1)
    						local sz = math.round(162 + 110 * cf)
    						flashCore.Size = UDim2.fromOffset(sz, sz)
    						flashCore.BackgroundTransparency = math.clamp(0.50 + 0.50 * cf, 0, 1)
    						if cf >= 1 then
    							flashCore.Visible = false
    						end
    					end
    					if flashRing and flashStroke and flashRing.Visible then
    						local rf = math.clamp(p2Elapsed / 0.36, 0, 1)
    						local rEase = TweenService:GetValue(rf, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    						local sz = math.round(186 + 380 * rEase)
    						flashRing.Size = UDim2.fromOffset(sz, sz)
    						flashStroke.Transparency = math.clamp(0.05 + 0.95 * rEase, 0, 1)
    						if rf >= 1 then
    							flashRing.Visible = false
    						end
    					end
    				end

    				-- Step detached rigid UI bodies with exact rotated OBB boundary collisions
    				viewSize = overlay.AbsoluteSize
    				screenW = math.max(320, viewSize.X / scale)
    				screenH = math.max(240, viewSize.Y / scale)

    				local function ComputeOBBExtents(halfW: number, halfH: number, rotDeg: number): (number, number)
    					local rad = math.rad(rotDeg)
    					local ac = math.abs(math.cos(rad))
    					local as = math.abs(math.sin(rad))
    					local extX = math.min(halfW * ac + halfH * as, screenW * 0.5)
    					local extY = math.min(halfW * as + halfH * ac, screenH * 0.5)
    					return extX, extY
    				end

    				local gravity = if chosen == "collapse" then 1900 else 1550
    				local airDrag = if chosen == "collapse" then math.exp(-0.25 * dt) else math.exp(-1.35 * dt)
    				local floorRest = if chosen == "collapse" then 0.25 else 0.28
    				local wallRest = if chosen == "explosion" then 0.58 else 0.30
    				local settleK = math.min(1, dt * 11)

    				for _, b in bodies do
    					if p2Elapsed >= b.Delay then
    						b.Vx *= airDrag
    						b.Vy = b.Vy * airDrag + gravity * dt
    						b.X += b.Vx * dt
    						b.Y += b.Vy * dt
    						b.Rot += b.VRot * dt

    						local extX, extY = ComputeOBBExtents(b.HalfW, b.HalfH, b.Rot)

    						-- Left & right screen walls (OBB-projected extX)
    						if b.X < extX then
    							b.X = extX
    							if b.Vx < 0 then
    								b.Vx = math.abs(b.Vx) * wallRest
    							end
    							b.VRot = -b.VRot * 0.65
    						elseif b.X > screenW - extX then
    							b.X = screenW - extX
    							if b.Vx > 0 then
    								b.Vx = -math.abs(b.Vx) * wallRest
    							end
    							b.VRot = -b.VRot * 0.65
    						end

    						-- Ceiling bounce for Explosion (OBB-projected extY)
    						if chosen == "explosion" and b.Y < extY then
    							b.Y = extY
    							if b.Vy < 0 then
    								b.Vy = math.abs(b.Vy) * 0.45
    							end
    						end

    						-- Floor collision (OBB-projected extY) + smooth flat-edge settling to nearest 90 deg
    						local floorY = screenH - extY
    						if b.Y > floorY then
    							b.Y = floorY
    							if b.Vy > 85 then
    								b.Vy = -b.Vy * floorRest
    								b.Vx *= 0.86
    								b.VRot *= 0.68
    							else
    								b.Vy = 0
    								b.Vx *= 0.86
    								b.VRot *= 0.68
    								b.Settled = true
    								local targetRot = math.round(b.Rot / 90) * 90
    								b.Rot = b.Rot + (targetRot - b.Rot) * settleK
    								if math.abs(targetRot - b.Rot) < 0.4 then
    									b.Rot = targetRot
    									b.VRot = 0
    								end
    							end
    							-- Re-evaluate OBB extents AFTER rotation adjustment and clamp strictly inside viewport
    							extX, extY = ComputeOBBExtents(b.HalfW, b.HalfH, b.Rot)
    							b.X = math.clamp(b.X, extX, math.max(extX, screenW - extX))
    							b.Y = math.min(b.Y, screenH - extY)
    						end

    						if b.Inst.Parent then
    							b.Inst.Position = UDim2.fromOffset(math.round(b.X), math.round(b.Y))
    							b.Inst.Rotation = b.Rot
    						end
    					end
    				end
    			end

    			-- Step explosion sparks (active from Phase 1 into Phase 2)
    			if #sparks > 0 then
    				local spDrag = math.exp(-2.6 * dt)
    				for _, sp in sparks do
    					sp.Life += dt
    					if sp.Life < sp.MaxLife then
    						sp.Vx *= spDrag
    						sp.Vy = sp.Vy * spDrag + 420 * dt
    						sp.X += sp.Vx * dt
    						sp.Y += sp.Vy * dt
    						sp.Rot += sp.VRot * dt
    						local lf = sp.Life / sp.MaxLife
    						sp.Inst.Position = UDim2.fromOffset(math.round(sp.X), math.round(sp.Y))
    						sp.Inst.Rotation = sp.Rot
    						sp.Inst.BackgroundTransparency = math.clamp(0.08 + 0.92 * (lf * lf), 0, 1)
    					elseif sp.Inst.Visible then
    						sp.Inst.Visible = false
    					end
    				end
    			end

    			-- Phase 3: Smooth fade-out of every detached control & glass panel -> RootMaid:Clean()
    			if elapsed >= phase2End then
    				if not fadeEntries then
    					fadeEntries = CollectEntries(fxOverlay)
    				end
    				local fK = math.clamp((elapsed - phase2End) / math.max(0.01, totalDur - phase2End), 0, 1)
    				local fEase = TweenService:GetValue(fK, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    				ApplyAlpha(fadeEntries :: { PropEntry }, 1 - fEase)
    			end

    			if elapsed >= totalDur then
    				FinishOnce()
    			end
    		end)
    		return
    	end

    	------------------------------------------------------------------------------------------------
    	-- 6) Glitch (CRT Horizontal Jitter + Vertical Collapse into 2px Accent Line -> Point)
    	------------------------------------------------------------------------------------------------
    	local origPos = snap.Wrapper.Position
    	local glitchBars: { Frame } = {}
    	local barColors = { p.AccentBright, p.AccentGlow, p.Info, p.Accent }
    	for i = 1, 4 do
    		local bar = MakeFxBox(overlay, cx, cy, totalW * 1.04, fxRng:NextNumber(3, 8), barColors[i], 0, 0, 14)
    		bar.BackgroundTransparency = 0.58
    		table.insert(glitchBars, bar)
    	end

    	local crtBox = MakeFxBox(overlay, cx, cy, totalW, totalH, p.Background, 0, 12, 15)
    	crtBox.Visible = false
    	local crtStroke = Instance.new("UIStroke")
    	crtStroke.Thickness = 1.5
    	crtStroke.Color = p.AccentGlow
    	crtStroke.Transparency = 0.08
    	crtStroke.Parent = crtBox

    	local crtDot = MakeFxBox(overlay, cx, cy, 12, 12, p.AccentGlow, 0, 999, 16)
    	crtDot.Visible = false

    	local phase2Started = false
    	local offsets = { 20, -24, 14 }
    	fxConn = RunService.RenderStepped:Connect(function()
    		local elapsed = os.clock() - started
    		if elapsed < 0.21 then
    			local stepIdx = math.clamp(math.floor(elapsed / 0.07) + 1, 1, 3)
    			if snap.Wrapper.Parent then
    				snap.Wrapper.Position = OffsetUDim2(origPos, offsets[stepIdx], fxRng:NextInteger(-2, 2))
    			end
    			for _, bar in glitchBars do
    				local by = minY + fxRng:NextNumber(12, math.max(16, totalH - 12))
    				bar.Position = UDim2.fromOffset(math.round(cx + fxRng:NextInteger(-16, 16)), math.round(by))
    				bar.Size = UDim2.fromOffset(math.round(totalW * fxRng:NextNumber(0.7, 1.08)), fxRng:NextInteger(2, 7))
    				bar.BackgroundTransparency = fxRng:NextNumber(0.45, 0.78)
    			end
    		elseif elapsed < 0.45 then
    			if not phase2Started then
    				phase2Started = true
    				for _, bar in glitchBars do
    					bar.Visible = false
    				end
    				if snap.Wrapper.Parent then
    					snap.Wrapper.Position = origPos
    					snap.Wrapper.Visible = false
    				end
    				crtBox.Visible = true
    			end
    			local k = math.clamp((elapsed - 0.21) / 0.24, 0, 1)
    			local sq = TweenService:GetValue(k, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)
    			local curH = math.max(2, totalH * (1 - sq))
    			crtBox.Size = UDim2.fromOffset(math.round(totalW), math.round(curH))
    			crtBox.BackgroundColor3 = p.Background:Lerp(p.AccentGlow, sq)
    		elseif elapsed < 0.60 then
    			local k = math.clamp((elapsed - 0.45) / 0.15, 0, 1)
    			local sq = TweenService:GetValue(k, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    			local curW = math.max(4, totalW * (1 - sq))
    			crtBox.Size = UDim2.fromOffset(math.round(curW), 2)
    			crtBox.BackgroundColor3 = p.AccentGlow
    			crtStroke.Transparency = k * 0.7
    		else
    			crtBox.Visible = false
    			crtDot.Visible = true
    			local k = math.clamp((elapsed - 0.60) / 0.08, 0, 1)
    			local dotSz = math.max(0, 12 * (1 - k))
    			crtDot.Size = UDim2.fromOffset(math.round(dotSz), math.round(dotSz))
    			crtDot.BackgroundTransparency = k
    		end

    		if elapsed >= 0.68 then
    			FinishOnce()
    		end
    	end)
    end

    ----------------------------------------------------------------------------------------------------
    -- Luxury 1.5s Crystallization Intro ("Emblem Bloom -> Accelerated Spin -> Shard Burst & Morph")
    -- * Single Heartbeat pool for intake sparks + 60 physical burst shards (zero per-particle Tweens)
    -- * Zero CanvasGroup on text; full Maid cleanup + click / Space / Enter skip support
    ----------------------------------------------------------------------------------------------------

    type IntroBurstShard = {
    	Inst: Frame,
    	X: number,
    	Y: number,
    	Vx: number,
    	Vy: number,
    	Rot: number,
    	VRot: number,
    	Life: number,
    	MaxLife: number,
    }

    type IntroIntakeSpark = {
    	Inst: Frame,
    	Angle: number,
    	Radius: number,
    	StartRadius: number,
    	SpeedR: number,
    	SpeedA: number,
    	Delay: number,
    }

    function Animations:PlayIntro(config: {
    	GuiParent: Instance,
    	Title: string?,
    	Duration: number?,
    	TargetSize: Vector2,
    	TargetOffset: Vector2?,
    	Scale: number?,
    	GlowUri: string?,
    	Maid: any?,
    	OnRevealWindow: () -> (),
    	OnFinished: (() -> ())?,
    }): () -> ()
    	local parent = config.GuiParent
    	if not parent or not parent.Parent then
    		config.OnRevealWindow()
    		if config.OnFinished then
    			config.OnFinished()
    		end
    		return function() end
    	end

    	local p = Theme.Current
    	local dur = math.clamp(config.Duration or 1.5, 0.7, 3.2)
    	local scale = math.max(0.5, config.Scale or 1)
    	local titleText = tostring(config.Title or "Veylith")
    	local targetSize = config.TargetSize
    	local targetOff = config.TargetOffset or Vector2.new(0, 0)

    	local tP1 = dur * 0.30
    	local tP2 = dur * 0.667
    	local morphDur = math.max(0.32, (dur - tP2) * 0.72)

    	local overlay = Instance.new("Frame")
    	overlay.Name = "VeylithIntroOverlay"
    	overlay.Size = UDim2.fromScale(1, 1)
    	overlay.BackgroundTransparency = 1
    	overlay.BorderSizePixel = 0
    	overlay.ZIndex = 120
    	overlay.Parent = parent

    	-- Transparent click-to-skip catcher
    	local skipHit = Instance.new("TextButton")
    	skipHit.Name = "IntroSkipHit"
    	skipHit.Text = ""
    	skipHit.AutoButtonColor = false
    	skipHit.BackgroundTransparency = 1
    	skipHit.Size = UDim2.fromScale(1, 1)
    	skipHit.ZIndex = 121
    	skipHit.Parent = overlay

    	local centerAnchor = Instance.new("Frame")
    	centerAnchor.Name = "IntroCenter"
    	centerAnchor.AnchorPoint = Vector2.new(0.5, 0.5)
    	centerAnchor.Position = UDim2.fromScale(0.5, 0.5)
    	centerAnchor.Size = UDim2.fromOffset(0, 0)
    	centerAnchor.BackgroundTransparency = 1
    	centerAnchor.ZIndex = 122
    	centerAnchor.Parent = overlay

    	-- 1) Radial Ambient Glow
    	local glowSize = math.round(240 * scale)
    	local glowObj: GuiObject
    	local glowIsImg = type(config.GlowUri) == "string" and config.GlowUri ~= ""
    	if glowIsImg then
    		local img = Instance.new("ImageLabel")
    		img.Name = "IntroGlow"
    		img.AnchorPoint = Vector2.new(0.5, 0.5)
    		img.Position = UDim2.fromOffset(0, 0)
    		img.Size = UDim2.fromOffset(glowSize, glowSize)
    		img.BackgroundTransparency = 1
    		img.Image = config.GlowUri :: string
    		img.ImageColor3 = p.Accent
    		img.ImageTransparency = 1
    		img.ScaleType = Enum.ScaleType.Stretch
    		img.ZIndex = 122
    		img.Parent = centerAnchor
    		glowObj = img
    	else
    		local f = Instance.new("Frame")
    		f.Name = "IntroGlowFallback"
    		f.AnchorPoint = Vector2.new(0.5, 0.5)
    		f.Position = UDim2.fromOffset(0, 0)
    		f.Size = UDim2.fromOffset(math.round(138 * scale), math.round(138 * scale))
    		f.BackgroundColor3 = p.Accent
    		f.BackgroundTransparency = 1
    		f.BorderSizePixel = 0
    		f.ZIndex = 122
    		f.Parent = centerAnchor
    		local c = Instance.new("UICorner")
    		c.CornerRadius = UDim.new(1, 0)
    		c.Parent = f
    		glowObj = f
    	end

    	local function SetGlowAlpha(alpha: number)
    		local peak = if glowIsImg then 0.22 else 0.72
    		local trans = math.clamp(1 - (1 - peak) * alpha, 0, 1)
    		if glowIsImg then
    			local img = glowObj :: ImageLabel
    			img.ImageTransparency = trans
    		else
    			glowObj.BackgroundTransparency = trans
    		end
    	end

    	-- 2) Energy Halo Ring
    	local baseRingDia = math.round(104 * scale)
    	local haloRing = Instance.new("Frame")
    	haloRing.Name = "IntroHaloRing"
    	haloRing.AnchorPoint = Vector2.new(0.5, 0.5)
    	haloRing.Position = UDim2.fromOffset(0, 0)
    	haloRing.Size = UDim2.fromOffset(baseRingDia, baseRingDia)
    	haloRing.BackgroundTransparency = 1
    	haloRing.ZIndex = 123
    	haloRing.Parent = centerAnchor
    	local haloCorner = Instance.new("UICorner")
    	haloCorner.CornerRadius = UDim.new(1, 0)
    	haloCorner.Parent = haloRing
    	local haloStroke = Instance.new("UIStroke")
    	haloStroke.Color = Color3.fromRGB(255, 255, 255)
    	haloStroke.Thickness = 1.6
    	haloStroke.Transparency = 1
    	haloStroke.Parent = haloRing
    	local haloGrad = Instance.new("UIGradient")
    	haloGrad.Color = ColorSequence.new({
    		ColorSequenceKeypoint.new(0.00, p.AccentGlow),
    		ColorSequenceKeypoint.new(0.42, p.AccentBright),
    		ColorSequenceKeypoint.new(0.75, p.AccentDark),
    		ColorSequenceKeypoint.new(1.00, p.AccentGlow),
    	})
    	haloGrad.Parent = haloStroke

    	-- 3) Crystal Rhombus Emblem (UIScale strictly on emblem geometry, NEVER on text!)
    	local emblemHolder = Instance.new("Frame")
    	emblemHolder.Name = "IntroEmblemHolder"
    	emblemHolder.AnchorPoint = Vector2.new(0.5, 0.5)
    	emblemHolder.Position = UDim2.fromOffset(0, 0)
    	emblemHolder.Size = UDim2.fromOffset(math.round(62 * scale), math.round(62 * scale))
    	emblemHolder.BackgroundTransparency = 1
    	emblemHolder.ZIndex = 124
    	emblemHolder.Parent = centerAnchor

    	local emblemScale = Instance.new("UIScale")
    	emblemScale.Scale = 0.15
    	emblemScale.Parent = emblemHolder

    	local gemSize = math.round(46 * scale)
    	local gemOuter = Instance.new("Frame")
    	gemOuter.Name = "IntroGem"
    	gemOuter.AnchorPoint = Vector2.new(0.5, 0.5)
    	gemOuter.Position = UDim2.fromScale(0.5, 0.5)
    	gemOuter.Size = UDim2.fromOffset(gemSize, gemSize)
    	gemOuter.Rotation = 45
    	gemOuter.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    	gemOuter.BackgroundTransparency = 1
    	gemOuter.BorderSizePixel = 0
    	gemOuter.ZIndex = 124
    	gemOuter.Parent = emblemHolder
    	local gemCorner = Instance.new("UICorner")
    	gemCorner.CornerRadius = UDim.new(0, math.round(10 * scale))
    	gemCorner.Parent = gemOuter
    	local gemStroke = Instance.new("UIStroke")
    	gemStroke.Color = p.AccentGlow
    	gemStroke.Thickness = 1.5
    	gemStroke.Transparency = 1
    	gemStroke.Parent = gemOuter
    	local gemGrad = Instance.new("UIGradient")
    	gemGrad.Rotation = 45
    	gemGrad.Color = ColorSequence.new({
    		ColorSequenceKeypoint.new(0.00, p.AccentDark),
    		ColorSequenceKeypoint.new(0.30, p.Accent),
    		ColorSequenceKeypoint.new(0.55, p.AccentGlow),
    		ColorSequenceKeypoint.new(0.78, p.AccentBright),
    		ColorSequenceKeypoint.new(1.00, p.AccentDark),
    	})
    	gemGrad.Parent = gemOuter

    	local coreSize = math.round(22 * scale)
    	local gemCore = Instance.new("Frame")
    	gemCore.AnchorPoint = Vector2.new(0.5, 0.5)
    	gemCore.Position = UDim2.fromScale(0.5, 0.5)
    	gemCore.Size = UDim2.fromOffset(coreSize, coreSize)
    	gemCore.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    	gemCore.BackgroundTransparency = 1
    	gemCore.BorderSizePixel = 0
    	gemCore.ZIndex = 125
    	gemCore.Parent = gemOuter
    	local coreCorner = Instance.new("UICorner")
    	coreCorner.CornerRadius = UDim.new(0, math.round(4 * scale))
    	coreCorner.Parent = gemCore
    	local coreGrad = Instance.new("UIGradient")
    	coreGrad.Rotation = 135
    	coreGrad.Color = ColorSequence.new({
    		ColorSequenceKeypoint.new(0.0, p.AccentText),
    		ColorSequenceKeypoint.new(0.5, p.AccentGlow),
    		ColorSequenceKeypoint.new(1.0, p.AccentBright),
    	})
    	coreGrad.Parent = gemCore

    	-- 4) Crisp Title Label (zero CanvasGroup, zero UIScale distortion!)
    	local titleRestY = math.round(62 * scale)
    	local titleLabel = Instance.new("TextLabel")
    	titleLabel.Name = "IntroTitle"
    	titleLabel.AnchorPoint = Vector2.new(0.5, 0)
    	titleLabel.Position = UDim2.fromOffset(0, titleRestY + math.round(8 * scale))
    	titleLabel.Size = UDim2.fromOffset(math.round(320 * scale), math.round(26 * scale))
    	titleLabel.BackgroundTransparency = 1
    	titleLabel.Text = titleText
    	titleLabel.Font = Enum.Font.GothamBold
    	titleLabel.TextSize = math.round(17 * scale)
    	titleLabel.TextColor3 = p.Text
    	titleLabel.TextTransparency = 1
    	titleLabel.TextXAlignment = Enum.TextXAlignment.Center
    	titleLabel.TextYAlignment = Enum.TextYAlignment.Center
    	titleLabel.ZIndex = 124
    	titleLabel.Parent = centerAnchor

    	-- 5) Phase 2 Intake Sparks Pool (22 luminous motes pulled inward into the spinning crystal)
    	local intakeSparks: { IntroIntakeSpark } = {}
    	local sparkPalette = { p.AccentGlow, p.AccentBright, p.Accent, p.AccentText }
    	for i = 1, 22 do
    		local sz = if (i % 3 == 0) then 4 else 3
    		local sp = Instance.new("Frame")
    		sp.AnchorPoint = Vector2.new(0.5, 0.5)
    		sp.Size = UDim2.fromOffset(sz, sz)
    		sp.BackgroundColor3 = sparkPalette[(i % #sparkPalette) + 1]
    		sp.BackgroundTransparency = 1
    		sp.BorderSizePixel = 0
    		sp.Rotation = 45
    		sp.Visible = false
    		sp.ZIndex = 123
    		sp.Parent = centerAnchor
    		local startR = fxRng:NextNumber(105, 175) * scale
    		table.insert(intakeSparks, {
    			Inst = sp,
    			Angle = fxRng:NextNumber(0, math.pi * 2),
    			Radius = startR,
    			StartRadius = startR,
    			SpeedR = fxRng:NextNumber(195, 310) * scale,
    			SpeedA = fxRng:NextNumber(2.8, 5.2),
    			Delay = fxRng:NextNumber(0, 0.24),
    		})
    	end

    	-- 6) Phase 3 Crystal Shockwave Ring
    	local shockRing = Instance.new("Frame")
    	shockRing.Name = "IntroShockwave"
    	shockRing.AnchorPoint = Vector2.new(0.5, 0.5)
    	shockRing.Position = UDim2.fromOffset(0, 0)
    	shockRing.Size = UDim2.fromOffset(48, 48)
    	shockRing.BackgroundTransparency = 1
    	shockRing.Visible = false
    	shockRing.ZIndex = 124
    	shockRing.Parent = centerAnchor
    	local shockCorner = Instance.new("UICorner")
    	shockCorner.CornerRadius = UDim.new(1, 0)
    	shockCorner.Parent = shockRing
    	local shockStroke = Instance.new("UIStroke")
    	shockStroke.Color = p.AccentGlow
    	shockStroke.Thickness = 2.2
    	shockStroke.Transparency = 1
    	shockStroke.Parent = shockRing

    	-- 7) Phase 3 Glass Morph Shell (90x90 crystal square -> MainWindow dimensions via Exponential Out)
    	local morphStartSz = math.round(90 * scale)
    	local morphShell = Instance.new("Frame")
    	morphShell.Name = "IntroMorphShell"
    	morphShell.AnchorPoint = Vector2.new(0.5, 0.5)
    	morphShell.Position = UDim2.fromOffset(0, 0)
    	morphShell.Size = UDim2.fromOffset(morphStartSz, morphStartSz)
    	morphShell.BackgroundColor3 = p.Background
    	morphShell.BackgroundTransparency = 1
    	morphShell.BorderSizePixel = 0
    	morphShell.Visible = false
    	morphShell.ZIndex = 122
    	morphShell.Parent = centerAnchor
    	local morphCorner = Instance.new("UICorner")
    	morphCorner.CornerRadius = UDim.new(0, math.round(14 * scale))
    	morphCorner.Parent = morphShell
    	local morphStroke = Instance.new("UIStroke")
    	morphStroke.Color = Color3.fromRGB(255, 255, 255)
    	morphStroke.Thickness = 1.4
    	morphStroke.Transparency = 1
    	morphStroke.Parent = morphShell
    	local morphStrokeGrad = Instance.new("UIGradient")
    	morphStrokeGrad.Rotation = 135
    	morphStrokeGrad.Color = ColorSequence.new({
    		ColorSequenceKeypoint.new(0.0, p.AccentGlow),
    		ColorSequenceKeypoint.new(0.45, p.AccentBright),
    		ColorSequenceKeypoint.new(1.0, p.AccentDark),
    	})
    	morphStrokeGrad.Parent = morphStroke

    	-- 8) Phase 3 Physical Shard Burst Pool (60 particles on single Heartbeat loop)
    	local burstShards: { IntroBurstShard } = {}
    	local function SpawnBurstShards()
    		local count = 60
    		for i = 1, count do
    			local isShard = (i % 9) < 5
    			local w = if isShard then fxRng:NextInteger(4, 7) else fxRng:NextInteger(2, 4)
    			local h = if isShard then fxRng:NextInteger(7, 12) else w
    			local cell = Instance.new("Frame")
    			cell.AnchorPoint = Vector2.new(0.5, 0.5)
    			cell.Position = UDim2.fromOffset(0, 0)
    			cell.Size = UDim2.fromOffset(math.max(2, math.round(w * scale)), math.max(2, math.round(h * scale)))
    			cell.BackgroundColor3 = sparkPalette[fxRng:NextInteger(1, #sparkPalette)]
    			cell.BackgroundTransparency = fxRng:NextNumber(0.05, 0.25)
    			cell.BorderSizePixel = 0
    			local initRot = fxRng:NextNumber(0, 360)
    			cell.Rotation = initRot
    			cell.ZIndex = 125
    			cell.Parent = centerAnchor

    			local baseAngle = ((i - 1) / count) * math.pi * 2 + fxRng:NextNumber(-0.14, 0.14)
    			local spd = fxRng:NextNumber(220, 590) * scale
    			table.insert(burstShards, {
    				Inst = cell,
    				X = fxRng:NextNumber(-8, 8) * scale,
    				Y = fxRng:NextNumber(-8, 8) * scale,
    				Vx = math.cos(baseAngle) * spd,
    				Vy = math.sin(baseAngle) * spd - fxRng:NextNumber(20, 95) * scale,
    				Rot = initRot,
    				VRot = fxRng:NextNumber(-460, 460),
    				Life = 0,
    				MaxLife = fxRng:NextNumber(0.48, 0.78),
    			})
    		end
    	end

    	local elapsed = 0
    	local curGemRot = 45
    	local burstFired = false
    	local windowRevealed = false
    	local ended = false
    	local hbConn: RBXScriptConnection? = nil
    	local clickConn: RBXScriptConnection? = nil
    	local keyConn: RBXScriptConnection? = nil

    	local function Cleanup(invokeFinished: boolean)
    		if ended then
    			return
    		end
    		ended = true
    		if hbConn then
    			hbConn:Disconnect()
    			hbConn = nil
    		end
    		if clickConn then
    			clickConn:Disconnect()
    			clickConn = nil
    		end
    		if keyConn then
    			keyConn:Disconnect()
    			keyConn = nil
    		end
    		if overlay.Parent then
    			overlay:Destroy()
    		end
    		table.clear(intakeSparks)
    		table.clear(burstShards)
    		if invokeFinished and config.OnFinished then
    			config.OnFinished()
    		end
    	end

    	local function SkipIntro()
    		if ended then
    			return
    		end
    		if not burstFired then
    			elapsed = tP2
    		elseif not windowRevealed then
    			windowRevealed = true
    			config.OnRevealWindow()
    			Cleanup(true)
    		else
    			Cleanup(true)
    		end
    	end

    	clickConn = skipHit.MouseButton1Click:Connect(SkipIntro)
    	keyConn = UserInputService.InputBegan:Connect(function(input, gp)
    		if gp or ended then
    			return
    		end
    		if input.KeyCode == Enum.KeyCode.Space or input.KeyCode == Enum.KeyCode.Return then
    			SkipIntro()
    		end
    	end)

    	local cancelFn = function()
    		Cleanup(false)
    	end
    	if config.Maid and type(config.Maid.Give) == "function" then
    		config.Maid:Give(cancelFn)
    	end

    	hbConn = RunService.Heartbeat:Connect(function(rawDt: number)
    		if ended or not overlay.Parent then
    			Cleanup(false)
    			return
    		end
    		local dt = math.min(rawDt, 0.05)
    		elapsed += dt

    		if elapsed < tP1 then
    			-- Phase 1 (0.0s - 0.45s): Crystal bloom & crisp title rise
    			local k = math.clamp(elapsed / math.max(0.01, tP1), 0, 1)
    			local back = TweenService:GetValue(k, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    			local ease = TweenService:GetValue(k, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

    			emblemScale.Scale = math.max(0.05, 0.16 + 0.84 * back)
    			curGemRot = (curGemRot + 72 * dt) % 360
    			gemOuter.Rotation = curGemRot
    			gemOuter.BackgroundTransparency = 1 - ease
    			gemCore.BackgroundTransparency = 1 - 0.55 * ease
    			gemStroke.Transparency = 1 - 0.78 * ease

    			local ringDia = math.round(baseRingDia * (0.45 + 0.55 * back))
    			haloRing.Size = UDim2.fromOffset(ringDia, ringDia)
    			haloStroke.Transparency = 1 - 0.72 * ease
    			haloGrad.Rotation = (elapsed * 95) % 360

    			SetGlowAlpha(ease * 0.65)

    			titleLabel.TextTransparency = 1 - ease
    			titleLabel.Position = UDim2.fromOffset(0, math.round(titleRestY + (1 - ease) * 8 * scale))
    		elseif elapsed < tP2 then
    			-- Phase 2 (0.45s - 1.00s): Accelerating spin up to ~760 deg/s + charging glow + intake sparks
    			local k = math.clamp((elapsed - tP1) / math.max(0.01, tP2 - tP1), 0, 1)
    			local charge = k * k
    			local spinSpeed = 75 + 685 * charge
    			curGemRot = (curGemRot + spinSpeed * dt) % 360
    			gemOuter.Rotation = curGemRot
    			emblemScale.Scale = 1.0 + 0.08 * math.sin(k * math.pi)
    			gemOuter.BackgroundTransparency = 0
    			gemCore.BackgroundTransparency = 0.45 - 0.25 * charge
    			gemStroke.Transparency = 0.22 - 0.16 * charge

    			local pulse = 1 - 0.14 * charge + 0.04 * math.sin(elapsed * 22)
    			local ringDia = math.round(baseRingDia * pulse)
    			haloRing.Size = UDim2.fromOffset(ringDia, ringDia)
    			haloStroke.Transparency = 0.28 - 0.20 * charge
    			haloGrad.Rotation = (haloGrad.Rotation + (120 + 420 * charge) * dt) % 360

    			SetGlowAlpha(0.65 + 0.35 * charge)
    			titleLabel.TextTransparency = 0
    			titleLabel.Position = UDim2.fromOffset(0, titleRestY)

    			local phaseElapsed = elapsed - tP1
    			for _, sp in intakeSparks do
    				if phaseElapsed >= sp.Delay then
    					sp.Radius -= sp.SpeedR * (0.75 + 1.15 * charge) * dt
    					sp.Angle += sp.SpeedA * (1 + 1.4 * charge) * dt
    					if sp.Radius <= 12 * scale then
    						sp.Inst.Visible = false
    					else
    						sp.Inst.Visible = true
    						local frac = math.clamp(1 - sp.Radius / sp.StartRadius, 0, 1)
    						sp.Inst.Position = UDim2.fromOffset(
    							math.round(math.cos(sp.Angle) * sp.Radius),
    							math.round(math.sin(sp.Angle) * sp.Radius)
    						)
    						sp.Inst.BackgroundTransparency = math.clamp(0.82 - frac * 0.72, 0.08, 0.92)
    					end
    				end
    			end
    		else
    			-- Phase 3 (1.00s+): Peak crystal burst + shockwave + glass morph into MainWindow
    			if not burstFired then
    				burstFired = true
    				emblemHolder.Visible = false
    				haloRing.Visible = false
    				for _, sp in intakeSparks do
    					sp.Inst.Visible = false
    				end
    				shockRing.Visible = true
    				morphShell.Visible = true
    				SpawnBurstShards()
    			end

    			local bElapsed = elapsed - tP2

    			-- Rapid crisp fade of intro title
    			if titleLabel.TextTransparency < 1 then
    				titleLabel.TextTransparency = math.clamp(bElapsed / 0.12, 0, 1)
    			end

    			-- Flash & decay of central radial glow
    			local glowFade = math.clamp(1 - bElapsed / 0.38, 0, 1)
    			SetGlowAlpha(glowFade * glowFade)

    			-- Expanding shockwave ring
    			local swK = math.clamp(bElapsed / 0.40, 0, 1)
    			if swK < 1 then
    				local swEase = TweenService:GetValue(swK, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    				local swDia = math.round((48 + 320 * swEase) * scale)
    				shockRing.Size = UDim2.fromOffset(swDia, swDia)
    				shockStroke.Transparency = math.clamp(0.05 + 0.95 * swEase, 0, 1)
    			else
    				shockRing.Visible = false
    			end

    			-- Glass Morph Shell (90x90 -> MainWindow exact size & position via Exponential Out)
    			local mK = math.clamp(bElapsed / morphDur, 0, 1)
    			local mEase = TweenService:GetValue(mK, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
    			local curW = morphStartSz + (targetSize.X - morphStartSz) * mEase
    			local curH = morphStartSz + (targetSize.Y - morphStartSz) * mEase
    			local curX = targetOff.X * mEase
    			local curY = targetOff.Y * mEase
    			morphShell.Size = UDim2.fromOffset(math.round(curW), math.round(curH))
    			morphShell.Position = UDim2.fromOffset(math.round(curX), math.round(curY))
    			morphStrokeGrad.Rotation = (135 + bElapsed * 180) % 360

    			if mK >= 0.52 and not windowRevealed then
    				windowRevealed = true
    				skipHit.Visible = false
    				config.OnRevealWindow()
    			end

    			if mK < 0.55 then
    				local appear = math.clamp(mK / 0.15, 0, 1)
    				morphShell.BackgroundTransparency = 1 - 0.92 * appear
    				morphStroke.Transparency = 1 - 0.85 * appear
    			else
    				local dissolve = math.clamp((mK - 0.55) / 0.45, 0, 1)
    				morphShell.BackgroundTransparency = 0.08 + 0.92 * dissolve
    				morphStroke.Transparency = 0.15 + 0.85 * dissolve
    				if dissolve >= 1 then
    					morphShell.Visible = false
    				end
    			end

    			-- Step physical burst shards (single Heartbeat pool)
    			local drag = math.exp(-2.8 * dt)
    			local gravity = 210 * scale
    			local aliveCount = 0
    			for _, sh in burstShards do
    				sh.Life += dt
    				if sh.Life < sh.MaxLife then
    					aliveCount += 1
    					sh.Vx *= drag
    					sh.Vy = sh.Vy * drag + gravity * dt
    					sh.X += sh.Vx * dt
    					sh.Y += sh.Vy * dt
    					sh.Rot += sh.VRot * dt
    					local lf = sh.Life / sh.MaxLife
    					sh.Inst.Position = UDim2.fromOffset(math.round(sh.X), math.round(sh.Y))
    					sh.Inst.Rotation = sh.Rot
    					sh.Inst.BackgroundTransparency = math.clamp(0.10 + 0.90 * (lf * lf), 0, 1)
    				elseif sh.Inst.Visible then
    					sh.Inst.Visible = false
    				end
    			end

    			if windowRevealed and mK >= 1 and aliveCount == 0 then
    				Cleanup(true)
    			end
    		end
    	end)

    	return cancelFn
    end

    ----------------------------------------------------------------------------------------------------
    -- Compact Crystal Mini-Burst (14-20 tiny 2-4px particles, ~0.40s, single shared Heartbeat pool)
    -- Used by the floating Mobile Toggle Crystal button on tap/click!
    ----------------------------------------------------------------------------------------------------

    function Animations:PlayMiniBurst(guiParent: Instance, origin: Vector2, count: number?, zIndex: number?)
    	if Theme.Motion.Duration <= 0 then
    		return
    	end
    	if not guiParent or not guiParent.Parent then
    		return
    	end

    	local p = Theme.Current
    	local palette = { p.AccentGlow, p.AccentBright, p.Accent, p.AccentText }
    	local n = math.clamp(count or 17, 14, 20)
    	local z = zIndex or 206

    	for i = 1, n do
    		local sz = if (i % 4 == 0) then 4 elseif (i % 2 == 0) then 3 else 2
    		local dot = Instance.new("Frame")
    		dot.Name = "MiniCrystalShard"
    		dot.AnchorPoint = Vector2.new(0.5, 0.5)
    		dot.Position = UDim2.fromOffset(math.round(origin.X), math.round(origin.Y))
    		dot.Size = UDim2.fromOffset(sz, sz)
    		dot.BackgroundColor3 = palette[fxRng:NextInteger(1, #palette)]
    		dot.BackgroundTransparency = fxRng:NextNumber(0.05, 0.22)
    		dot.BorderSizePixel = 0
    		local initRot = fxRng:NextNumber(0, 360)
    		dot.Rotation = initRot
    		dot.ZIndex = z
    		dot.Parent = guiParent

    		local angle = ((i - 1) / n) * math.pi * 2 + fxRng:NextNumber(-0.22, 0.22)
    		local speed = fxRng:NextNumber(72, 158)
    		table.insert(miniBurstPool, {
    			Inst = dot,
    			X = origin.X + math.cos(angle) * fxRng:NextNumber(4, 10),
    			Y = origin.Y + math.sin(angle) * fxRng:NextNumber(4, 10),
    			Vx = math.cos(angle) * speed,
    			Vy = math.sin(angle) * speed - fxRng:NextNumber(8, 28),
    			Rot = initRot,
    			VRot = fxRng:NextNumber(-320, 320),
    			Life = 0,
    			MaxLife = fxRng:NextNumber(0.34, 0.44),
    		})
    	end

    	if not miniBurstConn then
    		miniBurstConn = RunService.Heartbeat:Connect(function(rawDt: number)
    			local dt = math.min(rawDt, 0.05)
    			local drag = math.exp(-4.6 * dt)
    			for i = #miniBurstPool, 1, -1 do
    				local item = miniBurstPool[i]
    				item.Life += dt
    				if item.Life >= item.MaxLife or not item.Inst.Parent then
    					if item.Inst.Parent then
    						item.Inst:Destroy()
    					end
    					table.remove(miniBurstPool, i)
    				else
    					item.Vx *= drag
    					item.Vy = item.Vy * drag + 65 * dt
    					item.X += item.Vx * dt
    					item.Y += item.Vy * dt
    					item.Rot += item.VRot * dt
    					local frac = item.Life / item.MaxLife
    					item.Inst.Position = UDim2.fromOffset(math.round(item.X), math.round(item.Y))
    					item.Inst.Rotation = item.Rot
    					item.Inst.BackgroundTransparency = math.clamp(0.08 + 0.92 * (frac * frac), 0, 1)
    				end
    			end
    			if #miniBurstPool == 0 and miniBurstConn then
    				miniBurstConn:Disconnect()
    				miniBurstConn = nil
    			end
    		end)
    	end
    end

    return Animations
  end

  -- ============================================================================
  -- Module: src/Assets
  -- ============================================================================
  __vlth_modules["src/Assets"] = function(...)
    -- Veylith (VLTH) :: Unified 12x8 PNG Icon Atlas (96 Icons), Theme Motifs, & Asset/Audio Cache Loader
    -- * build.py automatically embeds assets/icons_atlas.png (768x512, 96 icons @ 64x64) as Base64 directly below
    -- * Captures chunk fenv directly at load time (`getfenv()`) so executor functions (getcustomasset, writefile,
    --   makefolder, isfolder, isfile, request) ALWAYS resolve reliably on Zenith, Wave, Solara, Swift, SynZ, etc.

    local HttpService = game:GetService("HttpService")

    local Assets: { [string]: any } = {}

    local CACHE_ROOT = "VeylithCache"
    local ASSETS_DIR = CACHE_ROOT .. "/assets"
    local AUDIO_DIR = CACHE_ROOT .. "/audio"
    local DEFAULT_HUB_REPO_URL = "https://raw.githubusercontent.com/TerraKill765747646/Veylith/main/"

    -- [[VLTH_GLOW_BEGIN]]
    local GLOW_HASH = "56ef470814"
    local GLOW_BASE64 = table.concat({
    	"iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAFE0lEQVR42u1b0W7jOAyUbCXZXO///3TbJI6se7GA6RwpUrbTxSIO",
    	"QEjdbdLMcEhRlBzCm7/iq/9AKWXbF4zx7yNgK+ifJCP+AeDW3yw/SUR8MfC9vml5FRHxh4DHnYDvTkTcGXzsnFugPfNNJMQXArdG",
    	"iwBr3IWIuBG8Btwzt8B75iIRPSTEHcC3wGrGn8FgWqYRsYqEuDP4aoMyb6mgKATMynwXEuJG8FEBPyhzjQQJ/AyjNC8GGS4S0k7g",
    	"GXDLJDVIXpesvgcJYRVFJKGU0iQhrUiYmserjTCO9G+DogQNfIYR5xHAmySsUgB5XwKPXmfQ4/LZI5lEQmiAR3sC+Ezhy2r4RkJL",
    	"BWkl+EjgGXQSTCIBXxL4J9gAYyUB3xtbStBISCvlPxD4CvC0zHE8CSSMigKyAH5abAQStAQ+94ZBcnrfAp8A8BmA4xyJwDAIJH8G",
    	"Xomb6D1aZpsJfFMFyel9LfEhCRXsZZmfaY4kjAoBmcA/FsPwCY3VowjFVnErwOF9Bp/IwxewX/QzkoBhEEj+CP6uEGZVj1xfqCpI",
    	"Tu8HxfPofQT+K4RwhfmF1MAexcT3APComKgkulZxFC0VpBWxryngDARcQwj/LCMTcSavBpJ/BX8DtQyCt6VCaWhUhqIKUof3eemT",
    	"kh+CZ6sknAVgM8j/sYA/Q8KU1vxMBZJUMZoqSM5uTiv5nYQQqCT8u4wfoIQLSBsJqMnvDiRhvVCUAqnauIyDQEJgFXwjwGhtbQmB",
    	"SsIHhMSFvIsEYOxjkpwpTCpZXCihaSR82yMkh/xDo/pLDRVUz38ACVcIg5oHAsX/jcgppBBcJSahyvT2HbpWAUkFo6ECVMIHqQAl",
    	"Xj1cQaVGbqjGNcVo7DjLlt3gHiRcKRdoBJyUvPCg3NADvqsUjo5VICq5AEPhrCTGK+QBiYBRyAkX+kzeW1jgo1Ya9yjAWhGk4ugk",
    	"EIKknCgHDDCfGiW01mdoxf7LGiJDo0KUagW2SgAqgTdOrb6C1WoLexGghYKnQyR1hEahwpuN93hk3k3CEN78lTrP6Fo9+laNnoWf",
    	"kfys/I70WZ7vEDb3BJ0kcLs6K10dLmIG6uBk+n+u8rJS+0tnBW7wXgK0fbfWudWaGg9KfLOwDN7p9x9ESBY6xLNCQljTEitCt8WS",
    	"OdfnD9rT34XyNjcqwa/FbvB+JgSV4Q0PkRSvAorRun4KnZwbFS5W1YcEfBIRNyBCUoRFwuoQ2AP8KJS31mboK4TwG4h4GQnJiHvt",
    	"5CYr0r9TITPQlraCtLbDVQW/gQgOiUlIkq1coDdEYoxaT6C1vKH3E+zkuEbHpufkbIiwCj4pL0gqaC2X6rWapICOjsyPBEilKjcz",
    	"JvC+pyV2A/CfSmLUwkAD39UP4N1TEfr3AxxajI3+3ZO2tN6m6A2SIZLwUGqF2bEKyARQGEjNRD6ezkIrindj7NnetjgTsSYE/uf9",
    	"nnMBVsFMp7P1rC4quSNTklxzMIJE3CkEno0KMXSvAg4VSCRIe2/pqGvL0did5lNDAcXr/S2lMJMghUsm+a89HJ1I8t7kt64QMlQg",
    	"XUsJikqysFRuOR5/0pgNEkzv926HI3lYI0BaKve4IIHZvhX727fDigqKcjAZjGsuz52vyEi7QfPGWNcVGScJs6NgetUlKW+TxLwq",
    	"19sQkZQwCyAG6vzsdU1uNpoh3Q2Rt78oeVyVPS5LH9flw/HARDgemTkemgrHY3PHg5PHo7PhHR+efvvXf2RfnNVKMb6BAAAAAElF",
    	"TkSuQmCC",
    })
    -- [[VLTH_GLOW_END]]

    -- [[VLTH_MOTIFS_BEGIN]]
    local MOTIFS_CELL_SIZE = 256
    local MOTIFS_HASH = "b6963cee60"
    local MOTIFS_BASE64 = table.concat({
    	"iVBORw0KGgoAAAANSUhEUgAAAwAAAAIACAYAAAA19gs6AAEAAElEQVR42uxdd7iU5fE9s7u3AJcOAoKIgthRxILYO/bYjd1oTPzZ",
    	"W4wmGqMxJpqosWsssfdu7A17Q1RUlI5I751bduf3x5xXXr9sv3svt7zzPPe5bffbr7zlzMyZM0CwYMGCBQsWLFiwYMGCBQsWLFiw",
    	"YMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGC",
    	"BQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsW",
    	"LFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiw",
    	"YMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWLFiwYMGCBQsWrDWYqoqq",
    	"SrgTwYIFCxYsWLBgwYK1fPAf8x2BcEeCBQsWLFiwYMGCBWvh4F9Vb1DVW/hzPNyZYMGCBQsWLFiwYMFaLvhfR1UXqtnewQkIFixY",
    	"sNZlIfUbLFiwYK2E8w8gBqAcwAf8+UcA2wPYQkQmqGpMRFLhbgULFixYsGDBggUL1vwLfhP8+XFVXaaq+6vqIFWdpKofqWqlqsZC",
    	"TUCwYK0+UBAsWLBgwYIFawGbugP/l5D2c4qqbqSqm6nqIaq6UlXv9F8bLFiw1gf8GRjoEO5IsGDBggUL1jLA/y8I/q9R1YGquo2q",
    	"DuXP5/F/pwcnIFiwVpsljKnqfaq6vvs93JlgwYIFCxas+W3qcX7fUFWXqOpz/HlrVd2SX0NVdT1VvYNOwNahKDhYsNYjDKCqZfy5",
    	"n6p+o6p78fcyVY0HWlDLtODdBQsWLFjLVfxJqWpHAI8D+AHA5QAqAaj30iSAjgBuBvARgGdUdQ0RSYYIYLBgLdtEJCUitQT5uwAo",
    	"AzBMVduJSK2IJEVEw50KKkDBggULFqz5KP6kADwGYC8ARwCYCqAdQT8iwaBqOgKPAfgOwK7cI1IBAAQL1iLXiLYwFbCdAAwC0AVA",
    	"HYAEgGUAvgfwDoC3AMwN6wBCBiBYsGDBgjXttV1EkgCuAnAogPMBTARQlQb8g45CJYC5AM4mILiKxwj7RLBgLdOSAObD5ICnAVjO",
    	"+V4DYCYDBnMA1IZbhZABCBYsWLBgaNK8f9J3jgTwAJ2A+wB0hUX3slkcwEIAxwC4GMDRIvKIO2a4u8GCtei142AA1wC4TUSuCXcE",
    	"IQMQLFiwYMGaB++f4H9NAPcC+ATAf2DUnnwafKUAdKDD8DGAe1V1zVAPECxYyy4CJiXoYwBLAIzk/8pDb5DgAAQLFixYsGaxn6sA",
    	"WADgnwCGALiaRb+1OdZ8VzOwFMAFALYC8A8AC3jMwP8NFgwtswiYP0+DCQFM4b9r+f8w9wMFKFiwYMGCNcWCvnSbtKoeCCvqfR/A",
    	"OQT5ZWmyATGP5/tXWNHwGSJyc76fFSxYsOa/hqjqTgA+E5Fl4a4EByBYsNUCXoIFC1Yw/SflNwATkTpV3QHAa7DI3rmwwr9KrxjY",
    	"gX8FcC2AYQD2FpG33DEyfUawYMGCBQsWLFgxbccrVXVfVa3w/x4sWLCC5lNZuuZd3t93VNV5qvq9qu6uqpuwE/DWqjpYVTdT1TdV",
    	"dQUdhp91A/a7grpjBgsWrOXuzcGCBQvW0A7ABqq6BwFGWHiCBSus0RdUdW9VfVdV1/WK+mJ+JoDf11bVcao6RVV3VdWNVXVzVd1C",
    	"Vd9W1ZWqumMa8O8fa2tVfV9V947+L1iwYM1rDw7zN1iwYKvTAdiHiiUh8hAsWOEbuKhqL1W9XlVHquqxvhxoGiegN7MA01R1f1Xd",
    	"jb/PywD+4/xeoaqXquoofl8zOO3BgjX/KH+Yw8GCNfKmHRYfQFU7qOqBIQoRLFhJ5tX+qvqhqt6nqmunoe44MN9HVd9R1RmqOlZV",
    	"v1PVfhFHIebN08Gq+qqqvqCqm4c7HSxYi9h/u6vqOsEJCBYs2OpYgLZU1W0ClSBYsNKk8lW1q6remCkb4H0vI/CvUdVN0tUR8Lhn",
    	"qOpXqvoHzzmIB8AQLFjzXStUtR0DBR+q6kaBDhQsWOOA3v6q2qu1e91ccA5Q1S4hAhEsWGk6AHs/7+dlA9b0gLsf2R+lqtWsDYip",
    	"asJzJAao6jOq+pYrCg6OerBgzX6NcE78H1T1S1V9RVUfTCcgECxYsNI7AIM9rm2sFd+H3q6QMFiwYA2SDeimqreq6qeqeoDvKBDw",
    	"f62qdaq6bqTQ91hmEP6iqu2ilKBgwYI13wABFcHmqOobqvoolb/OCk5AsGANPwkrGJ2raOXKJTuo6qYhqhgsWINnA44moL9JVbt7",
    	"TsBoOgD9sUolyNEC9gtR/2DBWlRgIE7Z7TGqegWze09SBGCJtw4EJ6CVWFjYG7/hVTWARQBaZfGNiKRUtRxAVwCT3K0JoyNYsJLO",
    	"s6TLBojIgwAOBtAewPOqup+IJDnvBMBSVd0TwDMAFgPYT0RecFz/0PgrWLBmb3HO+RsAjAXwAoCBXAMWAqgCcCud/aDuFSxYA9Jf",
    	"eqrqXk1IRlAa+foHqOrugfsfLFijZwMcvedfjAQuUtUHVfVjVT0m3XuCBQvWIqg/B6nqLNJvj1fVhVT3elBVp6vZJYhIAQdDyAAE",
    	"QymicsrvMwHEvXS8rK7zcV+N/NFrA5gSRkSwYA3fsIfZgBizAffDsgEdACwDMAbACgCHi8gDjuvPaGHRNL/g2AcL1qQot50A3Azg",
    	"fACzAfQHkASwEsZI+BeAOgAXquoWIlIXggDBAQjWcA04JgDYcHUtCkzvX6Gq96tq54betAkqlEWF7QFM9p2iYMGCZXXUU/V0AlI8",
    	"RkJEpojIiQCWAugC4FIRmcL/peozJ+lkpMK8DhasaWA8OvO3A3gXRv3pBmANOgDjAfQD8BaApwC0A3CzJwkcHPngAAQrdRYAxn/v",
    	"qKptGnOzVNU4Ob3DAewNoCeA0/i3hvT43UKyLoB5IlIbFpdgwfKizHVT1fUI4OurwZ/0nP1uAAYAaEPnIlXfIkOe43qq2i0AiGDB",
    	"Vi/1h5H8owEMA/B7AJ25F/eF1ft8BqACVpP4FwAzAAwFcBkdh4ARgwMQrAGi4TUA5sJScY2yUXqAoh2A6wj4fwDwO1XdiItFrOE+",
    	"XgVG/xkbRkGwFp5y39RT1ZB6rs+XAXhfVbcWkSQzabF6OuJgAWAKQKo+hb6M+iupRlsDeJ/nDACxYs410jclqIUFC1b4OqSq2htW",
    	"+Pt/AJZz/reDBf4WAJgIowCuB+BHAH8FUENMsDPndKACBQcgWAPYOABrOXoMGk8J4M+c8LV0AtrDFADiDaEA4F1fZ465OY14zcGC",
    	"NWbEPs7NdxCALfhzosg55ZzmuwG8COBpNvApKzYb4KhApZQW5LmUqeofADzNc73b1RIU+nm8JteUbAsAg/hz6EAcLFj+1J8UgP8A",
    	"eBzA2wA6cc9vA6P+zQcwnY5ALwDdATwJ4BEACRgVqJ23DgULDkAwlK4YeC4sAtezobMAXjpwJwBnwvi/nwGoBjATwI4AzqKD0FAe",
    	"/0AA07gwhQUlWEvk6tdyfPcHsDEBd20xzq4DziLyuYicAOBcAMcDeF1VtywkG+BF1Huo6m48HylR1H9LAK/z3M4VkRNE5HO+rqOq",
    	"7llIFDFyHzcG0L8+9zFYsFZK/TkLwFoALscqzn8dgX5HALNgWYFpxCBtYNmBa2G1ARsB+CfnYcCKwQEI1gDFwJNg0fjGSAd2A3AX",
    	"gDIAD3HTXsAJDwBXqOrQUisAEKQIgB5cWIL2f7CWNp8TqtpXVfdS1fPoAKyrqmeq6nBK/8aKnDtOwedRADvBCuifV9WLVbW8wGxA",
    	"WwAnqGoXWDRQiq0j4jVfBOB5ntNOIvKoExkgWO9Bx6BNPkEOvrcn79mZrBnqr6rn8d72DRKFwYJl3etTqroBjIb3a6/fB+gErMF1",
    	"YDodgh9g2QFXH7CA710G4DeqelCgAgUHIBgapBh4ciMUA7tmPlcTmIwGcBUXgQ4AHgDwBH+/SVXblCoj4R1jTQC1IrIoqP8Ea4HO",
    	"fAxGpesFoA8si5aAReB6cW5JPRV84iIyQ0SOB3A2gBMBvKaqQ3JlA7ys4yQAc2DKHzWFnJMvEaqq6xP4nwLLHB4vIjM8kQE3v7sD",
    	"mCoiS/Oc98J71Yv3LsF72Yd/a8+6gpBBDBYsPfVHAdwP4FYAX3HOuKx7EkBvzqkpnF8/cv3qzTWhEyw4eDePeR2Dh6lQhxMcgGAl",
    	"9Na9YuABDUEDorRfUlUPhEXilgO4Aqb9W8aNuhJW/DMZwBAAF5eQCuSuZz2w82/YvIO1QOpPjYh8IyL/EZFzuLlOEZELROQeEZlY",
    	"H239NN19/WzAC9HagBz6/D/CqDV1+ToADtjTyTiVAKEGwG4i8lia/gHuuJt68z6ezzXyXt0jIhd49/Ec3ttveK9DACFYsPTUnyu5",
    	"r19HB7wush/3hen/z4YpAM2CFQKvSUchCcsG3AzgS5hwx62ONhj27+AABCvRnMWqYuA+pY6Me+nAblwMYvTq34NxAJOc8JUw+a+/",
    	"cbE4r1RUIAKSSkYVJofof7CW7NCzGFY4p78hYC8r1abp9QSIi8h0Lxtwgl8bkKF5mCu8H8eAQzwXFc+jHyVVdaCqPg/gIgB/EZED",
    	"RWSi7xykWdv6oUDVr8g9+wbAOO9vYc8KFiw9+E+q6jYAToVl5irT4I0Egf4yzwFYAgsI9uL/Hed/JYBLYJSgQ1X1Vw1cIxgsOABo",
    	"tcXAqtqrxBHymEf9WYfe/I0w2o8fjayjx/8crBlIGxgVqKI+5+Nt1v0ALBKRFSF6EKwFz+cUgCTn9RgAo/hzstROb5pswI5ebcD5",
    	"vqOQBpRPgPUAaM91QHJE/VOqehyAN/n63UXkdu/zk2lUv3zHfxL/lSpgXXT3bBSAMd7fUmGkBQuWtsA/AVP9+Sssc9YmMueSBPx9",
    	"Cf4XACiHRf+nwShA7j0prg+fwDIBAPA3Ve3XwHLhwYID0CqLgSejhMXAXjowSv1ZRi8/aikY9/bvHhXoj/X0+B3g6Oui/8GCtQIn",
    	"ADCFrTGRvzVUh2C/NuACAGep6nOqun4kG+Dm41QY/W8NWCFwtqh/b1W9n9nBv4jIL0RkrCvyzXBtbk3rzXVleqGZP++4Y3gvEcB/",
    	"sGDIJu99DYH9nXTwo9SfJB3yblhF+4nz7z/AgoCd+b4Yv3fBKtZAdwD/cjVPIZgXHIBgpe8M3K6+0UKP+tMVP6f+vOtRf9KB9Qr8",
    	"nAp0vqpuUwwVyOn8q2pHRhV+CPSfYK1oXjdatJpA3YH2BwDsyvn8uqqe6gF1t2kvJSj/nyLgSNT/lwBGwOiJ+4nIbZmi/lm6fi8Q",
    	"kZpiI4Y8l2QYUcGCZQ30DQdwNKzhV4cM2bY6T+1nGkwCPMb5+iMsG9ArjeOgsODhfAAHADhPROoCFSg4AMFKWww8E6aVX18akFMC",
    	"uA5G/fkKRv3JBP6jC4SjAlXCGoR1KOKc3Gv7AZjrIpHhaQcL1jCZBy8bME5EDgTwFwAXqerzqjqQQNpt+OMBLI4qGUWi/tfCool7",
    	"iMjnOaL+6Wx9WKdRhL4fwYI1CHtAVbUKwB2szZnBfVvTYL0kjP/fDhaQc2pdZcQe1TDlLY0wA6pgyoF/4++XquomgQoUHIBgpS8G",
    	"XrM+XXKp+lOnqicAOBZW4HMZjAKUyEN/31GB/gbjCg8G8LciqEBO+38tT/s/WLBQKNyAm6aXDRARuR3A7tz431DV//MyExNhEb0k",
    	"gASBvYskvsV5u4+I/M1t9PlG4r3XrQPSoPItNg4jJFgwFEL9SQG4DVYr8wT+l/oT3dvX5M8zveh+HFYPMA9G142KA7gawUcAvAKr",
    	"DbiZNYJBFSg4AMFK0ShLRBbSC+9TTBaAG2hSVfsSwAPADTD+Xocc0X/fGSmHcQQvgSkBnKKqe+VLBfIcmG5UHplVH6cmWLAWGKmX",
    	"hgK8nlxnXETGisgvYNmA36vqC6ra33MAUgAWqmp7Vb0ZwL0AngQwXERGuQZj+Ub9vYLEtQgaxmZzADxnJRU4/sGCFUz9OQomAHAW",
    	"jK+fzLG39yGgn+YFBOOweoDpdBDaZDhOGYAr+bodAfwpqAIFByBYaW0S2BOgiHSgA9n/gnXgfB+Wwu+SJSqQzlyx0JuwhiJxADeo",
    	"aicvso88KQA/tGQKAIFciIAEyxcYH6CqW/hUmgK6+NY3G7AbAf+bAH4BoCed/QMBvAFgKIAjROQiEVnpov4FFu+6184BcDkVzn5W",
    	"+8M5E484K1uo6gGhT0iwYHnX+HWH0XzPxipxD80C/stgmv4LYdF+//Up7tVdPEdC0jADJgG4HCYecK6qDiuFXHiw4AAgFAMDMPmu",
    	"dqpa5TIDKEAJgNSfX3CSX+F1ACzUkrBU3/UAvoXVJlxJ0BLPI6MRg2UAJuZDAWiuoI5ALmQ2guU7vw8EcLWqXq2qO3oFw0pHINaA",
    	"2YBxInIArAv4BWCXXgB/AvA2gB1F5O1Co/4ZPneliExOE+13dQRJ/m1HVb2aUsUHBqGAYMHyrvG7F8CLsKZ8nXNE/1OwyH5PGN1n",
    	"kbePKzGCrw6WrkmgowI9D6sRrABwC4U+guMeHIBgJSgGroPRbwbUk/pzM4wXWJWv/naGiMFCGH0gLyqQtwisBWCFiCxpifQfPitV",
    	"1Y6qepSqtgkjuFXI9dbnGG25qd4Ik8U9XVXv4fjp2JDKQZFswG0A9oOl8gXAaSLyOxFZ5hoKlWK+Ru+ZU/Tx5sw9AE7nvbiRfOK2",
    	"TeFZBQvWRNchV+N3Jkxl66I03X7TCXIkiQV6cd4viXD947CsQC2dBM3iSLSjwz4ewGYA/h6oQMEBCFbaYuDeDmQWEBGIUn86F0j9",
    	"QRYq0AOwlOG/qAqkOaKVA7Aq+t8SHbWUqq4J4FfkT9YE4NFywX+B2bhMgLQDvyYBeBTAxbCiul0A3KWq56hq/4ailfmUIxEZA6P/",
    	"9AHwiRedT5Y66+Guh9d2DoC7eM2v8B48ynvi7k99mg/W61kFC9bEqT9JVV0HlrU7LU96rRDYrwFTAvwxTYS/DFYTtBBGE5IcNYKz",
    	"AVzKve9kVd07UIGCA9CqInoN2BnYFQP3znWuEdUfR/25vB7Un0xUoGthVKD1AVzldMUz0H8quJFPbUkpffccCP63gqksfSQiT5cq",
    	"ahqswRV44kUW6VeU4PnWet04O/JvI2AqXTfDsmY3AOjTkCCWUfg4jBJQBqAt57M2lPNER+MGXuPNvOYRfFlH3pNkusZkjfWsGoKC",
    	"FSxYCfceF+i7H8B9AD7Novmfbh/vzjk/PcLxV+7ly2DqQL2zFAL7gcG3vRrBf3k1gmEOBQeg4QouS7ExNlWw5l3bROSgATnKkKpu",
    	"BOCfWEX9+QLFU38yUYEWwahA1QB+o6qHRz1+b+L3BzCfhYTSwig/MXZX3gHAQyLyYYg2ojkp8CQLjLiB8+tDVd3DAcVCP5rfe8Go",
    	"dAv4N6FzXQXr1fEyTMd7eiOsUSms0gFPNULtw3Re28u81ipeu7sPC3hvehUjGuCeCZ/Rh3xmKASMNGbztmDBULjkZ52qXsK587c8",
    	"qD9RClBvWBZ/ahrsJ15H4K5ezyDJ4gR0IOvgWwDrAbiJ8yfsh8EBaJjNxH3VF3SpankTLxb8AV4xcCbVH258N8Eq918D8G/Un/qT",
    	"brJ3hOmD30aP/1pV7Uk1gliEwrR2S6L/eJSfjgB+zft7u4hMLYCmFazhggIxRm/jqpqIAnQPyG+lqr91XPgCm9n1Rz2j09xYBas6",
    	"8GqkGc8WACZ6EfqWJFmY5JqwBa/Vv3b/nnRF/bMs/fnM8nIkvDF0iqpum85x8MeWGz/B8Q/WmLWBqroZgHMBnEIgX2hjzrVhlJ3Z",
    	"abT+3Wt+gEX/e2QoBPYDgwlYV/FLYE0Fj1bVo1ra+hUcgKYjobchZfTKPaWZYo7XnkCuqRcDz6ZnnY4G5DbVs2B82lkA/tyAkpvO",
    	"478BlnrsDeA6gl/xuLdduMH/2NzpP26TJ/jfgAvvZBH5DwsmJUQMVxvIj3kqTClGb5MiUpcmyu/mw/4ADi5ifszhBldbT0Ur55Sn",
    	"27xj3KC/zZPKlGhKhYl5rsXf8hrTRR8TkXtUbP1ULZ/VnAIpSgkAvwGwabo11B9bTlnJywgmos5BmLXBSoh9XM+Qh2BU3LGwQtxU",
    	"gVivGyzLNjeNA+DmwAzOwbXyOL7DBO8DuJ1/u1pVezvRgfAEgwNQyomwCJb+OllV+3tFbVJISh9GrTlAVSubaD2Am5jfsRg4EdHR",
    	"9qk/l/L1/4RV5bdrwJR+nBvs5TAVgSNV9UgCroQXLZ3d3AvxfIlPVd0ZwAEA/isir3iOQYj8N0KNTgaQ7+Qt26hqH1UdqqqHqeo/",
    	"VfXEDPSPeTCOa75pal+aNwlgwyLXTfdZG8KoMLNgVDp3LKes0cnrmq05qEx1hVJcGtBBrsvhCLtrGc9rdGuUO/dq3pPp3j2WIvey",
    	"DfmsphTorLXlmvZNhuzRiRxbh6nq5k760D2LqHMAr79DcAiC1VPyMwngH7BC+Rtg0flUgcG7NgT1c+kgJzI4APNhdLy+ea5zdbCs",
    	"3Z0APmJg8PaQAWgelkDz0tCeDuAhVR0EYH9V/RrAW87bzCMa6xbjjQlUN1TVL7x0fFPrDLxYVZdz4k7iZqReROAmGDXnZQAPo/TU",
    	"n0wFwZ8AuAPAeQCuUdURAGYxKtmHEYGWQPmpAHAYoxz3iMicPMdZsBIqyBA0dof1oujO+dsfpmqxFoMClbAC+I4A5qvqE06C1jvs",
    	"dwAOBVDh6lPydOISnpJGfRz6SgCbA/g/mETvBFgKPQkrrleYJGZa4Opl2TYGsJ2I3MFxWlL1ngJpPVDVUwB8ICJfZ7in7vfJ/LkH",
    	"gO8ZUGjD5zqY9+bHemZZaiMZhXycMyVwaYtVjQvVy/61Z9CjC4Djec7LVHU2HZdvAHwN41aPBTBHRBY39jMJ1iKpP0lVHQ6T7b2b",
    	"++tcWJa9guM3lee+3Z2sgqUeDS/qRC+DZQF6c73KVAcg3mdX03m+BiZL2gnA70TkqrBfBgegIVRYvlLVHwHsC+BXqvoMwZmk6zrp",
    	"D1ZuoNvz9y3Y7j7B1ymAptbYaTw3yEmubTej/+dgFfXnykZ8lnWc4LfC2oFvBeBaEfmlqvYCkBSRec01Qu6B/x4AjuBieBv/Fhaz",
    	"xrv/GwD4Dzel3nTClJvXAo77iQBeZdRqGn/fH5YVWx/AZ5EoVqzI7FiKG2Gi2OJjri//5jntSiBZy/H1Jh2aGSKyNMs4i3P+/RbW",
    	"Q2AHAH8QkR9cpLoxxqcD/3T4LyI4vhHAmd45pmsMuIxBnI0IXnaFFf2WARgDUwYaVU9qXYLPKlWkkyaR8eKcs56wxoov8vx7MYi0",
    	"JtfhI+hAAMASVZ1Op2A9ACeJyHdh/QiGwrNaKdbNLAOwFywT/TZMQne8F91PeDU1UaDu9uxuXH+qPdWtTIXA63HNnR9xFtx6WsOv",
    	"Mlg/gu0ADKKT3w/AluHxBQegoaKCMRGZD+B+boLHqOrHIvJBhNfp3uM7BFtwAV8EYKiqPuva1TfRrMePADZlo6BFABz15zKP+jMO",
    	"loara6TTi8OKia4A8CCMCvQoF6SZkchac6P8pDhG9gDwvoi85/0/bN6NOAUIiuMA/krAP4vzdgk3uzr+X7ihraSjnOBm9Fl9xqH3",
    	"vGfTwRhUbHSa87kalib/iNmlDehEH06Q+VQO+kuSjsTVMIrLmQDeU9ULReThaGS+gXTIleB/ENee7QBcR1GAWLZupHQE5hMsTwAw",
    	"GsBjAL4TkeoS0SYH8VnNLoFDJN4xE3QwlzB787HnZJQRLHWmo9AHRjM9nM88UICC1ceqOJ7PgElPbw9gb47DFwF8znWxDUyjPxUB",
    	"7HV0VNtybuSaE7Ng0f/OsFqaCh4vyX0/BcsmDGEAcF0GZl7jXNnSy2SGsR8cgNLL+XnR/ndVdQKAfVW1H4AXSJ1xdJmu9KAHscDL",
    	"cdtW0BF4SFXHwVK3owB8SaDdlKKh0wEMVFUHaG7ihtNY1J9MKcWPsYoKdCMsGviEl01pblFnAbAPgdmjIjLZ/S/w/Rt1bidEZIyq",
    	"XgdreDOaTm5Hjv92XlYPkW6WU2Bc/x1hKXONcNArYbShcfk6BzynJIFeKUA0CHi/5BdU9UIAu6nqIwDSUs28MTgVwD9U9WkAVwG4",
    	"T1X3BfB7EfmxIbIBEcrPuTDlj+kADhWRF/OcX+sA2Ilz644M96W+51zGLGSqQJC/AYwbPcMbU+5+78gxNYVjr8yL9oOAqIb3YypM",
    	"LW1tAAcBuJNjOR4oQcHq6eD+COAWAI8AGEYn4BKOy9f5NZdOQGVkfPYg3pueZc1TrqEz+J61SJusJV6qImbaDkbXS8CofHfDaHAT",
    	"uF6jIaWFgyE0AvNVGERkOoB7YNSAX6nqph5o68xBuyWjbH7jDIHxiDf2/t+uqRRteZvYeAC9eT2/h6WcZ8N0+VeXE+fSirfAIq19",
    	"ABwvIiu9hiXNCfy3B3AyF8p/++A/LBONbs4Ze5K/H8VNrcJTr3C0nKSnaR/nGjAJwCAWovnPb4WXLSgmGqwl6kWQ8pSN3Py9id+P",
    	"zjV3+N6EiEwQkcNh6lS7AvhAVY/2PiNeouZpjou8rqo+AeDvsAZAO4jIi67YNY/DncR16x5fPchl10o017TIqGMbAHUiUhsZh3EG",
    	"jyZxbMW9cee+HHAqZ2CkDWtNqgA8EIqAm23TwKaGj8oZBFkK4FmYJOglsKj+cdyLT4MFOZfzdW7t6ss9e5oXyIhFvsTr8ruUTuxK",
    	"WLT/IBi18jxYdusNGPXvnwDe5evacx6EyD9CBqBRswFUxXiJ0fy9VXUAgJdEZByA6zmpe3KjPJ0D9EdYVf2XIrK4CVNTlqjqdFU9",
    	"CsDF3HSuosfdpZGj/1EHspYLwwMAdlfVU0Xk1uYQ8fKK/AbAuih/66KZAfyv9jkdE5HvVfVVGPf1Dm5qiTzG4xcw+kVXEZntbeQJ",
    	"j79aaOR7DAMEKMW49qiJroh3mareDeAsVf2viIxN48AgQgeK81j3sBD/agD3quo+AC5ibUA8Es0WVY1u0OLJDUoaBRKo6skMONTQ",
    	"0X/IgXhH+8kAdF3N0jawyOFlIlLLa64rZXdj/rg+n1WhdKgaD7zwkJJS1a4wKtpjHFvtMtCc1DtOWwDDYZ2Ov+KxQvS/ma1BTXAf",
    	"UK8WyTXq+hSWiV8fwJ7EN/vx769wLVxJB2ApjNKT8jj8fiPAhAfep8LobGfBgqMpjuVHYdnTJXQk2vD1sQw1CMEQMgCNWRswHiZJ",
    	"JQBOUtV1vf/N5MY1GZYZeE9E3iVlSAqIZDXq5fGcphD0t4NxhVcH9QdpiiPbwzIA1/NvV1CitcnqAPvF4qwhOQTAK4xmSuD7N421",
    	"ic/pflhWZghWRfBzRepHwzJ9W0SiUTNhXNm+RUSplnOza8iMx39hkebfeNrzmuUr6YCliEwUkUMZCdwOwFvs1v0z3XrvZ3+zrvGO",
    	"97Pjq2pfVX0M1vHzvwC2dOCfn1uX4xzrVLUMll0bJSIjXEahge5lGz6rQq0fqADEdcuNjS04lkbnMV5i/OwhsCjpw9ybgh46ml3P",
    	"kfMocZ1qgrhAPSe0HffgibBg5ukA7oIJJ1wGq885GFYAPJfAvRfB/dYwetuxnJ+X8OufsOz+cljtwPMwas8tdCjqYNmt8khDP6Sh",
    	"ZQZDyAA0djZgBYCnWMx5gKp+KyKvei3j3+Pg/4K/uwxCsonqANepqkvtTYa1Aa9qIjw7pwN8L4CdGYG4CcZPlCZM+SmDSXx2AfAf",
    	"EZnlR3uCzv9qtyQdtFdhvNVfwDiuuTbGMk+3fzNYnYxbH1aSy9+riPOpRP07AWcrjnWR8tsA/E1V94SpyCTynOeu5ulFAtm/wmoD",
    	"ticwWECwAK8PglP3WEstLeAKqqt5/3aGRf27wLJ8DzIgsXaea6UrQNyRa9eZjTBualEcxasXwREi9SWbeX0FyvIENgcSbD3l1UwF",
    	"ayYdq1V1KExNbJ6qQkQeWc3ZgGy0Nnc+FXR+F8Coky/RER1OpyAJU/T5c0Q+NMX31MIYESmYUEE31+yTY7ktVtW9pLKsSXVeLU6w",
    	"4ACsHg19gvrPWSB8oKqeBCsQnqWqX8Eq3b/ghJc8OkWurgWpjgvSBZxcfyMg6tzENhYhWBgEYHhTpAJ54L8XjKM7GybxWRdd3AP4",
    	"bxLzOC4iC6kwdQaMijGZG10qw2ZYDiti+5HA8++R1yZgKfFCM0YTAezg1LiKXRcyvc+tQyLyKXuTnAaTOE0VGFFLwCQD74IV8P0S",
    	"xt99HsCHdGScUkhbft8VRg0og/VS6AOjEWwJoxfcwv8flKfuuF8zUcZgwMekdGXMrtX3nrI5V1dPgaQQW8k1NQqsdoTxpmcQOKWy",
    	"ODsrYbzpXQDcLyJzQ/Fvs7RtvaLbC6i69xcRqVlNz7OMe7/mkRUo8yQ+34fx8wfDIvgLYLUDs/j6mTzuEr6+jvN2BUxivY+X5c8l",
    	"oewCCGtiVc+PUAsQHIDVRglyBcKLGAnbEcDRqvo2jMv2pov4pNt0VLVCRKq9QuNG9fydU8JuxTdx434MwHNNEPy7TqbfwqgCV8Co",
    	"QK8BmLC6eZQRic/NGBV5T0TeTyfxqaqdAazFfhMhE7D67T90APaGUc3aZmlME4cptnwNYGNvHrmNex4s/V2oM+Kc7o4wGpEUKwea",
    	"bkx5IHYtRupiAJaT358ocL7HKdd5r6reDKMOHs/zvYw9U8roZPQG8LiIjOV5HALg11xvzoY1wKvh65N5XrMLwCRV9WwC4+Wq2pd1",
    	"CRmvvx7BB4XRFjrB+MuFyod295qQxSm3LDABidF0jDpkica6zMnudFDvDtMWzVF8oAymcPMCgKEweuspFBU409XVNLITMBXADp4c",
    	"Z770oCpYZH8C/z6fDkA7r/Ova5pX5nH5E14EXwronB6D0TVR4BwMhlAD0GCUIG4u7wB4nFGtfQHc5YoN04Du9gDOVtWjvahxrJF5",
    	"gG6R+QMslTcFFs1s00Qltpwq0H0wGbyuMGnQ1TrO+Pxcjcj+3KCfEJH3o43jvLHQH5YCDhGM1Tt/XYfvr2Ddp/dgNKrOezZxj2qy",
    	"hFGuMoK5ngD2Je/dFc3OBLBOAY5jkqD8IG6gUuw6wLWofQ6gewAs8v84gMNUtacrls3Btf8Z797LKHzJY14C4EgAI1R1H6rdJHnv",
    	"5qlqW1W9FlZb9C2APUTkdhGp4WfXRmoJMn55vQLWhdFh7oTRtw7IpExE56d9PddYd00VRSit9QYwmeCuhn/fl2NoOlYp/BzpKcnF",
    	"vfWhjsDqAI7Vzxq41iFYw+wTA/msX6HDn2A2bQCA51V1F7cuNQIecOvEWI7DQvd+x82v9Bzb9h6dp8wLAqtH7alPMW+gAAUHoMnK",
    	"hU7lZF4CYB9V3cTnfHtv68rFfBiAf7nXeR0tG4v6sy2A8zmpruJGVNGEC2xcFPYKRlqHA/gtryWxGik/HahisgaM8jMh4hgIn6s7",
    	"xyGw5mtxAr54kPJb7WvUfdyEh8AiygmYisVCWES+CtYg5xJYQ5pjCQifV9WbVLUfwVgsXy6/N9/nwGoJ5oLdxAtxDD3Q+zsAn1IP",
    	"/yeH041FVR3CjXMkgCdgVJ4Ti12rvXWvTkSuhXH6pwF4RlX/xbWkms7um7BI5yUicoDTri9y3Lv3nAoran6d1xRjEbH6187vaxM4",
    	"XxS5Z4VYO37GkiKBi+OA91PVm0ibqmOt0F2w4uwO/NsyjrsajsVq9plZj8GlZCj+bZbrzA6kr0zhs01xvTkdRhl9VFXP8fBAHE2D",
    	"ApSPI5EO5GsDYIBQBBwcgCZbIJwUkRdgOra7qOp+pPv4m/psAoopjBb+S1VPVNU2DZ0NcA3MyGe9m97702ia1J9cVCAA+LuqDqYT",
    	"EEfjS3yuS2AzTUTuotzi//D9uaA7eciNYZSANZ3SSqABrTZz4/0pzssDYQ2bljAqdgBMteI5ALfBGk29SNC2LywbdRqA0ap6BqNg",
    	"Cc7fWJ5rx0oAHzAwcK6qdvYyCoVswFtH57BrmsfOwDsBeINjcTmM+rSnqg4qVlXLC3DERWQ0jEb1e1hvhQ4wPvDNBDs7i8jfnUNc",
    	"zLj3nO7tYV1C72REXekIbK+q7XjNfrFtb4LndkVk3sTL3JXBmhPlBUK4lpdxLMRV9XRSfk6DyXjuwszrWJ7jCQCeAXAtHaeeHIsL",
    	"+ftiOg6h+Ld5mdsPtoR11l1Oh38hx0Y/AEfDmnBdqqp3qGrXAteBxu5tEazp9nQIDsBqlgv9HtaQpi1MLnQtt1ly823Hxf0RWLfO",
    	"3wC4WVW3aeBsgAOnf4V1p/wW1nCjbTPprldHkHM3QVl73rfyLFrhDSXxuROB4Gsi8lImiU9V7ayqw1T1t+w+uw4soneFql5IJ7Gv",
    	"qpaFTMBqKwaeA6PGbAvgtwBuJRC7EtaK/nZYweYGInKyiLxIid9dYYWw02BqOHsA6Eanr7aAKLdrwjMHwCkuo5DnGuCOP4Xjqtrf",
    	"2Lku7Uyw8bWXkXoJ1mHzVJdBK3b8eXQqlw3Yk9cSB3ANKT+f8V5rMTU7HoWyHZ/R+yLygdfs61sYjWrHNFkUl434qgSUCcmTjpXg",
    	"dVbx811H85kAjhKRnbEq23QaHco9APyba8SVHIO3MtuxC4D/isgMdx/DDG4e0p90WnvAssSfcL5PJgZ4mc55V6ySytyH2cWtnRMQ",
    	"9oam2+gzyHoHByBdo6GlIvIYTOniUFXdLTKJO3Hx/xe/ugG4WlUvUtXufkfPElN/9qLDsRKmrDPf09xtiHQdGqhr4ZUEXtsCOJ9p",
    	"8XhD8zi5GB8JS8nfLSJfOm1vf1N2DgGB3SawCO1GXrfPPjDKyZYwmcBEWDJWa++GO+lcngWL9P4JVrC3iYj8XkTeF5GlfP4JRnad",
    	"jN9mMHm8BIDNVfUZdgx3cqOJPDIRbWBR4XsBnOE6jufxXjfPJhBgrItVdT4pVe3G63jNH5/ctG4GsCGA3fh7rL7rHteZUQTcXQDc",
    	"IiLVBMTJEgQvDoQVA96a5jUvAdjMrZ/e9WzIeTe1HhQCzXMsJbweBZvCMi09uN7fLiLricjDqrodjIJ1m4gs5tc7InIh14vNOQbL",
    	"OCa70BEN1jxx0Nbca5fymU6EydfOgGWVDoBl5B+C9dtQAE+z+3aysSjCwfKut3Lr6x7s61Dp7fnBWjNHMVIgPBLGMe4DywZ04OR3",
    	"A2UTWFHeH2GUgn0B3KKqB3rqMvWKAHhUgE6wSGUc1l33TW5MyRJy9F2jmzpv44y2BEc906ltYHrkV/P3ixqSCuRRD9aARR8FwB1U",
    	"PEm4KACpFogUVU4WkTtE5FcwtZRZsIzL5QB+KSKXicjHIrIiRPVWTzEwn9MIGIVlCxHZVkSuFpFvvfkXdxswI921XPRPIPjvBNO1",
    	"fpUg9StV/Yeq9nKFtmnGpnqqFvMAbCciM2G0o+NUdYsCOtpm0pHfHcB4EZnqnFgvSDEGFoH8NSPrqXpuYOrRFtoR0Lji21Q91y8X",
    	"RT0awJMi8qMXgXPqRzNh8qR7ovTKdJvAisDTOhFe5+Q6Ve2lqv9gxuEAOnZPAujPAM+JMBWYiynnmfCaRcZ5Td9yDG7LhmF7c4wi",
    	"FP82L7yIVfKfS2HZuGpigDYwacvnYN12+3Nv+BpGB3sTwE2qeq2qVrq1KNzS1V/QzXXuYCrI7QZg19CYLzgAmQqE54nIvZz0RzBK",
    	"VwOTARsIYC1uLNfDCnJXALhQVa9W1Q1KEAGIMyJ2JT9vDMFK+yLBvw/2Yx49ZyWMs1oDi6bGCEyWcfFbjlVFkr5DIEWqAj0B48RW",
    	"wahAZaWkAvm0HlXdhBG7r0XkYQC1jvbA124P4GJVHRwpQPQ39pkw2tVSGIUh6QPLYKs9Vf+yiIz1nlnMB6+e4k+lqh4Hqwc4GRZ5",
    	"PklEbhCRC2Ap/fdgtI+vSf+SLM+7mmO6gq+bDqPpDWd9UCH0sDoPiK7DKOPrLgiQBljfS7D+y0ILkHM46a4QMFUCx9Zl147l2vJg",
    	"lut5DUBvrpu1EfWQ+pxHFY9TnYYD7Ap8RVV/SwB3HsfAziJyhoicBssG/JLFyAO4Fv/U8djv2eCOy/EwVkReDtHFZhsMbMsAYAyW",
    	"CYjDKHLVMLrXJGKB/bg/VnGvPJ944GgAT6jqgEAJWu3N3FKq2klVL4Vl76cT4+wa7lBwAHJlA94kYF1CADsPVgy0ibfJvAPjAT7G",
    	"yM+/KBlaWUyRcIT6cwpB+hUwTnBZAdrbPmBPcvFywD4Fo7psCOOxngyjRZRT9/tERlc3haWyk957V/J3KSJLUEGg5KhAvysVFcjz",
    	"9FVV96Hq0FMiMiISSd1WVW/hIh1jVCfqCCaxqjBxJKzoL+UVQwYOYROpB/AjPB71xEV81lDVUwD8l3PpcQD7iMjNIjLFFYRRFngn",
    	"jonlMLrKh6o63D1vpwLlrZVxALU8j3IRWQDjjHcHUJYFRLu/f8vv6zoqCufip+xXImkoQDERmcEuvEeo6jpR+eIm1GBvUwKkO0Vk",
    	"SZrrcTUPywC8DStwdhH/9WDR+8mRosxCrMaThQWo4OU5hcPZDO1WPvOjAezE9cKdx3uw7M6hfPYPqurtqrpNJLIvLpviAj+B9988",
    	"ASPn+abcaythkf4uMNGBuXQCy7BK3now98Vyvv4OACfRUXiRzIBkRFo6WMNTflwAZ0tY4f4I7uNrEMMMUdWykJ0LDkC2bEAZo8Bv",
    	"cGPvCOBTblDtucl0gGUA7qIjMAkmE3YjKQF5Fwl7qj8dWGeQAHA/slN/okBceV4OsFczYtifIOcoWBHbKTClirV4LZ24gNXAdNPX",
    	"BrAXHYL/A3AMLHW2PkFzDY+/jD9rDqcgHRXo96WgAnmgo4rp+t4EHuM8p26oqt7o9U8Yx+c5JkO00emYfw/g9bCZN1k6UMoD8g7c",
    	"dVfVC2ANfA7kHNpHRG4VkcVepNZRwRwwfIib/9Ws93hJVR/3snquOVA1wekGPJVaHm8JaSDL8zj9pZwjrlnOYM7Td9NFy73mREJH",
    	"ZiaBRlOt0TgVpqDzSqbmfy7YAlNaqQOwHf/Vk5HVFfWgcGzAZ1TNddyNjQ1U9XFmgYbwWW8qIg95Y8FlZaaIyL0i8pWI/BbG9V4J",
    	"4AZVfUpV9/QyTRoZVwFYNM/1JAmLFLtC/46kGc4DMJ77ZRmsPuAtFgBXeFmrznQsj4YV7d+tqhfS2Q2UoMaJ+jv8djLxzj9gVMPj",
    	"YMpc7YgR+gfHDC27EzDq3w1QCIzrCGyncvIPYoQowUhTB4LJPzOSdwSAf6rqf2EdNOc5qbssEeQYwfA/CbTHwGhG7b2ou9/tUrlR",
    	"1hFQxzi4e3lfPbmIKSyTMRsmYzgNpl09B1bP0AmWHhvIKMZrPFZXTpY1eU7b8PMX873T6TDMYSQt6XUQjEcckyQXyCdgKbgDAdyq",
    	"qrsBWFloB1D/flI7/DAA40TkWe//Q7kIbE7QfzkX8D35zFZmU4ni9c2MNAoK1sRUO/hzPwCHwyK2c2DZpud8+UtSXJLRjd/bPBbC",
    	"6Hz/AXAprNnTweSI/42RfqjqUo7ln3X1zTG/ESmMj3kgd1cAL3L+ZwLMjqJYrap3AriMSmQfF9thm+fsg5KiZfI8R3w4LLt4jrue",
    	"HHShOlV9nff5AwYVEkXuSeoBsaV8tkl29P49jKYRgym6Xc66ip+6Q/tjIyJNqiLyBYCzVLUvna+rVPU3sGLfNwLob9aiAmUwmtc2",
    	"MAWxjh6F7DTuUR25Z3ThvP0ARhHaGVab0457XAfuGafDOmhfCGALVT2ftT2JAmqFmkpdhDQT8J9k7d95DDb+hevJGVxPpnJP/xWs",
    	"t9N3QVY1OADZiuRUVafw/vSCyfd9AZN5+4oAMsaJ35bfn4bJhR4G6xq6lar+R0ReYoQ/5kWYo9SfI2CUnGUEq0u4oLjOlnWeM1DJ",
    	"xWhNRiZ68PcE3z+HTsQUWPpyGY8jBCDVXMC250So5SK4P0G6A8A/eO3CnSRqTzoGg7lg1tGhcK+fDUvjr/A6Zbq24m3IlRzMBfdy",
    	"ETmPqfe6AoCf8n7uAGva8qKIfEGZ0eGwAu0NCfz/ToetC6M2XQDME5EV2RwP/j1s7E0X/KuqDoBlqXakY3sVgGdzAf8M8phCR3wM",
    	"gF/SEbgM1rjrSFW9WEQe5FxJpBkruRxY9/9Fbi6y6dciERmdTpo2g2rZCFUdRaGCUQDqCnWgeZ1JvjfFdWGpy3SwUlcLFC5oB6MQ",
    	"vsG5GM92372eLGNVdRosSxnnWrUS9ZMgruW5HU1nsC+AjwBcJiKv5Bob0efpFZX/AOBPdMJ+TZBxnqrezzVofpidzQr8O4e8N/fD",
    	"XtwbxSvYX4eBv47c+ybAMt8vAzgEFvVf6anGVXLfu4o44U8AXlDVUymHK5FAU1PHhsmm2tDLrXtcv3dk0OZJOmgdiI32A/AsLFvz",
    	"DbHZdqp6TzORVA8OwGq0pQT5lZ4X6WcB2nqFdMJBNxXWIOYTDsg/EqjeJSITIhEzR/3pAdPhBkzy7yUC1UUcuO1hVKS1Cfq78Jxq",
    	"CbincoOb7hX3qhdNK+dx/E3yF7yW92EpsTEEzm9wEfTfo/zbBBifTrk4doZx63pxk12f76vhsafA5NNmwzIHSTocv4f1CDhdVZ8V",
    	"kXdyAYbIfSvj4tsdwI0iskRVD2AUeC0Aowj8P/G6dO4KU/ZZyXPxMyrBmpmms6puDaP4fALgLBF5PxoRKiQy6xw+Tyr2FUanfwOr",
    	"xXmASkIJACv4upiq5tsoy1cSmkVHtZybU6F2G7/2F5En3TqSJ9UQXu+CAzmH6ihpegdBLgrILMR4vF9y/bsnC5Upk70KS9NvB2AC",
    	"szEo0AmJ05lpA6CLqr4GU1aaT+rj7Z7ykRY4NvxO8a6b/KWsKTqYzsCFqnqSiHxSbFYmGFZHP6BlIvKaqrbhfvoSI/dJWK+H1+gg",
    	"3M6xVcd9fzSDT8NhWaUqr8uuk5V+AUYfugrAk6r6FxG52V+jGjmar3mKeSgdmjUYzFteoAR5g3cC9qL+cQBnch27hgHPHgyCHstA",
    	"5IfEO6MZFNwSQCcRWVBE8CQ4AGhdnQH9du4xgsvdIlkAeDrhlfz5LZjKxEEE1psxqvgcU/kOaCS5kaxFp+JeWFFxLwL+blxwlJNx",
    	"Gj97Fje35d6EdfSbdpFJ70/+alhHw6EwTfUZ/P0xRrS25KLXIRIBj9Eh8Cf3IliB9Neeo9SJE7AvLKswxIEmzxn4BtY850gAdzIS",
    	"ujTbZPSAXw8Y1WMqTK1je1U9Fqbe8AmsuO9rnp9blAfQiXoHxtEc2Qg9EII1rFzfZAC/F5GnIxKP9eJhR7rmJmFSv09xkzmdQYEp",
    	"APqJyMQiNnOX7eoDYCypAXltQl4WYCzP6QRVfRPAwhxz52cUJVUdCpPJ3YSOfJIb5FBGsx/hGpWV2uSK40nDOxzAvSIyLV8A7FGb",
    	"ZjGbcUahoMG793Xs+N2Z62YVgdcNrOeqN+jynER3X2ZyfDwAyy5OamjgE6z0vgCf537cs0fAaF7lDI6luMcthtFkP+Vel4KJDPya",
    	"AHO6B5J92usEGO3kPAB/UdXNAZznapJKpL6Va71MMDD4o1f7t5x/1xxAXov4vDovg9IQmRt/3TmbwP52zvmOsCxiD2KvO7xA6Bzi",
    	"t62IS173WBzBAQj2PyBjOif+OlwcKjiJ0mUBou3EO3DS3UFgejyAcwHsoqq3i8iXHNC/5cLyASw6fgqB9FJ+/kcwXqFrThLl2reL",
    	"nLNmSW3FGOXYi8d5C1Y01wZWkDeRzsq7GSZFlOrgJpZ4nzuX5zuK59eWC2Fvbswb0slYzAhJd5js6bmeJGG6rr4pVR1E2tK3vJab",
    	"+Ww+AnCTp7DS1jsn4eeN5v/a8b4Ga8aROxGZDWvA8xNILXVEzUsxz1TVO2CFwoMJ3j9V1WsBXCciywusA3DFhO8WIRPoag4egtUc",
    	"HS8i12fKAnhgXFkr8RtYHcz3AC6AKRitB8uY7QCjPA1X1btE5HVkoC5G7ETO+7yzEWmu5x0GOBL5ZoK8fgZtAZzDNWQ515ER7AEy",
    	"s9Tdxz0KogMjixkFRjOid4RNfpV0dCcYvWcUVjXr68z9u4p71Q/cp8UTtpjAfWU/Bp6igNllC2pgdUXfwOru1lfVs0Xk8wittaGD",
    	"mXXeft1Qn+HoyXA1dKXO/tIJP4Dr2MPELl093LMcq6SIXySmWsbrH+k1fHs9BAGDA5DLEYhuaE69YnekzwLAywYk6AiM5gIwnJGy",
    	"6xnBe5i/f0Xw/z2BwWyC/Rp+ngP7lZEIvBbAY3OFh/3oALzFKOpm/N8yWKOTczk53s2j/4BGvruiqvJINGAGLGL/oXdPqgg4+tEj",
    	"X0tEJvmLoR9JJMdvG07uX9KR+Jie/zce8IeXhl0By6aU8Zmtz5/nhaHdIji8jsuupTymn0VQ1V1gkentYBHeP3Bc/YkZsxNYH/A4",
    	"QWECQDZa0Hx+pRzXvZDN36nOiMh8ZhTPUNXnRGRiZL7EPLWjKs6ZEwlqrqXznfSkTT+DZeUOhgkZ/ENVX4UJGYyJRtC9FPxgGL3u",
    	"EhFZ6eRZi5B27cD1baUP1qPHcnQfr6/HYTCe/wAGAP5McHYqgI9V9X3SBN/yovexUkReIxmBWCNEc4Oh5AqISe4/C7lPJWAZ5B7e",
    	"/lsHy/ptHqHClBFEngXrHj+GYy8aEIxzL32YTsMVAJ5V1csBPERJ3JJ0uM6DmtNQ49PJjreH0ZQBoz+V5Ny99aaCGKWM6+9KGEui",
    	"judQw2d3CIxNUcOgzVd83pNh7ImtmYFJhkkQLN2GJFjFse/FSZziAuBnAWqy3EONFAk/Dmsu8wk32Tu4+KxJYPsuFwiXnquCRazL",
    	"PUcklS5SnqfVMlqRYMFyzDvHNjDZ0ckEAeVFTo7oObrC43a8ngoCqEmwouo2XDw399RI/Bbelap6FO/XNjDe8lJYHcFfCP7b4uf1",
    	"GC760oHHHcn39OE9mF4PnfFgTUeyN1nilvG+pvuuqvo0jBrXDpZq3pPykI9x3p4L48k+pqpvqOqWrlmUpykf5cUO5Hzo5voGFBGd",
    	"dvVDL3G+nuaO4ZpTeX1NhhN4/Jr1BifBCuUSkeyho8s9CqM6PQ4rrr5LVc9W1R4++Pecnf/j/HqnSO67u/ZunK9tKL/4PwokVFFR",
    	"iiZsqapv8PmswWexlYg8xmaOe/KZtePzeVpVd40845I0avKPGWZm81pG+H03BpNquY98AquFa+up7E3kGO3kUVzKYVHuD7ivxjLs",
    	"KW5P7MS5chyMZns6TNGri9OwzxGo1WawZ5WUAuStzUlV3RjG85/s1Uy28z7PBTIPhtGTn+ez7cA1Yh06JZ8QF/StZ+PW4AC0cJDh",
    	"FG46RzIBrhZgPQ6uujxSYzG+1g3eq71IeBdYJLw3HY14mk6d9V3oHPd/Ty4+47jZqrfALALwFB0bF22PlWhR8K8lTkegP+9BBwDD",
    	"uAAmvMr+foy4HgtrnDQBppD05yzA3z2fakb/l8KyKxVel9ClYXQHiwJ/VU0Q+D9FINyOgHm4iDzs9RKIi8hyEbkORgu6GRYF/1RV",
    	"r1fVNb0IddxTyqnEKrWbumLntUeDWgngFo7zXZwuPcH/YAYY/kbw8lsAN3CD7JjGAU55MprzYB3Iz4Blzk6AFfceGmmK9wtuqreW",
    	"APy6NXQho3Mdec/EaagT+K+pqteTi70r7/2mIuKoWO75LGYn8OF8hu0APEod/13pTJTUEQjW7CxJQYkBBOaVnJsLYbV2ZZwXCc6h",
    	"SqzqVSEe5WUE95ftGNyKZcEBHXjs52FZtx0B7M35E8sS+V/gOe2pZuJYaYmafCZV9UgYleduBjK6es8AXhPAnsQ4c2GZllNhWc9+",
    	"sL4Al3jNArcLtYDBAchnMKciE7IcP1cEqsnjPvqR9goReY4g3A3cMoLcmgYYkDEedx/+/Cz+twtvimD6LS52BxVY+V/QwkswvrZH",
    	"29mGk71aVduo6oHc3IfBMgV/hRX1fc1FMB3wd8+rlh6/K9py0cS1CG7mB65uAP7e5lLODeZNrFL0cMD/uUizp6STDSWI/EFETudm",
    	"8g6MDjBaVc/zOk667rA70ckeF+1EXWTn8piIfAaj1p1MCc9uqnoZrMC/E4zn/0eYelcHT9ov29ws5z0YA+BiOuHLYDTGuxh97wJr",
    	"EvgSi5Lj9VS+cfLGI2HZweEOFPF+l6nqeaRTnsV7vZ2InC4iP9B5iz4f94yf8xyBKj7jN1X1SHZzDo5A61QTUxgtVDgnKyPS1T7V",
    	"Zw6DSr0jvXlcge1rdEjbRf7v78EpvvZ4WA+Bd2Dsgq2zAGb3t+/SOCAtvbGXa/J5GbHCn2G1GF3SrGFOQvgX/P12OmZf0DlbAqNr",
    	"vQdTHasjtmj1RfvBAch+X8bBKDrtPZ5ZMVmAnykLUc1mCP/2CoxjuH4DDEbHi+vGaMOnHgBJpUkzLuBitgnPZ0WJx4gD6D0YiXyf",
    	"925DVd2YdJ8HYUV9o2Fc66v5c9sswD96/G1gVJ/JHoWqA3XXNWz0AfiragXlK9+ERccnw6hmexH4p7zo888oHh4VJcZjfiAiO8Gy",
    	"VfMZbfpUVffi69pzTL4I6xXSl2CiPhEoRxu4lnP3MhjvdVdYR/FTOb8qsYqGqAVk7Npy83wTRqe5BRbxv57XtxQmR1qva8AqalQ7",
    	"Oh1vs1CyN5/TXly3/sF7e6yI7ERd9TjBXF2a5+PXK6ToCOzFZzyZz/xNVf2lqlYER6BV0n92gdXe+dluX+xCvX1xJkw0I5Wm0/3n",
    	"nA+7cc+UNBlpgWXi1oUVDb9OZ3dbVe3odchGM6YAlWKNdk7/trAM5hecqxW818kMGKcHHQDXj+l5mFJggg7UrVwPP4axCbbO474H",
    	"B6CVWzJNtFwz1AJIAXSctbjpKaNeU+jlRh2NUjzfFTDFkK6cFNlqFtrAsgALPW+6IYqF1uN1vgGLyncGcBcB1OewWom/wyL+lXkA",
    	"f//ersPIysec/ClGcXp5/P+wwbde4N9VVU+ko/svgsH9ReQ4EXnLgUC/W3C2SLzT1WcE+gEYv/RPdKJfVtVHYFKAH7JZVJVXMF+v",
    	"TZKgdzMea0tulifAuPEa0SdHEaoeSsd5BYB7CGA+ZiSyA4DDVbUtnRypB5/WSQy3I7XpFQBH8969zHv5JwCbi8gDkXuQyvGMfEdA",
    	"+YyPY+PDyRwDr6nqiaraNTgCaC0S36BT/i7nj+bYV6Z5NN1Umgz7fwFsy7nh8ICLTHelE52iA70UVsD6Lh2CbXLgMW0F63TCozCe",
    	"DJP7/hfX6a5Z6vYc9/8gPqeX+PoqLyMzwVMkXAkrCu5DHNKq8UBwAJCzGViCIFTTLAx+FiCZ5/2u5qbdEaY8MIFflQSvtSU8/xqY",
    	"1OYBsOKXzzNE/90i46ROn4dJbm5cwloAN4ErGEmZDCvKGceFcgEsvX8DI4GVXg+EQgDMVjDKw2w6anUebWh2GNKtJ82fBvifA0u9",
    	"X0Gn+wAROUZEPo7wzQsqMHb8e37eMhG5HFYfcD8s4nw9gH1VtSssHS0FZA3TOTIpVd1AVa+D8fUn05GezfnbOUtRYrFBkM78nCUw",
    	"ju00AOezPmBv77xiRQDnWp7vfNKLDmMA4Ajew01F5HIRWebfgwKfUdKvyxCRj0XkGK6NUzgm3lHVc9I4AmGfbHmdxNckSPw2y57o",
    	"g8MJdACqInu9ywKM4X62L8dzHCYhugGsnuY7GDXPiYkILCJdC8sctPZn4mp8ruJ+/Wdigs45sJUf/X8CRrOM8++diLcmRjT/Pyeu",
    	"27G14+CwsGW3CRyM3SOReS1QEShaU7AVfx/DQT6fG3h/T8ayvhb3ov/dOTlyHdstZi9xIh2E0kb/6+iddyVIr/b0lyvpELUvAvjH",
    	"6NlvyAV6lOe0OTpDe5gEWMgAtA7gn/KA/7kE/ufAaDi7iMixIvKRF02ut7JQpD5gDCPNV8GK1s/iuNyCa0Vn11G4wIK4NciHv4/B",
    	"hz/Bupc+y/m6jedklHKfWAyjF+0CUxY6nyC9HYC/qep1qrqh7wzlc1zegzV4zvsxOnceLI1/DTMzY1gHIKV4Rk79g8f7SESO5XW9",
    	"yDHyjqqe6zkCqeAItDjMszUd5tnIno1zwhXjGOjrkiFLH4dlrjbgPj4XVvdzAvfTpxj8ciIAFcQXUwFs5WhorS3r5CmYnQBT93sN",
    	"1oW5Kg81wngk+v+yVyidwqoGoZN4v12N0zewuo5tOaeTwQEIls5cIWxtFlBbSC1AHYHoFvx9FI9dx8VgvQw8t2K59t1hqe6P+Flt",
    	"c4BqlwWYDssCDIPJdJYiC+DOaSAB0I8ef9JRGdaj06JFRCkrYXUVXxCsxL3/def5Tw+FPy2/uQ830gGqejGsGOxsbsK7isgFIjKO",
    	"ADBWTDQ5D5UeJ8M5FFa4tjUspV0DKxiuAbAtz7UuE93EO8cUi5VdjcxBMH7ryQQdHbhxfgvrdp0oIV/YzdsOPPaHsGK6NlglG/oQ",
    	"rLv43SyA7ulF3GNZshm1vPcbw7Ktv+JacyTpFN+q6u5uHpeycN9zVJwjME5ELqCT8xLHzAhVvVhVB3iOgBRD2SoyMxKs4WwXGJ0t",
    	"n+Z1CS941CtNoa+jz/4Io/UMh2nR7wWjzr1LQItIcfE8nsNGML36VoXJXDYPRl+8AJaJG+E1E9M86huj0X/fmWtPR6zae84VDDR+",
    	"BaNrrtma5UCDA5CdczeT4Lxnmuh5obUAjv6zNkFwimDVdef7humuPiWo9I9xI92K0bWnC8gsOHmzl+hd71aiugRXULUxPfJ5XuHf",
    	"bF77xsjcXC0XrWow79vXnqKDu572PP+FYWi3+NR+P1X9O6y+5HgP+J8vIuN9AOiBbClxRMsBgh2plLMcVsj+iScteI2qPqaq/X26",
    	"SVTPn6BzKKzA9zxYQeyJlMSr4diOc948ApM13J1zN47SOAArYSpi3b2utzFYin0hrKPw6QQzxwD4j6oewUzIz2hBEVpWf1V9DNan",
    	"wFEmXgLwuoisoHOzjap2a6hivYgjEBeR8SJyvucIHA/gDVX9u6r2y0dEwAf9zsF0nxNm6mpfI5KU5O3H+dgmB9BUgspZsGz9QG8/",
    	"FI9qt9ijsnaFZQFughUZd8igWKd0DhKwbEFrtcNgUf8ZMNWxao8WmG3fd8o/NbDof5UndhCnIzE3sg66mo6R/P/Q1swKCA5Adgdg",
    	"IQdUpxxFQvnUAriN1Of/f0+PNAFLBS6EpRDrC7jrOBkO5GeMzsFzTFfkPIOL066w2oQV9VT7qOXC2IsgXb1mKt9hFX+/UApUHZ/P",
    	"RpzU/r1zlKu1YBSDWSED0DJpP/y+JtU1joTx7rdjxH88AVkfVT1LVbemBGQqAgBL4Qy4qNa2nEM9VfXfBO77ed1Dn+bG962qXqSq",
    	"nRwFwOPT91PVa2AKFjUwLvEVdJg7cmNLYpW07kgYr/gwbm71lRV2UbY1YVmHl2DUPbeWJAmO2nOduRSWxl8Ikx/9t6ru6N1jB8A6",
    	"qepFzFgcBqMvXcx14RQAX6rqX3h9n8KitQ26X0UKumN0BC5gxuZ6jqnXOcb+J7ORCfSz0dNwVb2ANSAImYDVjne24n72I4NFDsj7",
    	"X+LNnTgDarO5l4gHJJfAMuvDYeIV28I4599xb6vKgAlcPdz3fN22DACkWlGvpaSqtiXmeRPWgHAy17ky3t94Htz/x2HR/0SEylzJ",
    	"4GwsTSByJPHYtq0ZEwQHIL/7k8oBlgvpC+Dz/2dxoDu1nh9gqgDl9VgI3GK1PaMVT/H3QqOBCa9nwH55eOT58P/X5j2byut2TtEX",
    	"fN0WWFW5X0iPg61hGYVxXFQ18tkdeA9qmogqTQAAJb6tBN0LYCn3w9kcaq5Po/E2lCMB/IsFn1uTfxt1BgqlevwkSamqnQmYT4Dp",
    	"Th/J7weJyJHsWHs059V4WJ+Lkap6FD+/AwuWH4Nlxf4Go6R8ybFcnkbW00W9HicgP5hzqxQOwBGc/8+m6Q/idzyvgNVanA3LCvTh",
    	"fb5KVdci5/8obr5/5bXvx0Lse3g/fsW//w5GXTyW4KgPAUODcvE94O7GzVw2fTucY2sBx5r68zkN6N9LVf8Eq5PYjgAldB9vGrY7",
    	"gPdFZAHnyGI+n8UwKtpS7se1/Ep5ajLr8BhLYHK+x8DqRjaE0fCu89R9OiJzNt+no3zGvW+D1kJH8WqEtuV9n0SmxTN0+s9hEGNJ",
    	"Guzi6/7XYlX0P+VlVir4tThC8/Ix21QAW6hqm9YqB5oIa0HmbpsElbNg6bxsXqLrC7ArjFuWjsbionSO6/cFN9cqr1vwtzD1ECdZ",
    	"WUwzLqd6cxCjEO8W0UHQedDjYFSKPQG8AFP+qCxiI3PNuDblMeZ5QD3Be5diJGAtOkIVeXIA+8DSuS+kueeusUsfALPYaEwaKxXv",
    	"LyheB9eQfWig+UrayJXeBpPy+f0iMgemmw9VXR9W43IUgBNV9XsYv32UiNQUyGNNepz3fWAR/mEEEvcDeEhEPvDGRIxOy39V9U0Y",
    	"BebPAB5U1VMIPuIEnC8TJFTlcI4d7Wg8LLtwCExTf1IetT/ZUuyDYRF4l6LvkCWiCf6/FkZZep+OyM68Hwl+X8h79G8RWUHAI3x+",
    	"D7Mb8wF0nA7gmtZPVa8SkU/9CHwp6zeijoD/vETkYxjFKe18pnrRVgQ0a8KoB58AuF1EZmbYX4Jhtch/dgFQxSxUOZ+V27OncXyv",
    	"hEX84wwcLOJ+ugsduiHcp8fCCvInYFXd4AKPOjw+S/DNBcbe5TgfBqMCx1qAs5jvGN+Tjn6dJzv8JoH/b7l+TmRQIxnh/h/EmqhF",
    	"MBZA0pMa78hjOiqkRihd8xmIOAjW8+gLz3kIDkCwn1JUiAwgZOkLsACWBXgvwi10ke71ONiSBL3RjoOT+LoBeYJgpPGMl8CKjwYS",
    	"DC0vQKY0nfrBM7A6gP1g3XmL1f7vQHD/pjdRXRr0Oy62PWEUqXF5FkMnuelO4sLdNnK/3PHbcxFBQ03yXGCfgKUdN591AXwqIksb",
    	"0yFBKyksI7hOZnhGTj/+e1j6PeoMHKuqiwHcLCLT0j0fD8SnPOC/NzesHQkY7gVwh4h8Ff1sN67pPKwAcIOqPgpr5vVbfsx/ATzH",
    	"QEA3Tz0kF8BpCyvg3x0WTf9zkePdyRUeD0vLv5pnds7RgjqKyDequoz3xEnu3QbgMhGZ5TtQkXtUDctkPK6qu/Ge7M5MwH8B3Coi",
    	"I715VW91oBzOZTL6OV5x9roAzvToBp8AuM0H/ZHxEub66m0ApgxACZ3rztx3Yhy3gyKN8FyQagVB5hIAe9MZfMzL4rfxIv1LvMDh",
    	"2Cx7jutR8y3Hzg6qemczVqXxe/XE86jFaMeg30NekFL5TEYxUHAcLPP4qVccvIyZweoI999fgzrRUVgewVk+NXgkgwzb0QGItbYs",
    	"XXAAchQVMjrQOY9ovKsF2A3/mwVwVJWB9EynR+gq6oH3aXQA3i5SDaecYP17OiJti1xQXERxLEH7bjA60bwcjVOyqf+UE0wkvOsu",
    	"g3Egx3Eh3gRWaCh5NP1aD1ZXMCID9SfJa+jKe1GyYp8o4E8DEtvS6enI7+6alzBatDJEAxvGac8F5qLAMeIMDIRFvZdlcyC84wwH",
    	"8H8EqIu4kVwvIs+miVQn08mGsm5glqqeyXmyFkxP/HsY/ecOAoRO3rjOVmi/FKY5vmmO4AXyyAKM8bKVuTKJ7rPmA+ikqpfAqDxV",
    	"jIROBXCmiNSqaoLKPsk0YNsHzG/AinAP4bEOAXCwqj5JoD0ymo1pyIxAmgjnUmZJP00D+sWjpyXD7GwyHYDfoWP7NdfmTyNj3u1L",
    	"lXxu7b1M/YUMWD1Gx7y9t5epV0MwDkbDbZelps9RVSbD6H1DAfQRkalcN7SZgf+23G9ruc9lygQ4h2hTAvRJvI8pD8e0599vB3AS",
    	"99G3+RmO+x+N/vv7fjeeQ3UavOKCG19xrRqmqre0RopeqAHIvVjMhCnplNejFsANys34+xQ6FolIlgCwFGBfDuBCioFdHcEgWJbh",
    	"da+RWX3HyOtcAHcsQqXHLYybwLR3Z0YmpFPxGcvfB+VRsOwW6K25iM9Lc53iRQJcsXG9ePvpQD85m+Wq2o2qJpuzjfkgOjR1BD+f",
    	"UXP8GxH5QUTqwhRbrY6CH72PeU3AxorIoyKyMELx8NVr2qrqsar6PJ3ibWHZsd8DeFBEniVX3fUjSOURYXa1KgrgnzDe/WxY0e/7",
    	"MBnRJfxKZFkXHH3vY26e9bU7YFK9bXM0S0p453coz/lyzvkjAPyD7+/Aa80o6+nus9+IS0SeZDHuv2DZkaMAvKqqd6jqLl5UURqj",
    	"i6+X5ZstIs+LyEyvENivCQgOftOjAH3AoN4g7j8uSNOB+1x7TzdeCDJ/5B41CqvU9cSLWkej+j9ilWxoNlU/p+D1Dvf8nZuhKo0L",
    	"8vUkOF9A8J7NAQCMMv11hvvjKNPzOO+3hNVQzWQQoJZZyfYZFJaqiH9yyZ2PhtVf9HS1P8EBCOZbGUFcKs/7Ge0L4Eeit8Qq/v/y",
    	"CGh1C8d4DtB1CpQDdVmEgwkc3ihA+SeXV/8VLLV9IEwKsBB1EQdI1mU0sTrNuBOCDNBR6JnlM1zTr0358xdZ6hJSXAgq6HCVAuzH",
    	"WaS5tqpuqqpbw/igfXn/ZwD4nGD/CxGZICILGPWUUATcPJyB6DNyKWtVPZ4O8V106O8BsBsVY9p5PPGCGot5UeIEMwKPEQxcAutA",
    	"+iCjjkMIqmuzOPdug2tXgiLgdjmynwmeyxye22M819489515LXG+tiA9/0g/gTcZYDkDliF5i87FCwCeVdXhvvOAxivqjwfQ3zxq",
    	"hShNu5KBtu09kJiKfKk3dxKcT224D3aHCVpUZ9mjlnGs9kV2ZTsXzBrFc2nOqjTq3bds2DLFgMsQWFQ/2/5dwfXlJiqqnUbH4T9Y",
    	"Va+RSqPe1JXOgx9g9b8SxBFf8nlu3BrlQIMDkDsDMB7GPeucpgFIvlmAGm6IG2FVA7B0Kb4EjPc2C0YFKFT3f3NGJ57hhlxegoXE",
    	"OTBPcKLsAcs0xAqIDLi26xPT8PHcJP+G196L9ylTpsFFBgbxPlZneJ2LzrgIzMyoolMeYF9UtYotyjdQ1a1gWYf1vejEGAAficjn",
    	"jB7PIof5f47vHztMr6btDHiRf1HVNqp6HEzl405G/y4HsL2InCYiX6nqfgCqRWS0a0hWn02U/NgVsE7CQwms92Ok8AbOxTlZ+LZa",
    	"opR2KsMa4j5zDs/lBp7bfjzXoTz3FbwWLXYt4r1U1g38AOAAEXlbRA6FUa/u4uc9parPqOpBpOA1CqhsTIcjWMmyAK/AumbH85yT",
    	"jjYyjuv+lnlk6CfRAajIwR6ogLECvoPRUbpyzMdaomQz58rmvPYxOXoxuMBoHJZl7ce/d4U1OV3boz0uIQ4qgwVg53jPt85rulrH",
    	"11V7AZtdW6McaHAAcpsbUIk8B0c0C+DkBzchcJgLK/qpzJC6quP/+8PoK/nQgBz39xA6D6+WIPofzQKM4mQ5gNdRU4DzsAlWpVHL",
    	"0sgIVtBxGsf3bJXhul0x9RBGWMbwPmYr0HaqJEsdLzcTIFfVClXtoarrqeoWjMZsDEvNruT5fSIin5LKM11ElnjOQkZnIkyjZrlZ",
    	"JfjsfgUr6u0GK6rdWUT+IiI/MGPgaldeLOHH13Hz6g7jCB8La8b1Iazm4ENYY7AUHedYI63n7nMW8rPPi5zTPjzXyTz3fIqXC6m7",
    	"eRVALzrkwrl4Jh2Bu+mgPwVrlgbWGgQL9pMzyXH0Mfe1jbnHS54Z9qWwrPPmOerrEpwDFTBaTDY50ARMrvIdWP3Pti0Yn7lrGk5M",
    	"sTyP61QvG1nFLMz3vFfDYSpqv4IpCg30au6WcI2q499cILczrPh4KF/3OYD1VLVta5MDDYtjbqv10nSaZxMtvzvwR1wkHP1nLCx1",
    	"lU7hxy0G33ND6wOLjCdySJAu44I0BMbZnQvjNSZLmA1JwbIAV5Oa8Fgen+GiJv0JnpdnKCR01/Alwf8Qj4OZjme4PoFAKg8ZsrUA",
    	"zBORuf7fCQyqeA2d6DA5etESPsOF6SQhg7xnqzE3/l6D6dbfJSITfR1rUoN2A/CdiMzweg6UKqWepJPbBpYufxemPX4RTGP+SFgD",
    	"rjc4ftun6RGQaU5LgWtA3NtU94BlQQbDovJ/BPAAP7szP7+uRN2IHX0jJiLLVfUdfv5YT/XpKwCnq+ptMFrQa5FnGCzYT/sN5Wc/",
    	"hinmfVmAWEacAHQ3GE33+zTBNrePL2K2wKn6ZVIDUg+I1tIBeCHNa6W5C6uw3ikB491fm0cn5qiK4jp08D/gc6hgYKYvLBuwPl+/",
    	"nM92V0/hqS5Sd7iCa+s8WECz1eHh4ADkBpATeJ96wygslXkOWKcI5IpcnAPwJQdeOplLtxDMowMxEFakks+57s6o3BsljP5HswBf",
    	"wOoBdodFO5N56PT3hKXrXs9Ae4pmTsCoTC86MmVeBKCODsI0Rlfa5Ij+xwmIlpIS0JmRAMdrrvU6PC4GsDyD5COyKf4EQ0vvLzAW",
    	"1qIeXrdO1zSsPx31GzlWtAFpCy6jeCdM6vNsAOfz56dgikGjvCLGuhz647VZKD7RfaIaVtw3GFbsfDD/9w9Ykd4szq9YQ4FuLzr3",
    	"CYME24jIh65pF1/zNdfcoLkfLNfe/hKsTiXfPjmOrjreowF9zX0ok9LNBFiTsEQeNKDxxBg7MRq9nON6DvHABrCsd9tm6tgK5/Bm",
    	"vOZv88Qq4mGoRbxPXb1O6HNgBb0f8vedYUHH14gfwPf5dOFaPsP9uZ79U0QWlziAEyhALcDi3oaZ7+Li9wVYnx7qRvzfqBxRMacK",
    	"MMbjmiezPD/nGe8MK5KbU6BMZ6GV/i/y87bHqiYb2UCG4/NP8iZjpgXQ1QH0jNQBONnPfrB6gs+yHCu6WK/h3aOudL4mAPjYo/LM",
    	"EJFl6ag8Po0ngImWJ/XrdaTM9boENwe/PiAGS0G/JyLLGwFwush+NzquF9MhfoqA/BNYpqItnWdJMz99x7wv16qyLDx/4bHa8tif",
    	"8LOe4mdfzHPp5mUsGkPq9RWYbrpTTlKvg28inzR+Y6gFBWvSNKCvOHY2KqCuzWXBRsGy7pl6Y7hg3jQ65N1yyIGWce9+n4G/rbxs",
    	"RZLvrWjmHHXx6D+fF3DPXQByCJ/Z4kigoYzPoT1ftzadhB9gohzT+FluDXVy6R1gPR2WwponhiLgYP9jizh4uhU4+QQW7V8LwA58",
    	"/3x6vRV5RK6/54DukUMNqA6mzlMLaxyUaMAoZFsYBeE7WAe9dlkcI3cdAwj+F2c5t5TnNI3juNzKu26XAdiG92VmHk6OO98OpGd8",
    	"KSJfichkqvIkA2+/VYP/mCvgTJfpSZP1qfO6w7pCti05pj9qZCBZx8/tykDBMYxkjQJwASw9fjLXrcWch7E0YgNfwWhFk/HzzGaM",
    	"71nMY5zMY17Az9ifnzmG55AoFc+/ACrQOG7su/JZiFfEXZfP/PWkRsM+2AoDe5zPnzF4tqIA8BeH9Q5YA0ZJSadY5xyA+XQY1smj",
    	"ni9GBwAAdsqQUWjujVXjMPrPCOQX/Y95wb9evO/xDOpDK4mXOhIntCNOKI9Isrtj9uAaPhrA91zDU8EBCOanCeczwtUzIg2WbxZg",
    	"DoBf8n1jYamqshzpQNccaylWdQ5OVxC7AhbZ3hWWzpycJ6cO9aCMLYfVAgyEddBbniHKWEdw0IveuOSxqC4jKAG9fQdKqmFp1Law",
    	"7n2VOSaqeA5AewDTvShuUOUJ4D/OKGA3qvs4YCn5H0IrCRxeoRPR2B2dHcfeRb5eg1HzLuTfbuXfdoJlIpd6IMLNtYMBHO5l2tz6",
    	"tpTv2YnHuJXHvJCf8Ro/0wUAGnv+uM97FcAGqto73+I9/zWqepyqduN742FmoLWqAW1eAA3IZaudGtCQLMDe7YOTYDLY2WhAPr1o",
    	"GqzrdVlLqWHxnOzBear/IFKHuSUDEuMyqCo5wZF1+VwWcp1LR3F0zIkdYNTuF9mXJ9basEBwAPLz9mMchMXYdzCOMLCK/5/I4zOX",
    	"0mHYMMuAT8Gi/9UwHnBDpwhTXCjf4wQ+GOkpSn73X+WkLcuzduLzSB1ANQH/FnQOluYxbt1i0J0/z+DETgXA3+opPzFGorYisP2F",
    	"qp7lovq5osFe9H9XALNF5Lt6yn6WYk6mYIXsMRgn3zUmG8rAwAsw9S4f6JdHghXqbYwH8D0v8Rg385j/4Gs6eZ+L1aTnHhOROVwT",
    	"9vA67+YL/n8Da1h2i6pu7WcEw0xBa6QBbZxnFsBXAxpFQNs2Bw1oIvfJrjloQK5h5ScwAZFNS7hXKQrX8y8lPnTH2ot7/PIC6D9t",
    	"PPrPkgy0Y+dArQuj+CZzNEssZwBnAde6VicBGhyA3JuMqz6fBktBJQrc9FIcrF34+8gchbBR2avvuWhE+YOOE78mvdg3sSqNn2rg",
    	"yJuLHj5LgD8oQxYAMPrPdFgWJZEHZSfaD2ATTlAXZfk6zyJsnwLkqAzBWg6QX5MyrciXvuFRflKqeiSMz/4igFM4n67wMgOxLABS",
    	"VbUbx/3LaHqKRWvAso5ncW14gYo5f46sPeopAfl/i/G1e/C9O/BYc3jspqKs49bnN7k+bpjj2f1EAVDVy2A0gd9wDFypqif5zf4K",
    	"UDWBqg5Q1Q0LGY/BmowaUBJGA9qpAE56JhpQLAsNaDks2pyNBuSCeu8R9A5DabP3+Tjt7pwruc9rCdV/yugwvVOA+k8176+j/8Qy",
    	"qCPVwAKtLjtTnuFaHf2nL8/lUwA/rOYgTnAAmnKkgAOmTYEFIi6aNghGH5oLi5pX5AnSXTvxGhjNx68DcIN4Tw701xuQ+5/JI/+E",
    	"4H6/iGPk0p4dYcU443J0QoymVn/0+gFsDuPwb8LPqymgAZnyvi+FpQRbpYffwqL3ZQRnGwHYimArZyGnB+zbqepVMEreVbAIdxdY",
    	"59opAK72KCEJpy7jqczEGZHbF5bZm0VJO4m+tpAvAD99j/BUc31JhvqAMlj2ayRMEvNPMMWgaFQs2pzLZc7O5nuO4DG6R2T0onMt",
    	"13nGvc+N8xnGWYRb1BeP69SJ3gewFwGGpHs913EBcAXXg7tgUdmXAVzG99+qqj08rnIuUJPgc9sSwMb8ORGyCIXTQ1aT46RF0oDS",
    	"qQHVZsEBtdzX1s0RAHTH/Y4O9w4luC/iKeU4umAqj2vryGtLlaAw1tEjN+CxxhSg/lPHAOBiD9hncpz6wzIoS7KwLJxTsTPX/ida",
    	"atO14ACUzmo8KpAWOPG2iuj/l+eZAUjAot+TmJ5MeFG7akYT9oUV5X4Ni3anGmnRLOeC8iys8c5gL6XnvPF1vcWskCZqS7GqDmBz",
    	"RiBnw9J6hWQ4FEZVqPbavQdrxhk5EallxG5DAANZ8FmbK01OQLcerFFUFayYdSw3uRQ3gqcZefurqvZxRb+RrzpVXRdAlYg84xcH",
    	"1/MryU3IqVvUiMgKbmSZvhZzbEuW+gAneftXL+qWysO5f4fvacdjZOL5uw16cbYvKiQ5530Rr7eO3+vzVctn8CHXiG0zvVZVu9Lp",
    	"mw7gEawSdehItZDf8Rj3qOpOrjg8j/GYArApgP58ljWBYlhU922n4NRoykxZaED5qgEtxqqmYNnUgOLcv7p5zT2zBcF+gNFktuI+",
    	"Wh+s5nDITM7lTjnoMfWhAEmGQJv7+45eP6B86T+VdLC+yiIk4l7Xh/c5W7AvyWe1C9eCdyI1IQh9AIL5gDRJT38Tes/L8gS0SY+7",
    	"Di4UmfT/s02mr2Fc+270yCsJAIYTzDy1GqSrHL3mNVgNwsEwPqR60feNOMFmFShLGmPU8Vf0/DcD8GSBi1GKz6gPTAaslim+sDE3",
    	"3wYyXbhBb8w5Vaaqv+O8+o4b3M+cAb4vDuAkzpfXCfQrI7zdJI//MTeZc1V1aQRg+1klqOofCgwI5JOxKqPTv5WqrpllfXab84sw",
    	"ylwmx9hdX7cCOPvqRQrrsqxVrs6nBywLOCuDSIKo6koYHXApgMNVdUUJVU3ccapg9Rw9PIDlzqUL15IXYXSPzpFn7xyj22B1Wmer",
    	"6iYAbgeQTNMbJAbLimzK8bg2gDpVPZvv/571IXVh9maf16RcDQJQISKfRuZuzMm7omHVgOpUdSQB6icc//nip2hTsMo0ne7LOD9W",
    	"wKjEo7JgCBdAewfGl98lTxGNUlGAUE91MvdZEonOAyYacn+eeCDG+zUARv95NAPN2AVEB/Jzp2QJssbofAxyndtFZE5r0/4PDkBx",
    	"hcBa4OSp48a7Dn//tkAQ67IAP/DnvlxEHNdtXy4S3xSQuixlFqDMywL8hqDsM26mbXm+XxAkVBQAPsoZJVgG41fO5aTuVAD32G8C",
    	"Nqe1tfduoVbBCFZHL0Ll6mvacyxmSsN35GsmeHU5mcbNSlgqeQrnm0SoMuUwaWBZzXz/nrz25GpWSquks79pHvS+5TDaYkM54m0A",
    	"7JNhTeni7XeSwaFSGFVDCNQ0i9PRhmtSlac0Uk7nom3IrudfzA2Tle2rqsNhkowfi8gMf2x7VJhSizi4felFGBWsfZ5zKqoGtCX3",
    	"YsmgOrMMxgBYCxbdz9YVuJyO5CJYEf6/SzBntBGCgp15XQs93X3X/Gs94pRRBeAV1/hzMSxjmwlHKB2AH2DB0UxsCJex3J3z98nW",
    	"qP0fHIDCJ81kDqquBAa5PFg34YcSrC9hdKC8gInoQPZ8bkqbcvKsYKRidUX/o3SBVwH8AhZh/cyrWejAa04UeM1OPnUyvfSOBfIQ",
    	"3SRvSwfis0g2J1jz7Mg7nV8vqOrpANYVkavyABhJEblaVb8AcA4sYneXBxjdRuFkL38L4BYReTJD1HILAINF5K4GiIgmYJ28XxCR",
    	"O1W1KgutwGlbZ6P1OFA7l5tn2zwL75YxqtY5EsFLdw5TAJznBUkkTfBkASwLcwSAk0RkcQPcu8MYrX8qw/+HEeB1A/AMr029eqoa",
    	"AIfBMpr3isj9mbKGpAdN5hdU9S8AlorI1WG2Fu24zYOJWmwH4BRVHc+1+30RmeBHaEvpDLjgkIh8qarLYZTWd/PgyqvXFOwL0mAf",
    	"zzJX4gSoO/HY1d6cSedYTGXQcFtV7VJgn4LV0eCrjkE/ATBVRBZFlLn2gnH/F3IOJgtQ/xnN+1yV5v6m+PeeMEGAWJbMSi2d9mGw",
    	"rMoHrZn+E2oA8reFBOP58uxjnBA7efy/KUXIdDr+3jecXE7Xfi8uOvkW0zRkLcBcTrxtCPyXMSI4j0C+rAinZxEnPehEFVrg7ORK",
    	"y+lABWs5RcAxzqcfyBkuy1Yo50lGvgrgBG4UV9E5XMRxtQzAkQSpfxaRJzMU7MY57ypUdXe/Q3A9v+K8hg5Ook5V23Cup/vqwLWk",
    	"LEdwpxoWdf8Dgwa5+M0xL8DwB763OgcVqcz7fyzDGuYDASkxNQyqOgCWaX0tC9XkA5ia0X6wjOUS3usldAYuZbTx7GzgP8N4HAvg",
    	"Rz7L8pBtLEgbXmEymTWch28CeAgW9T0KwO2qepeqnq6qg1S13KudcZ3b61s34Mbte9yzawpsCvYJjBK2DudLLMM8+ZE/r5UlW+nL",
    	"jI6A0V+2hWUmm3qvijrvnkQzLMNgTQcrClD/WTtP9Z91iJOmZcEbTtFxE1i24B0RWerJOpdcbro5KIIFB6AwUJnPouAGZXdupPA8",
    	"2EQRerwJT+KzMyMka8O6/q7u6nUXrXiFC9r+nPzr8Jyri1y0FKv6AWwKy7zUFnD/k/T023LRDYYWkQVw3XjHAviSPydz8TddoycR",
    	"mSUiv4Fx/f8Ko6MsA3A6N/4zReQdpxoT/fL4yM/DUv6OLqD1KQJmfwqfn6seXzfTl2ZYS5zizjwGB/4Ci3xfnybiKGlUgeJ87WV8",
    	"r4vOSoa5rBFgLzlAv+TqvFwA+BdussMBvCciS9Jtuk7aU0TGwGqLNgJwLtfpHegQTgJwooh8zddqHuPRjb3RAL7nz3Wh1qjgeQ06",
    	"b1UEcHFYPcZJHIuTYX03rgNwn6r+QVW3U9UOrpu3O47nTBerBrQB99m6AtSAok3BkIV/Pg1GMcxn3/+CoHXbZtIJOFoEHIvQf74o",
    	"IAsZpf+UZ3ntBgwKrciCN/xMhMJqwUoWkPBBv5Obbg51BcEByG9hmMLNYu082nm7wTvY4/9/XuRAc5GD2TD6wy4wus1XXrGS5ikZ",
    	"mE1GsNj3gwBhChfw7WH8uvawwsxiiiRdk47RXDD7csNeUYADkIKlGWuDBGiLBAuTYGl65LvI+o2eROQGAtx9AdxBB/NXIjKW4C+Z",
    	"gy4wlVHL4TwnaSJreQKWrawBcAyAj2CSnt/DItwp/G9Rs6Yp2LuU7zmbxziGx1zIz4g1jeEgKVjmEQA+dX0asjz/uIjMA3AqAyq3",
    	"wWg/fxeRv/M1sVwKQBGJaHA9HlXIeAz2M3OBmpdh6nZTARxHIP4ynYAzOWc/4n7wZwAPqOrfVHVvVe3pnrN7Bs4ZyOVsOgUiEZlI",
    	"wLlFAUo1URpQNv65y16ukSNz71RtxhP87sR9sLqZ8dXT0X/ieezF0eZfmdR/6hjo68z7mquwuhuMUfANswrId67nkrD1Qb+qdlXV",
    	"PVV126beXDA4APkD8VgBBXpOuqoTF4fRWRpTII86jVpOhI1hqhv3czKt5EJVzNcyHlfrcQx3nCRMWm85gMNhtKDJjI5IEQ5ABd8/",
    	"kde/ax7SZdHn5ZQ+5gcHoEXKBtYVKSXqKEEfADgNwGMATiVnNS/wxwX9VQBrq+paq7nIXDhHVtDZ3RmWHbyb68/vCSCe9dSC3Ibo",
    	"b47iAY9n+Z7f8xh385g78zNWRJQ+VocqlKpqW1h09FURqY04iZmcgJiILBKRM7hmnSoib7mocTEA3smahplZtC0nOHuZY7APjE9/",
    	"ECxDA47RL+mwnwOT8n2GzvtZAP6jqjep6hGkhP3kDOSZkXH7+/tF0ICcGtAaHg1IMijTzSII7pkjmOhkwN+H0WB6FpAFRxNiTQBG",
    	"/xmRJ/3H1eT043V/liGq72jW/YmDZmVxABy1cRiDuK9Q+Slej2h/PCJhW6Wq26vqb2EUw0NhdMM2XlNZhCLg5mkOaHfIk36yFky/",
    	"17UB/6EAJRw/jZ7k564gqK6mJ53iYC52UDk+XC+e4+B6LizueF/BCrkWeoV1MTo/8Sy0hUyL39cwzt52XFyX5xFBcP/rTfC/OBcw",
    	"CNb6HAgCwbl0ppFvJ0jPgVioqp8C2FdV71hNTmacm+A8zpPzYJFTwJRDroZl59rDiumT3rrSjgA4Cat/qPMydh0JNq6FKWX8DsCv",
    	"YZTG+wD8k3OzM+dqcnVE/1V1d5jK19h8pfy8LI6KyP1el+gQuV99EeI5BLifA3iAAP8DAP+BNe3rCCuOb+c11poIy1I9zb1hMzqD",
    	"R8OKiKfyGCMBjBORxTnqOpIeDeg6jwYkJVQDcr0DZsPkLSfmoPbEYJmFQ0rUkGt1rLO++k/bAtR/tozQf9IV/8YBrM9xUJPl+Ckv",
    	"kLiUAY6C1msnS+vRzVxn441hheM9+FxHchzOz6OQPDgAzYFywMVjLlZVuWdbRDpwMHTl377EqkKzZJ6gv9orZO3PzX2A54zsXwIN",
    	"cv86DiqRFneKwH1tLuLjuBj+wImXwCqOZz7OwOcEJ/28FuLxPM+nI4BlIlITRnKwLE2AYuTga47FP+5x9V1E530Cjy1E5LNGBJJu",
    	"/izgOnM555vrzXE5rM7BKZclI2uPS50P4jzpR0DvKIVJfkZXgrPTCPwvpYNxKEHSzQQ9nby1C42gHZ8i5WNjOjo/beZeR+Vkpmfq",
    	"88W9Zxps9ToCLnP+Bb+Og9Xp3A/rM/MLmFQnuIf4vTxmA/gvLIPQGUYRGgqjnuwAYJKq/gPAkizKTsr/TVTVJaQBvYf0yjPZ1IA2",
    	"R2Y1IGfjCRrbZMlsu2zc17Dodv886xKamhWj/lOJVeo/i9MAaafo043PZ2Ie9J/ePObnACbkE/DxVIyc2lSSf98AFoDtRVwzGsAz",
    	"IjJbVX9Fh7QqOAAty8o4kDTHItaXr1nXA7GFgv4NCfr70/udCeAFLmr7wBQ6vq+HApCTKd2Zk+KWekZwklyMr4EVOd3kNW3aDBa5",
    	"L8QZcApDX/G9XXicL/neeA4nrIITfnyI8AXLVciZbwFyRIIQIlKrqm8C2FNVvwZQ3cAN51zdzmLOgUMJ9vvDJAP/CovYu/4IqTSg",
    	"Qb015QdG0GozaOPX8bWVjOAdwGjkxVyDjqRT8JwX/NBG2vSGA/hKROY6NRmvfiPvupAwC9DUqLaVMFre5QRZH8OaQA2HZQOe4d5V",
    	"4c3dco9eshRWH/QOndtDYbVzx4nITXT6kjkafzoa0BsEcYWoAflNwdLtz2WwGodhDBROzSAP7jcQG0lHZkBzygRwXg5j8CBf9Z+V",
    	"MJWenjA1qHiWOst1uRbOy9H8qxpWn9gDwPWuHijdOPClS12wh39fm/hrXa6XX8KyRXOc4pqqnsh193MAe3hiDcEBaO7dCmFFSr1y",
    	"dN3swElfwUVgCT34iohahuPbVnvp+CjonwaTzRrLSJ/jue1FJ+DzemjYxrwaABBkSz2ikYuoqLIWrLBuBiwF9i5MDWkDRmUyOQNl",
    	"/Ip5zkAlrA5gEh2JbgT1Y/NMybZh1CFYsPp2Kh0I4FgAj4rI117xV1xERqvqlgB2FZEXPWnDUkdI45w7ThXkUqa0VwC4hPNuMSwa",
    	"jxyOjXoOeCzH3FdvjQIsuvkKrF/CxQAehEk3Xg7gw0hkttTyek5VxCmDPcL77aJ5SVVdF6Yecy+pQaEDeNMX2ZjO/SHlaeC/BOsb",
    	"8TVf9xxB8NF0cud4ANsPICV4jGWwDNdCWBbhfFX9ylP5SuZQAyqEBpTKQAPKli1YyP1ych4KPx/CCvI7NJNaNne/1uFa8GWB6j87",
    	"8fmOyYC3nFDIAJjYSCrLPXQZhd2Jn55PR/+J1AA50N8bxjzYkM9tDJ3TaXyNawa4ECZZ25VO42Bex0wGiZpsADI4APnTWxbS+0vX",
    	"8MYN3LVh6cg9eW/HE+S28V5fzddW8vWDCZDLIqB/nhetc018ppO3+2u+7gPkTlFmUwyRiHRgMffG6fAeC+AtWHV9J2+SzYcVAL1H",
    	"EO87A8sY5R/Da6vxnIEyOj6j+fo+BCGdeMx4lixMe77uh9be6S8YSsGx3wPAHwGcpKpPAbhDRL7yaCQvAzhBVT8BMK/EoNOJAMyH",
    	"RevP5vwHgHtgPP3vGO3sXGC3bC2ioM+Bor/BorHnAjiRzsi/qdjyPedfGUoEWLzC3zJu5m8DqPEUX/qwz8NxsH4k07mOxpspdaI1",
    	"WbXX08Jlwf8Lix7vDeAJju+36eQeTpD+XQaaRTXH32AY33s8g2sXq+o4EZmRbo76akCkAQ3mvpUPlcPx+0flaArmgn+TCCw/ynJs",
    	"t/+PodMgzcQBcMpL29KZW+hREXPRwDrAaFQfMdiRjv5TQzzQlnO8LEv0fznXg0Ew7f/pPiD36oHc7535+YM4DifRGZ3McdWGmMud",
    	"y3xYJnRtOo1Hw4KzWzaHZxUcgMIjFukmoZOt6kkQPJSv+cbrYLeSoL8fAe36HOxzuLB9HwH9bSJSfXX820uwDMChsPRossjr0BK0",
    	"CXfV9fvx3B7zjpXyUp7lGZyBzWDR/WEE+2MizkC1VwcwkECoL6wgOpHF4+/kaaEHC1YsRajOA9rTARwP05E/TFUfB3C7iIwGMENV",
    	"xwDYV0TuLZHig+Oyz+FcuRCmytOec+jPDACUe9zaxqC0JHle3WAFxqfCIqx/omNyJJ2DuzlPu5dIbc5x/3cEUC0iIyPA/3iurZ/C",
    	"+hc8zs09gP+mb4lIDwzXCOtxZnPehWWZOxBgL4DVwXXiHtgusj/XwCgfkwhAO1E9aD0Al6rqmcwWpROHEK8p2G7czwtRA/qUDqqj",
    	"AVWm2WvLeG5DYHzxWRlArMtm/wCLordpJg6AU1vbBaaWFi+g+deGDDKMzIBPxVP/mcNxUZmj+++OXDefigYEXY8QYpEdiNVmcG0d",
    	"w3Oq4FelR3GMcRy6GsV/EtOV0TGtaA7PKsiA5p/OGksvtmskLegG2bqw6H85rIDIFQmmCFoPAHCGt1F9AeB2ALfydYs5wdt54DbK",
    	"IXNdcp9glGE3WBQ9vprGznI6M/vDig/HpanE96+jjNdXQWfgVVi9wF2cNBtywT8dRnVahw5AtTe5ytI8g2gUwamTzAwSoMFKgDyX",
    	"i8jTIvILWEHix3QE3lDVm1V1UxF5BkAHVV3fKQXVZ26JyAqCoKMIQq7khnc8He6PCGzacC5oBt3xUtUdpKsPcCnwj3hOx/Mcr+Q5",
    	"HwVgKa8lVoLof2dG5h5V1TVV9RJ+zp/4uScD2ENE7hORFYH602xsGffNmBfEqeK4mgSL+K/kuKuC0XEfgkVq9/Dq5xzfuy+MXvMu",
    	"95o4A1UOpJ3CiG8sS6brab62lyeZW4ga0JAMe5R6KnfziRuy0Ywc4J2ZJ5BuCrZCVbvCOPfOQUvlGVzYmg7R5AzKiY6O2A+s8cty",
    	"7+roNO7BYMUI94ydPj/P83pYjckHsHrI+2HB2wpY5qkigmPiXiaqH0wMIc7x+F2BkuXBAUDz6gWgGdJ0PTloNuemOJ5A9fcwekwU",
    	"9L/mOQzZQH+6wf8qrOjvSA7wutU04FKcBHUAHs4j5Z/OGUjAqE8vRpyB9WHqI/txYi6jlz6ZkZxkFrpWT4KnBcEBCFaiLo9xRpRf",
    	"FpED6Ah8CKO/vKmq18CyfU63XArRmfaUhgBgqapuTRByL8GMK4p8hMC7A+dAKgtoWFrPzUg576qzKJX4tU+P8Bwv5znfC+BpXstS",
    	"videSIaEjpTrzLsdwdgJBHeXesB/dxG5V0SWFavvHWy11QDM4l7g7x8OaD3APXUzgnjAIrFLYPUna8BU7JJe3clOsEzBYk+mti3B",
    	"+c0AjlbVHVxfiAwyv7O4L22TZ1MwP3ORT1OwJPeyNfME9olm5tDtBstczPLoXbnAv6P/fM5nHcsQ0V+L92xClv5KMTqNG/DrfUo3",
    	"x7iWuO8HwjI1joEgXmAlHR6L03HbhQHLG/n/fjz/0c0l+h8cgMIXKYFVeSe9Yl7HR6vmZjQIlj58jh7wSFj6MQr6q7wFr5BqcRfl",
    	"eBKWBtuJi05sNUT/N+Tnv8jFspCB76uFuPvhOwO30Fn6jgvqi/y8qXxtlwzcXuUEruYmESwY6qsW5PSfvQYwL4vIgTBVnA/prF5F",
    	"cHEgX590nSJzfIQDuK6L76l0eneDKWhsTVBdC8tuZVMvcmtST5g0aKd6Bgh+QxCULYqf9Jrv1fJct2YkbTdmOE913YR5rfF8nC7X",
    	"9E1VB8EoRufyPs/2Iv73ishyz0kL6j7NyzIF1iphGYDXYApAMW/fKOe4fpTj6li+bxD3oU8jANzVhr3CveQPqrqm4/1H5xCd1Lfp",
    	"0BeivBNP0xQshvRZgB85Z/IpNtZm1PirggB5RJ7sBIdp1sPP6T+aoX6iP4ySuTTH8ZMwJkECVq/knm2Ma/N2AMpE5Ca+Zjidl0z1",
    	"UXGu0dtxXbvDw3CDYUHZlQX2PAoOQDOx2bxfnSN8xQSsAGQCPcAXYPzYQQTJM7mIlfH/xYD+6CRrC0uPfsaik54Fdi4shVMUhxXc",
    	"LeA1V9ZD/k8ji0cHXs9i3i93P5/hQvkjF4FodNM1/OgD4/HVBhWQVhetj9eTfpOXdKQHNl9iRuAQbvybA7iDXUkHeZ0i/8cR8NrI",
    	"16lqJUHyDgTcH3OjOYmbXXfOuWSehfkH8P3FFg76TQ1PptOdC6S4/gHdOf9O4Dl8zmvaHsCpqlrJa053TxzwV27Sa5Hq8xQ33ZkA",
    	"TgGwmx/xd8C/oea6U30KM6xBabaaYa97AZYh2MULdrlGUOWwQt+JsEzA5jBVKs0iM3ong3WXqGrCy8D99LkcR29w/Oe7v6Yy0IAy",
    	"qXDNIeBctxl2+U1nrji2F/fsT+pB/0kn6+kyOb2Jt7Iprrk+AcMYRHzfq09IqWoPjqcnVbU9rLZyUJZn7cD/tjDK880ciy4o3BGm",
    	"WFXpZWYTwQFoIRQAL42VjKSj+tJ7nckIw3cAboAVAu3CyMThqL/cZvS51TDC1hNWFLy8kZ6nS3Nuxcn1KAqP/mfbCFIE/hvDeNZ7",
    	"wegWr8KUIbpwgWjPBSeZxjFpD2Bx0P5vldH6JBf4eEO2X0+TEXiJGYGjGcE6DsDLrBH4H0fAi26nVHVfAv4bCRy+5pyKeSoYqQIy",
    	"c5sSLD9M56GYueloRHdzc9s/zzXGzeEaOgI9eS3fcV7fCOBjVd3Xu/6Ed08c8O+tqn8kCPs9Aw1nANhTRP4Tjfg3IPD3MxEhs1Di",
    	"zBrn6GKvA3UyDfVlIazu7RcwWm2t59jGCLre8+g+1VkCTWVYVQ8wEMBvovUAHg1oNh3ZbQrYu/OlAbmOxpMj6oLN2YkbyJ97wOg0",
    	"c/OgBfvKfT79J54hsLEujzc1y7HjsEi8k1V/W0SquVa77M7RdCyXweg+U2H0nb3TOGNR8H8Tf2/Dcx3CoOQyvs/Rumc2dRXC4ABk",
    	"XvR/agbBzWUyrAB3HW9CxxghmOhtmN0Jip+kR7sFjM/+f/Rcl3r0IdQj1dYOVnPwHhfGvhz0sUbo2NgWVn8wBVaEV1WC5j/OqUny",
    	"eg7hvduTIOavXPyVky5aQCVejcQaPLcwxluPgw5VbaOqf1DVbXyA3tCOAH6eEXgRpl9+H4xbehyLhW/0HQGC3MGUFX0BxlO9lKDh",
    	"lxzft8EUbQbA6Gy1OVLeKW6Kx8L4ty9xPiTrkWkcT8f7IJ7Higxrl3gb73KCpqsAXME5+lte26W81hdU9SlVHSwidd496UPgP4Kv",
    	"XQDL/B0vIvc0YsQ/monYhmOrTZqIcbD6q21phqivKwh+m2D8EG8Mitec85ecbyNgWbTKDPUvSU8+8hZS9nb0mkNFaUBv8nj51tJo",
    	"BhpQpmLgCXR8Oq3GWr5S06UrYRTGWAHqPwORXf3H2UBisWz0H+cYDuf4eMETV0jCeP/TGWhxmc12fNY9iNdWeGvaogj4X8QxVE28",
    	"14fnXcljtYdlH2YgZACaD+D3QL967eKrVHUdWBFS3NPPr+UEB1Z1g1NvwbqMg2xjGH1oDCNYO3m9AGIlKEp+gAPvyEagAcU48Xan",
    	"t34fJ0N9ohfiNSZbg/eoP50bp6Z0IUFF3Eutjefr/RSjAy3lBFDBWgmG4NztDCvKfUxVz1HVbhFHINYIGYGEiCyhJO593Gw+gtFW",
    	"nCOwM4uGPyewfgDABiJyhYjMFZGvReS3MA5/bxjX9BwYNW5hhrXbRf+345rzQIZIWjGdWZ+iA3JYBiDkqEmLeL4XAfgHVmlj/0pE",
    	"RojITBG5gg7AA7z2z1X1H6o6RFX/4EmczgVwDB3/50TkW2YKGoXq4wH/bqp6Dp/niQA6+91Cg5U8uJRt73mAjuVG3h7ahg73JILu",
    	"qXR+d8xyPFdw6uoBLlbVXnzeEqEBvckgX75qQIBl3MYjPzWgebyWNVuQAzARFk1vUyD9Z2YO9Z8OBNzjs8iA+zVQQ2GZmJHM6NSy",
    	"UeBAGG3Mzzg5SfMRdBxiHvjfHEapvCkiO1rN/03hupzwuP+BAtTcAD838ApV7aWqm6vq9oxaVcG4acsiTb36c8D6RUKuJ8A4mLxU",
    	"DFYgOJIL2F4wbmxlPWk7rhPdeBg9Zg+eT0NSgWrp3R7MCf5BlhRnvuMvyfs6lOB/Nqz493BO0MdhjZb8yeq6Kc7lNdd4x+rMc5oa",
    	"FIBaTQQxxe/T6Zw+TMD8jqqep6pdPWpQrCEdAeqLC6w+pwuAySKyP+fn+3TU74MVs34IYEcROVZEJrnItteV8jWmqm+C0fzuJNhJ",
    	"elzomJd97MDXf0jnom09M3PqOdOP07kY4kXf3Gcv5np2MqOqe3GDPU5E7hSRpd61xUVkkogcS5D2IYDzePxzGDQ5AtZY7DlG4z50",
    	"97aBgX/My0R0VdXzALzD83qYSkPT/TEXrGT8/xVZGm45R/R7WMb7GL6+I8fKKP7dSUx/wuNulaV4PVoPcCmbzInXATwdDShfNaAl",
    	"BJ9b5KABVcMocgNawH7lrvFLrhmFqv+MyvC8HF1qAO/XjBzNv1byefUG8Dqj/qKq5Vx/n0oDzh1u+5Tv35HPvh/fcycsG9nGUz+r",
    	"gjEvvuH5pJpb4XasldJ6fMAfV9XuqrqBqg6jJ9qHm9oXIvKuiIwWkSmMLKzDB9vDq+SPDsY6GF3lTljqsjuASwiYb+RCdRZM1WZp",
    	"PXhiboN+ngPyiAYcdM5D3pv34ElOxng9lYTKCFoOhFEWboKlc4fy3l6eppDIcTldFqDKK6ru6nVODQ5AK+MTi8hkEfk9rP7mv5xn",
    	"76rqBaq6Trai3FKdB5tWLWc06QBSC5YyyucCCP8WkWEi8q4HPpORrpRxEVkmIv/hnPgUwJkwRbFhPOZKrkMrYCnqzljVkE9K1Pir",
    	"HYDXOd+O9CJgy+h87w0rijsFRq04XUT+LCLTeG3iXVvSu953RWQYLOJfzs/rAGAS79+hAMaLyA+efF9DAv+Uqq6jqhdQZvQsjqFd",
    	"ROT3IjI5iAo0mAOwNIsajsu4tKGjWMmI7B4E/l95e4SjbbwDy0Ctk4Eaq968ydQfwJ3HWyiMBuSrAXXPoQYU9/axDs1JQz6L1RSo",
    	"aLgejAKVSf3HsR0GMrBanQW7OoWovRx90FMG+yUDI1MyNA9z4+wNAJt7ymOP0Ulr5zVCXEmnZS4dknI0U/mtFg/409B6OqnqAFXd",
    	"EqZM0Z8vG0O92E9FZKKILPU2CfGkx1Iw/vmkLBJhLqV5JaMB+xGgT6RjMBLWOOcAr2guVoTHXcljPg7jyw9ugOZgjvLUg5PofX5V",
    	"FcEvdpNsKSf+WTzurbBMxhD+TbkwZ5qsDlTN4fOr5f3owu+hC3DrdAIchWOCiFxAR+AFWEH5CFW9RlUHeICvpNQgrhMugv8Zx+3b",
    	"nO+DYNksV78DVS1355KOVuQyAiIyVUT+AKslWgbgahjHfh1YdnJdGD/6RYLwNiWoy/H3iTqY7vpGXGfmcgO8EtaISwD8EcD/ichH",
    	"HvBPRQGzd+9dhPAVrq0TOJc/U9VXAPQXkaeK6R9QANXHncsA0rJGcKy8QOB/gYhMcOMkgP8GdQRSEVqo+9tK7qExWIT/a1id2Bf8",
    	"uWOaTsLLGXDbhvtUOpWdlFcP4PoD7Oz1B3DHfMOjAdWWWA2ojACyBhZNrm1BTh0KoP/MRmb1nzru652IdbLRf1wjuM0AfMJso7IX",
    	"SXsYpatTBtzisgBjie3O4Zo30nPO4EX/BzLTW9ZcA40JtLBCwCjYd8WBsKKM7tx8ld7hNADzRaQ63bH8Y3AQzYRF7df0Os1mGowu",
    	"tfUOgH/DUv5nw9LZS7lRT2SUqz8sxTyTA6sQDVk3aF+mk3EILJWWaoDo/y85EZ8s8vh+oe9wWJr/A567W4wv4IL+BkyBpEsOKbXJ",
    	"ALakk+C4lPNcD4CwYbdOOpBHo5kA4Heq+ndYQe7JAI5Q1ccA3CYi4yOvT9VHgpSRpjpVXQMWrb+Am9oTMG78+gQvkyOqYtkyCk4t",
    	"RUTkEwCfqOqBvJZ/M6DQl0DiCW+NQwlT++252T3L818PlnGoAXAPgPtEZL67l3nex6TXYyXBAMDRsMLnIwDsRpnGG5mO9+9x0cA/",
    	"Mk4GwAqUD+eacR2vZV7k9UEBqPFAY62XXW4Po370gWV3AaOflsMoaeO8rIFGuvJO5f934h6TbZ9+lWP6ElWdzGyPc2Jnc+/fGpZt",
    	"75TH/PJpQIM5L1NZMuEzOYdH10O6t7mZT//5KAMNzEXb14OxMuZmwVwuozCMWO91rpvdYRmB23LQIl39QFeC+0l0JOq4Xrch2F/q",
    	"sTdmeMeUkAFoGrSeMlXtoaqbstnDEFiKbQ6Az0XkPRH5RkRmUB4qYxFwZHGawck/iItLrqh9kq+/AdYkYiA3m8UEud8D+BessOQM",
    	"GO1lmZdmKoQGNBerOnHuzOPESrQwr+AEPIwL5dcF6PtGC307wZoLDYPJmD7tSbPtS8dgIYz6I3kssos5Eft6jZKWiUgNgrVqR8Cj",
    	"+sRFZJ6IXAfjnV8Po628WYqMgPcZSb7/ZG78fyBo/hOAe+hsdPCc10KbkaU8QPosjAv9AJ3+IdykFnPDlBJKDse84jcX/RrGaNoJ",
    	"InK9iMz3JFFTRe5DbXmP/gbgWhjl6Y8AvlDVkyP3OFaiiP+bHAvXk/d7nYjM8yL+qcD3b5TC0WkefbMHwf1BdDLX4/72BoyO8TGA",
    	"//B1+2eQ6HQ1cqM4H4ZmUclz9QD/ZlDuMvbl8MfmqwxYFdorJ5cakPuMybAMQybVLm1hheeZmn9lUjYbQLxUm6MhYRXB/o8AXiaO",
    	"O5IO4JIszoPvABxOPHIDrCZpP2KTBLFGghjwywwCKIrQCKzxaD1c3Luq6kBV3QYm2bQ2J/xoAv6RTKMvy+Y85DiFMm8STssj9ePA",
    	"+WyYHF6Km/b2BLntOQnu5QD9BSNg5QUW8ya52L0KS6MfVs/GXOkKcH7Ba3+swHHjF/oOYVS0jo7PN3SEarj4nc/PuIMRgfZ5XEOM",
    	"17wmX98TVquBBi72DNZ8HIGkV4A6T0SupSNwHay49k0q0QwopFg4qhGvqjvAOMn/5jj+NYw7/DcAWzErsKQ+G3mkPmCRiNzAebQM",
    	"Rne6DdYHYAnnVbzIz3Nc6hX82pYb4glcm5YAuEFExvvqPPUAgQJgJQv19uf6MIz3UHhP31PVHQrp9ZCmuHeAqv6DwH8fjoEdReRa",
    	"D/i7moUA/Bsv8t8VFmE/jHOmDQHWM/waCavrKuc6X8t9YmsvcJaJ5/8enYWBSF9kqp6S1bXci87g83f7+0v8+zpZ+gwgjRqQowFt",
    	"maG+wQHcqfzfmhlAblmGTHihWE/znI/aCPgwXfOvVJpeJD04HiZlKLb1MwUDYCpoH4vIdFXdm0GRUTnwRIxr2s6wwt9H+LePYaIN",
    	"cRhle2NYf4HFDITGvXvlsM4anhJUk65DjDVjec52LNgaQkA9kJN9EozH/4mIjBORxblqAgqIUkyB8cPGeUWmubj2jr/2AsFzOxgt",
    	"IMH/JQjW34XxEHsQJK/nNZaQPOlcy2AR9Y25iNa3FsClJwfCCq5e81Jh+TYmckWKR3Bxd9SeJUydgV71/3Fx/ZJAo3Me9QW+lNoS",
    	"GL0iwckZLFg0gh51BPLJCEg6RyAiFdlPVe+H0f22hvHzNxKRO/nZNbA6gD08FZ1xpdgcVHU4jGJwBYxmWAYrpL+EG9Fir0MvCihg",
    	"TDJIsTYsCn8Nwcm1/JyVMHUzXzKx2OjvDAZU1uM9Gu9UvHgPN+I93ZrKTverar9oM7Y0wF8KjPg3qMRosLSW4r48kmP3Gxjv+g3u",
    	"5U6jva0XcEsSYE3naw/xAn6xNGO5hjVrQ2BU4JoMQLwNg0c3APiFqu7F+V3OesCxsMzE8jzmkxbQFCzOvXoGAWwqjZM0nteYKHLN",
    	"cLr2lTki4E7GvIIYRxoQ/LeHUWyyNf+qhdU3LYTRthM56hS35/k/oqrd+cyfyNBkLl3twH4wirNzNttyvDwHEwTYCFZXkoIpPHXh",
    	"/VzOa6jhOIoXUAwdHIA85DkrKc85iPKcW/ChzoAVe3woIt+KyGxvo89G6ynGJnIgXuBFxBd7kz1XJuCvsGzAUFih2QLPg6zitdxM",
    	"z/IkWCprZY60V1St421OqBM4OGtLkJ49ngvUkxk0erMV+vYhvakvrND3LR7DZVMW0es+mov9X7yJrgWkWsfD9MW7A5joF2MGC5bD",
    	"EUiXEbhBVYf61Bs/K8BjdFLVS2HiAcc451tELhSRBQSmjr//Ecf01pxLK+pZ75RS1SqYNv1bIvKliHwOawL2T5gE4j38fznXqVxz",
    	"wv1vMTe+39KZ2JVz/xgReUBEfoRlLYep6pY+NQnFq4YsIfgZCOANp6bEZ7RARC5kYONp3usxqnqpqnbymrHFIhF/VdWhqnpDnhH/",
    	"APxXw3xkbYsTx9jb66Ra4YHSKKXCNcMc6ahoHLPRKLurB5jJ4NKOWfrWOE762zCpyN9ROayGc+41ZqViBYDwfNWAQIenZ5o9Vnj+",
    	"3Qr8bD+7NpnnslYOpSFHhyrzFAobiv4zkBglk/qPYzb0p/OVjQZVy2PtCaMKvU/c8kQBOOdYYqdRHsXZqUJ1YNBmLJ3EL/h5rlnp",
    	"rrDMa1cve5oKDkDhm7NP6+kWkefszc3zS0rIfSEi00VkZTbnoRQ0Am4SE2BFcD9yc7yWm0rcizrHsnTVHAdT7gCMB7+eR/Vxij4x",
    	"WMrzfi42v4Hx5pd5ygjZFpuVsExDb0bTis0CuOj/ZjyPZxmVq8ixADnFkJWcFL/lwnYj75tf5OwiOefx2h+EFUd3LkBdKMbFYxZM",
    	"Du5HAHV89nXRzE+wYHlkBK5m5OhZVX2AnYVTkbqCozje/gzgOwAHisjBIvJdGlApFBp4m2M1lqdGdpbTFyUQbg/gDu86akTkITrU",
    	"T3MTvJOb1AoveilpanSWcu7uz0DESXRuThORK0VkBq8tTtD1OYD/c3zpeswz13SnEsCnLLqMpaFvfSciB1My+Dve+69U9Sifr89n",
    	"tI2qPsB1awifaYj4N1GaHp/veILl4xhoy0dtpwqWXZ8J4KgMUVe3t46BZYu38+pkMu3V9zLg9ydVreQYeY+gr18WPn82NaAts9B4",
    	"Ep6cZI80akP1pQBJE6MApaP/aBr6T29e+4Q8tP83gBXnPkfsMYGBwTZZrtvVJv6Ca9BzaRgOfh3kRjDhkh9grI1XOS6m0knYloGM",
    	"iVjVKFaCA5BfZKsjU7VbwVI5rjnG9wDeFZHPKO+3pB48/vpEKsCeABcBOJ3A9v8YcdubA3ZphkhbHYHtfRwwa8DkLqsjTcTARe0b",
    	"GA+2DkYJGsKBmspRBNOOG/NIWMOuHkV2CHb0msNh6bBX82gs5JyGKoKHXWHypI9hVYvwlLfgLSJQ2QqWzr06R4oy3dhdxs8cAisa",
    	"+x5AB1XdXlV7RmhjwRFAi5H4LYksZAZH4CYYn/5sbvYvqup9qrolgxHv0FltB+BUANuKyHNRPf8IwImxl8gcbu6L6hH9V1VdC0Z9",
    	"eEBEZro29951zBaRfzIyOo5g+RoYf3WRBzBc4dsymBrHVTDKT50n6/mJr+cPwM2pm3l/9o7opxd6PUkGUGoBjHLXmOYZufv7HDfa",
    	"U/kMHiQ1aBif0X0MJPTjM9xFRG5qKOBfqrHYyp2AJMftWwT/hyA75QMRrv193FP385rkpcvCf0igNihLf4A4x/9P9QA8R0fd276A",
    	"Gj1HAxrF+dU2Q8OoBK97HiPeyTSZjKY+xvJ1MuoYuNg8B/2njvdiFixDGM9ybCUGW+T1XHk1i+Snj1c25XryMNegeAYHchtYTYCj",
    	"Lzta2jI6G+/AJI37e8cONQC5pDtVtUpV9+SDqKQ39bGIfMSozzzX6KcePP5S6kcLHYGLPUfgdBjFZxtvQ406Aq6g9kouPgfBMggL",
    	"I4PORSGWwPjyb8D484d7LahjOXh898PSUYdl6YaYa9HakRPjQQKXbB44+J6N6NgkYFxK15HU11X2awvO5N+u5yTKx8lwn5WCcSsv",
    	"gXGge9G5egrGKR6kqnuwVkR8RyBs2M0/eu818msIR6BGRB6G0dOO4dp0P4xWsy2MSrKJiNzGDGQ8m2KM9/funI+pIjcHN45P4cb4",
    	"rK9ZHrmOmIiMEZFzYAX2PWCZuN/D6ASup8kasCzc9XQQbgdwkog853VETXlBEOfQTGTE7ARV7eLxuQsKqtCWwyidVZnWdF+pSURW",
    	"ishtPN/r+Ezu4TPalM9sZxF5mBSOhgD+sZBFaBAn4AGu5cPS7I2ZAlXLuFduB4u0L03zPjdPRsDoZL0yRPLT1QPsw/+9zrEWK5Ci",
    	"+mkONSDn9Dquf0Uzk5ZUD2gn8pACH5hD/cc5CWvT6cpUC+m4/z2JvWbwuC/kofjjPuMomAjL5AzR/xqOxWmwyH6FRw9ymRKXZTiS",
    	"r/2XiHxYgCRy63MAvEWzGtZ19z0R+VpEZuYpz7m6VEU0jSNwAV9yKYzHns4RSHKTexumapGAFdSl64Do1AEqYLz52+hZnglLiy3N",
    	"MCmc8zCan7MPjH+/soDFJElH7FCC8jfyaGeepENzHIzvfAcX73beRIlO2nMJRN6G0RS6ZElz+sA/SWD2d0Y2u8GUVk4RkfcJ3iaJ",
    	"yKu8D30BDFfVjVW1wqOZBUcAza/XBzt3H6mqHRrCEWCEPeaNu3Vh3NmOHNNbici5pMQUqoDjokk7F5oedpsJGxjuAOBup2qWptmW",
    	"X7sgIvI6N6dbYNmNW735dhmsSP81AMeJyM0isjCHrKerbbiX9+goR3cq5HnyPUMy0B6yAUVR1QSlnM9lFnEhn9FafGYxTw1MGwD4",
    	"u73gICo8hSwjSlYUfAfnSN88ou1uz5sMyzgfDqs9iwa+/Ej7p7BIfkUGTrwrUn2bAaXzVLUvf+9GYFpqNaAEnY4Kz0FvLuA/Acus",
    	"gPe3vuo/tXz2qTzUf1bAqMrd+ZrnYBnF8hwOwEpinLl0CqMSrO7Ym/J/n2RpSrqE69hxAG4Skc9cUAihBiDngl7rNXppNFpPiR2B",
    	"j2F8/T/yvl6SwRFQLizX09vfCEYjShfpUK9AeCopQT/AePW7cgGqy/Acy2CFe3F6uHV5bs5OkWAfGJ/uUS7AiSza/j1hGZBNCORf",
    	"4uRLN2kTsNTufrAuyEt4n9L1PhDvnjjgvxOMKnQBLN13EYBfi8iLjPTF/HFEZ3IEVnUu3k1Vt1LVjsERaLaSgevANPafV9X/K5Uj",
    	"kEYr/jBYQf5N3Ki+c819PJ34ugLXJ1ccv46qbujqiwo4x0quFyMBvJUrwuSvU3SM7yHYf5tAI8a15TwRuUhEJkXoPrmKNxfANNkP",
    	"VtWB+RYEe85cN4KBRV739HwzNnXumbEobwmf0WQ+s69V9bBSdX1OA/yHUf3pbzC6EVqYVvvqLApeDqP1/JJ7STLHvXWA/QMYzecE",
    	"grV0RcGVDGxN5X6SzAJs/XqAK3le38Ky48WoAW2eJZjmFOwWE/zWNZPx5BwwNwfGZ2lmlsyD/uNsACzqnu01zvnYlc/1Xgb92mZ5",
    	"rg6w7wBTDnw4A76phmWJNobRe5Ahc1NN5+NcAG+LyGOOCopQBFxYdK+pAv48N1gVkREiEnUErvQcgSXceGfBotcKqz4f6rU7zxQ1",
    	"TML49I9zwLtFLhrpcCnM72FFcHsRzOeKpLh0VxdGUUYSKKTzjJ22/1CYHOAsOigT+Pp09AZ3/B6cLDFYJuTdSKtt8aQIF/N6HPD/",
    	"HcHCeSJytoh84AN/B4ai4F5EFtNJe4Oe/zBV3UFVu4c6gebV5ZfdcHfi2DkUxtE/tVhHwIsmu6LTLVXVNR3qAeBCWNp/OseeUvoy",
    	"VWDmohOdl5HsKDo8nYRlli7DKRjPtR+AWwpZJz1J04SIzBKRv8DS5WUALhKRtyPNrzS/09IYr2U8AxOFgr29YfVOL/Jer1UIkOY9",
    	"cRnGRXxG2/KZ9QDwmKq+QbUi1z8gUeDYiGcA/rfAqJH7sk5CQu+AkhUFu5qZN7BKhU7ylJZ8Gla3dnSGomDnBHzCPWhIjv4AP9UD",
    	"qOopjDAXqwa0RhY1IPG6zq5bD8nP1ZUFSOWQRvfVfzrRAUikYQe4hl49ua5kus8OfK/F5zESlq3JJfm5EsaiOAAmuBKlNzsates2",
    	"PTKLMqGjPp3JsXZ1c8IQsSbm+Td7cOIB0RHcEP/IlzhHYCgXm3IuJM8R/P4uxwKX4sRqy4lzI4H2OV5bav+ZOifgJS6eh+TZVGs5",
    	"TD1oTU6mKA8x5p3/8ZxEz8PqBGpy9AhwakmnchH4Fsax7ORFeBzwX8RjDWeEzQH/8wn8P3E852wbbxpHoFpERsM4f7MAbK6qu6vq",
    	"2v44DE3Emvx8m0+u8D4wzvphxTgCnp5/HfX8b4fRA3ZlFHmQiFwtIrUc84l6rFWVBCgrROQbWJp7OxdAyEP2swvn3PMiMqFQfinP",
    	"+6c6B7+40KPJpIoQRqgBcBeAwaq6U64sgAuWqKqjVr3rdRruUEwkneeSAFDOjPLVLPR0Mqafqurt7B9Ql6l/QJomb369iQP+N8Pk",
    	"nA8nFWy8X2MUrKTKQB/QUT3Ek81GHg077yGA3DdDUbDbj94hIM9Ek/XrAa5jsG4NjxpYjBrQkAz0HjeGJ3IedKunjPfq7u6cjf4z",
    	"G0btqchADx7A79PyUP/Zis7+616331zndwwsu/sxnY3ouldNrDYXJv2ZifqzFJZRHQLgz+w71WwCAQHkNKAj4GUEnCMgkYxAipGq",
    	"BTA+4nE5lA/U0z9eAOPxOtm0gzi5qj2PuYIT6CkY7zdTx0Tfm14bxhV+l55v24gTsITg/SxYpuBGWNq1bQ7tWwf+t+fkS8EKd+cQ",
    	"WPlqIK7+4Fo6C37E/2OvwFHzjVZGo/z8fayIvAajDayjqnur6oZs/JIKBcNNXwmIxaD30xG4g47Af1X1ElVdywNvMf85+oo9qtpB",
    	"Vc9nJPoUOodDReQMEZmiqmUEi27eFUv1qONXG57LKwC2VdWqHFQgBy5/yXn0n6hSThFgOZWhSLnYaO3HMJrdyapa4dUIIEv9wJ7s",
    	"4eKK8ZJFAh73OQsAtKPTVyYiU0TkDK57L/HZfqOq5zsnMV3H50iTt5iq7heJ+B8pIueJyFhvHAXw33BFwY8SDO+E/IuCV9Ap3cFT",
    	"0Iulie4vg9WsbetluiVLf4AXOA/bEMiuLEANaAmMBrRFFjWgMjoJi7gX17UgWlk69Z9Yhr4F69FByEazSnlBwrmwbFFlHt1+9+f7",
    	"nuFz0DROxYaw2syPMkifu+e5lcf7/7o58P6DA9A0MgJ/gFFalFSgOhi3d+08VHtcgXCCG9udMJ7aaYx6LPOcgDawLMMMeqrxLOm0",
    	"FZwc7QE85AF/p17kNMJPhDVVuZkbYrs0jVqQocjpfL7+MXbW6+ZRoyph0qXXM9L5BYDfiMg5pH34jlWqvtkmLyvwo4i8zWhABwB7",
    	"qOoQVW0f6gSaHPCPe2MgGXEE7qMjcD2sKOwZVf0zHYGUlxHwef4H09G9BtZD4mAR2ZuOpnttLTeBfnQWi3UA2nDeLub5j2Nkca88",
    	"Cn8HMgp6L3n3TTHifBfXn8N4brEshb9b8Z6+6wUW4NEHi3EAvuMzqhCRWu/5fSwi+8C0vqfyWY9U1YMj9QFxD3jGVPUXBHx/hHWB",
    	"P4IR/+89x0H9+pEwQ9FQRcG3exrry/LYHythVJrHGNDqnYZ246hAU2BUk52z7GOO534399LesDqAsjwbPjnHJNoUTDLQgKbACplb",
    	"Ckbz1X865VD/6cTgYj7a/+vCMn2f8BlW5igW3phO4aN8fzxC/aklJtkcpiiYrsYyloH33yyafwUHoOlkBDoQvHfm4O0FK2rNR7FH",
    	"vQ1zAoxKM5tOxLZcJOu4yS6C8SIHc9GKNgdzvLiBsJTpm7B0ZTtPa78THZghLPp7nscoz2PQu8LfX/Hc5sJoPS5qV0lwcx2srmEU",
    	"FX2uEJFxLuJfn0hlnvSg+YxkvsWFYAf2E1gj1Ak0jai/x+N2gEvSOAJPisihMLnLTegIXM6unkm+frCqvgArlO8NKyrfTESe9iOQ",
    	"EbnOZJ665JnW2X6c6197wYGXAAxQ1bVzUIF+yzXiOR94NjHO9iRurEerai+Ct1iaWog2jOa+wgZpgNEBFSaKUKyDleAzcvcm5YF5",
    	"ERHXFOw8OipPquoLqjrYGxfldApfAHAx14L9ReSPPvCP1BqlIk3LYmGNKHlRcA2M1nMYgXhtHpTZKkZw32fQqiyD2l4bWES6Bpmj",
    	"+n49wE0E6Bt5akCSpxrQeGRXA3KfM5VAtFMLygLkUv9xgcaBxByzstRBuHrCobxHb2fpdyReV+FjYJmC8Wnoys752x5WSDw7Q4My",
    	"l0GN8v5TzS0TGByA1ZsR+DVB70YwLlk1AfheBO3xPCvw23AgPsiNa39YWqqcx21PusE3/Hv7CAfRRR2O5vEe8pQXljJadyY96H8x",
    	"0tYuTx1z53kPhKkkAcaV+5KA6HjeAxfx94F/rBQR/yIcgeUi8hXv2UzWCeymqv2iGYQwshsXDKjqcKc24zsDLpLj89tF5DUROYTO",
    	"9oYA7lbVM1T1Gm74+8JoQ2uLyD8IWLdU1Yso+ecDUfGKw+qrYvQTYBWRhTyXPaLA3ov+70Tn/S4CoVLUTMW8a5LS+GcqMEWNZQCO",
    	"T3eO/NsuAOawa3ICpVUj+Z/r8bM/IrJMRK5l1PAejoHPVfUaVd0PpjzzO1hmYj8RuUZE5kQUhGKuaFxVe6jqiZQYHu7TEt36FdaJ",
    	"kjmY02HF4icQpOerTvMsjFp6RBbpznI+897MMmSqB6iE0Wpv4R44NE8akEZoQIMzKNU4GtBMj5Jbi+bvAPjqP6MyKPs4lsAAGO++",
    	"Jst9rWMAdThWdeXNVH/oApxHelShdmmkR1fCqNnLGJBIdzxHIzo8wvtvljTA4ACsPkcgLiIrGAG8B1YXMIqT/w+wSvZ8J74rEG4H",
    	"4+PfCGsCdhaB9wp+PQVLme3kNUpxhb8bwrID/+UC58bH0TBazmtMf67Io1lXusn3e1jx1Kss1jwPwD9glI1PSfWJAv9UY/Lp0tQJ",
    	"JEVkPPsJjIHVCQxX1Y0IAEJjMTQa7UcIhF8iYHtJVU/y6D113lhxUdgyPseXYLzdH2CR/n0Z+d8KRpvrr6p/9Ir85nqdet1z7QtL",
    	"S49G/Tiw4Bz36Q0juDluEqGbKfn0JwF4n7Sk+jaWEU+iroZrTE196SuO8sO+BP+mwtGGkV4EStnPQXyO0eh9rJ5Fj6P5jPqmc7gi",
    	"maJJIvIrGO3jNcoS/51r1GEicpWIzPbqP8QVSXOs1alqHz6bCxgVPk9Vf62qm6tqGy8zoMERKFlR8GeM3h6B3PUAvqLc3dz79sxQ",
    	"D+AoKu9yXeiSYf91QPZDBtz2KFCtJx6hAdVkoJjUwLIMAwpUG2qq8s3VaZp/aZogZDdY5mZSHvSfDYhbPoBlFNIV6jqp8mFYJfmZ",
    	"idIzACZ+8l6GZ5qN959EM+VlBVtNVAaqeuzFQrhnuAl9x4F4ahb1glwFwnNg/PwvYKlPt0i9D+AresI9vM02BusVsJQbcx0nwhn8",
    	"fjNMLaGSx0kVsNgthGUk9oLRfcYRaO0BoyWdICJ/ixTUpVZ3IU00yi8i09mm/iNGHvZktLgq1Ak02vP4NSx9fjvH5R0AvlXVF9kP",
    	"YCOn6MMxVMvncgDH/XHcDGbAuME7wQrpD4HR6K4RkbNE5N8isiiS4Sr3Np5iI/99OHcm+gVvjOq/CmB3VS13c5LXfCiMGnhXKRwp",
    	"j/O+AzfYuQB6cwOTeqpfuWzMG3SYT0tzvH0AfCkis/wOxrD6i3kEaSgS8LhIbHkeHZ9dz4cRIrIna5oqYNmJ5zlmXI+apKcctBHH",
    	"2ou8xj/RWRzJoMtRXF+vVdXfkULYpQBp1WC5i4KfIUjcNc+i4DJYBuAuALvDGjulcwLKuTaMhvHEY1m07DvQ0a0gsFxRgBpQlAaU",
    	"KVswgY5I+zz6IDR1ByBK/6nI4ACsy2c1L0e9Yh1BfTnXm2yOR08GMZ+AycOWp+H9t+fzeJ/viefL+2+u4D84AKsP/LvI3naM7M2j",
    	"8sw8WA1AkpGlIXkUPGVaZOLk6T8A492fBktp3UIgsh8XreWcmDvD0t8TGCH9DYHKTVwU8yn0TdeiuyuvyTU56Umwc6yI3MYoW5MB",
    	"/nkUDC8UkY9gdRKuTiD0E2h4Z7k7ncaPYUW+xxG438mo7T/YoOtDVb1QVddnIfcLMApAXxh97Rus4pqPA3CxiFwgIg+LyOQsErA1",
    	"keh9MbYZN595UX1+yoIuBLCLU+khj/4YAI+6Bl3FzA8v6p1U1Xaq+meYAkZHXtcjqvorj1IVr89coarPrbCCu729KPhGfFbvpFEx",
    	"SnGd61cPB6As8qxy9W9Jqqp7zxwGP86C1Y08y/qAIRxLF6rqhwyq/IPXcSfB/v/BarDmEQxew9fM5Dp7lar+SVW7hrUBpSoKvouA",
    	"bcM8AmWOJjueQaej+fxqMvTP+YZO3bAs/P4ygslvGEhYXoQa0OZZ1IASdM5dMK4504AcXSeb+o/DLQNh9J9UFrXCGgLxPRgwfT/L",
    	"fQTX0NERVcNo4HR7jo/pGVR/Uhn0/lPNvTI7WOOD/3JGmkaLyFzXpZO0kmcYnWwLU8zRIrmwYJTkG1jEfQWBeCUs5X2ApzJwJKxp",
    	"2CcAzvaq5B/DKv3yQge6r/nfj5vh1QBOE5Gbyav1O2ummnoEOlInsJJ1DK6fwGD2E+jra4KHzb7e5sDowdy0n+Vm4rp53kpn4EAY",
    	"jS4J4HJYpuYVOrP3EIyeQ5C9QEQuE5HnOA7F7xcQGYvu+fXjRvZjEQBVvWL6cZwL6Y7xCoAtVLUrx88JfM8jxcp+RiQtdyDI/SNM",
    	"M3sFLOX+DYCbVfUJVV3XL2atB1XjKzr6J6iqqxfaHcC7pAlFVYwSfDafFFEErF4Woa7ArrwOUC4jxecGGLXgbo6dVziWLufYupJj",
    	"7TiOvfF06tpzvewF4FARmSAi94nI7wFcyucerHRFwdV0wA7Kky7rioLfIRD8lddzJjqWKggqO9MZXJkBsJbD6HtDCtgjNQ0NKJ2T",
    	"EadTMR1Af35+qhlSgRydab0I/SddsLCnlyEpy8Hn3wTGlHiPjneULuTu3z6cm0/SuUsn+TmEfx+V4Tn6ev9b4ud6/xocgGCF2vYA",
    	"JojI5EgTK7cZXczowo4E5wvzLAjOFPlwmsivwlQU6vj3XTkp14Wls0/k5LwOlhJv5y08hY6rJbCCmmP4t9+IyC0u9e931mxuG1CG",
    	"fgI/1QkA2MvrJxDqBOpf2AkCrvHcQCo9VYfO3NhnA3iEmas9CNw6UrrxV9SEVzq/VX6Bpt/sKct59ORnzi6GusAfrwKwtcs0+Eoy",
    	"DAJMY/RrZ1VdH1bgdoeILC1ms/GyJ1WqehlMDnhdWMT6KG5+7WDUqqM5X99V1RNdMWuRY9Y9s3t4/ENUdSv+/TN/zfO+T4Jxa6+O",
    	"3LNCbDafUc8iQGU5ay7irPs5iRt+R46lPTi2HuHnVHHsteFnVjK6OR7A8a7rMq91log8xAwvAhWoZEXBc2AR/ePzrB1xRcFPEBz+",
    	"MkM02lFWRhBo9kijMJPymnK2hWV+8lXvc03B5udQA4pxPPXm+ZRliE6jmav/OErPAFjWY3EOvCMAduNx305D1XK8/w1h2ZkHOT6i",
    	"kp8rYUXW67D2I57BEfN5/zc2R73/4ACgyUT/twcw3xW7+psBB1SMAOGvfD5neRrGxW7GCW5QIxg1qWZkwaXKpzIa8SmMX73US5UV",
    	"s9i49/yO0doHROQ5ryizRfBh09CDplHd6ZNIP4EOvuMQrDDOuqoO4gbyWqTTo0vLumhcJ0Z7pnIMznWymZR3FG4KP/rgO8/TcaoV",
    	"FfV0HpdkANVORedVAo4/wmgCbztKjhtneXwlvG6728GUwX7H+T9cRG73NjcF0E5EnoJl/t4GcJOqPsJsgPJ48Xw/n+eaEJGZAB5n",
    	"0GFPAM9mAvacP0vqOUcc9XFFEe+dBKAnHaYEsx/PcQwpx1R7jrHyyNgDx+QSjtGtAGxKKlQsmmEKVtKi4K9g9I6jkJ9ynlOJuhuW",
    	"KRrO5xZPUw+wgAB/ey8iLZGs1TwYDWWHPPr3RCPKPg0okxrQj/ycpXRGuzQjWVDxiqY38+g/8TSvqeLzGOs1A8tE/1mTwdEviVl8",
    	"RR/nTFTRwXsrTX8A8Zz2bbhfL0tTc9Aief+IDOBgDQ9knJzfNgBqROSLSOQ/mpKOw3jOh3GAXsABWJFmoSgEkLeDKfzcxYVvUw7y",
    	"SQQJvvZ/qh5jaj6Ak2E1DjWM0qA56uQWWTA8H8DHqtqWUY3tVXUhF/NpLWXxaEQ7gd9fyhIBU29udIbJ7H0vIiv5XFxH4B4wvneh",
    	"NJO+sEzcwnpw1P1GWOkkTuN0EBbT6R/D6Ga+KiOuad9iWLfhYTAOepLUqbcAbEU1JfWKC49U1TncOF/z5IhHqOrTAD7j5ti2gPVH",
    	"VBVeBrGLiEzNcf3FptTde9zz6VvEMWbC6pVAhR/h2PmeY6lzhoLNaGT3JVhG5QSu2W59CHO+4YqCX1TVXzNL85oHkjM9p3I6C/fA",
    	"KKrT6URUec/JSX5+T4d8e1ixaUUakP4252lFEWpAu8Ei0N+nkZ10Cn2zuVc3ZQqQXx8YiwDozflMRmZYy2oJ/mOwusPyHM28BsOo",
    	"dg9yrevsPTcX2T+aa8GrfK6pNHUJu3BPnpxGQcjX+z+jJfH+gwPQ+JH/lKpuDKCtiLyVbaPjRugWt3NhXN2DuIGPYBQgWQ86haNP",
    	"PAXjVCe4EK7MMFFQYEZpBTfg0ziJLgfQhU2YJtVjk2+OjsByAF+p6jdc4DZjVGlJS74PJS7+7QSjYrwL4/xX5Wj1vpIRonVgvE9E",
    	"IjvVRUbx+wGY59SBin12md7nNhZVbQ/jrb7FeZlvp9E4N9KVBELnw2gJ/4VlEycRwMc9RZEzeM/egEmkOoWv50jFuRjAKQQflxIk",
    	"tS+gH0KMG+04ABeq6lYi8mmmCFp976mILFLVeV4NAArMHtRG7mcdjAt+PtfK6Vm43o5uOYFj9QhVvVxEFoa53uBOQAwW0b+AAa6x",
    	"OdYJp5Y3FlYM/0uC7HkcB6lIp+APAOxN4OkXkrrjfE5HYiBWRZs1D6GOcfzMIbA6nExO/WRY/UxZE3UAnCPk1HV8RaR81H+SsDqH",
    	"GbBIfJssQZ5yGHV5OeeZf08cXWcHrn3XpcG4zqkazHN5I4PjFqOTeCgzeqeKyOISyDAjUIBaV+RfVXUgPdZ38tkMvMjGBzDKTjms",
    	"N0CHEqT/Ut6kWM5BvqRAbf98NP97AvhARK6ENdXYq54Sg825TiDJosDnRWRJ4AHnFyEjKN6TgP6ZPManeNGkcm7W0ShxlafxX4hV",
    	"11MBKOdazDFxJCNa/xaRGSLyg4j8mMfXFBhd5TewPiCdYBHow0RkJLtc/8haiB9FZKpXODmV9LUpIjKVr/1ORI6DFUv2BXA/gH34",
    	"/3zP6QfK574Kozv8lo2/Ug1IhynL0uwpmy0CUE51Nt9Gciz1y1OJJcWxuialgqXI+q1gBWy1dCjvYrCsCzJ3hUVEz38ErPjzBK+T",
    	"tKShDL0DK2TtE+H6u4z3aIL0YmhAg7Psvwk6NUub6Dhya2533ptarzC+xmv+lUn9p45rVR86ZLEsn7OC83AYTA1utHffxKPr7M85",
    	"OCfiILjX9KaD8E6GRohxOiKbwtQY72pJvP/gADRu5H9NLhxv5VFomI4KdBkjBRtzMC4uwUKgkSYp8RKA/zg30T1h9IFlAM7gBvgJ",
    	"jz/MFTy2MtWKUARchKPKe3cso0cjs0SGogBsCDfpz71jufG9NizdXqi1LZJbnleggPO9L0za9FERmemKSLNx/b1j7MBo1l8YsdxH",
    	"RG5hbUHMe0/MU/hx47Hc56l7r4uJyEOMuL0P4D6nFOQ1aMtVG+DWqtthWZl9XdOwBho3rlFhoWvhOAZYekb+/rmnFJLK41htOFZn",
    	"UepYWxJloAl3CHdFwY8RzKfyXCva8T0r6HxH9fxddHsJQed2HlVIPOrXf2F03ao8M/S+GtAaGdSA/O7BMwrswdMUHIMa/G/zr0wB",
    	"mzpY47PyLM2/amDZhK7MkPrSq26eHQvLpnySJguU4rPcFkZrXJwmq+LOuwOA8/i6e7mOtbh5HByAho38dwewBYARTlqviLT2fFhB",
    	"oMLS8ZtzQYg1AHevvlGATjDaQDmA20TkcwBxFsP9F8BQ1xSntYHhUARcMCBWKuHsCVNhmZcHdcct8JvB+PNTM+jNx4tQ8NnQOQ71",
    	"7ZrrX6frMuvJfi4E8KhftxD9cg43uertqPDzPEHE6QAOFpFvPAnQlPfen75HIqg//c97jyu0nCIiR8N4zlsDeI9KQUnen7g/xiNf",
    	"Sa6HY3mOv1LVdn6xbSnWAu+ZfM9nVaiSUDyyFrqi7KkcS5vlSceq4Fh9hRmA9Z0TFmZ2oygDjSH4OzbPYJmrm7kXVq+1C/63r4Cj",
    	"zk6CUbx29MaBUwP6lnvgoDyzAJqGBpQuu+9+/6GZ9QFwxbhR+k+6+dOf11ed5b65QuHhsHqddzw6npP83BOW/Xk2TbDIAfthsMzA",
    	"hCznUwNTSquEKbe12PrFsCg1XOS/HYChbPS1tBgeqNskReQxGJ+5A4znGGuC42gpjH4wEKaKcBk35aRTyOFGOjyMkmB50mEO4e8P",
    	"cVGu9iJvMS97FeNX0pO1/YoAMJZFpnK1ODcOrLpmVJznu8Ai7f8WkRXePcjkTNZFdP3fBLCniNzqAGcpis29rrkxEXmQG+ibAO5Q",
    	"1cdUtb/rkptrXYQV7YFOCryOzS5LEVvNPOZoYbi7h19xTLliw1ia8ee4zNUcqw/xGIc0cMYj2P8qA7keF/vCaq4SOZ57OYzG8x++",
    	"Z/00IN7VeHzO57yl95qYR+fZCfnJgfo0oFEMFGZSA4rx/Gqa0TiqJRgfwuxh9H6K11F5DRhtKJ4l+r8SxqTYFJbhdLUWQvC/Hqz2",
    	"6SFPaUgj798YVkP5YQbev8u2/ILP8XIRmdsS9P6DA9C4Up9tYJ11PxeRBfUsAnPR8otgHN/dYOpA85tIEbdb/IbAKEpJABdRuzxa",
    	"GPs6gO6quklrowIFKyh7VqeqG8Iadzku5nbkd5bxb65d/EL+XM2/rw1LEb8T4fCCdLyOdFCLaeYVKwVI8RptDVLVM1T1Rli6eTyA",
    	"tzIpTXi0mrVU9UpGuvrDinkPFZFv/ah/KYGVB65+FJFjYJrYQ3m+5/Oc0tLcPHnj2TCa0t6qejuvfTNVrShhM8BYkU3afiBIGBAd",
    	"NxxLXTm2lnGsLebYm8efl3FsdudY3ZR/O0dVN+SYDutd4xUF38tg1OZ5ZAL8KP7zsExXpww1HwlY8WlfjpUVXrPMEbAMQIcChDri",
    	"MClL1xQsE8jXZoYrV/JeVMFoNOUZIvIDvYZnmdTO3GuHwihbb3uOuOtpdDTnaVRNyb23G+fku2nkXH0csylMxevfIvJZS+T9BxWg",
    	"BnYCYCnCb0RkWn0VILjxJkRkPDf962DtqN/F/xa5rK7IWQLAhZycD4vIMzznuojEX7WqvglgV1UdC6A2KGQEyzKuJnBhPoebqnKR",
    	"XgBLK08jaJ7PnydyE62DRW2jG2eZtzkVIt/bFVbE/0QR8qH+ulAOK/jbDsBGBB0TYXQRoeJEGedJus9wtJ/fwaLoTwP4I4G/lCrq",
    	"nwe4gog8rKrvwzrjXgNgbRE5g3UJdVkAzNqM0k1gxuMsAGWqOgaWWRhFqWQtgnIA8n93ZTfleQWodtR6VI/oOX/Fa1oHwNewbEBv",
    	"WIRzAH/ugVVN6YSgc3wz7d7aEtYOwAQ0zoRRRhYhM+XDOQHt6aD2gRW//8vTpFePk7+C++/OXHuciMZoAtNNYZz3djmyjSmv820u",
    	"NaDmaFvDeP3T00Tc3b0cwLWgJkMhtHjZhN15vI88paWVdNiWA3gxDe/fPb/tOHfnpZFbdZ/RkYGYT2H1TrGWLtkdHIDSAn9wUZjG",
    	"Lr+lkoxKkjZwKyz6P4wb5zmcGMnVOH7mcrHcgQvtxekimJ4TMFpVNwOwm4i85PjeYQQFi3SG/Y41I8JoXHdGi7rDUrn9CcR24qJf",
    	"CYvIduQ4/N7bZCVC/SmUw1/JTWNRPRqaJVX1NzA5wbdg0fvvvGN24ef0gvFlJc28cPP8NgKFu0Sk1nO2tbGeD6/pBwDHquq7sDQ/",
    	"0q1FHi2yitf3NJ/PN7yv/ekYXQbgBRG5qR5r5yIes7KIqGU84rykvLqCmTB1s1M5HlfSGZ0Kk5D8nNczB6ZmMgfAwjSNHoM1XlHw",
    	"AlV9BFZbc6MXNdYcRdyPcn89AqZ+VeXXhhDMzuDz3hFW3+a6z47imvQ+34c8MgBLsEoN6IkGpig2dB2BA9NduU4/z98rIzS7Oq55",
    	"HRkEyRb9XwmjSG3E4MEUvncRswKbwvomxTPIku/Aufp1FhnfWoL/SgB/bS11isEBKG2jr+0ALKBklJRqwfd6A1Sr6nmwVOPBjBy+",
    	"Vs/eAKhHms9x787k3/5Cx+en6H8Ge5HFgF+KyPSQBQiWiU7HcbGAX2PTvK4NN5s+ANbihvA1G2q5eRnzmnktZ7agkLR6LedXRT0j",
    	"klNh0b7bYBmNCs5d4Qa1jBGxyek2ak8Y4BsXKXSUqdVFtSB1544cWv7OmenHn2fxul2TsLEwXm5XLzsj9egGnIxo+ucEi/zcSQA2",
    	"4LrqA8klqnopgE1g0cepsAZC81ivUVTzt2CNUhT8vaq+A6Os3e5lErMp81TD+gqcB8tSvRGh9bh6gNEw/vpQAO/BItgjYPK7HYpQ",
    	"A/KbglWW2KH361Qa2gGoJvivpGOTjv5Ty7m2KAeTwZ3zMF7D294z6kEc9Bwd9KoI9WcF8ckabHRankW98GA6bmczcxhvDQ07Ayex",
    	"dOB/CxaLfOFUgBpgw02IyEcAbuJGdy5WdfNsbG/VTfSzGNV7G8DtrvA3R2RmPhe8fQIvNliuhlmeLKWTnfxJPUZEVpCX/pGIPC4i",
    	"54nIPRkirhtzviwvMFq2NoMlY+pZRDwbRhPpSrAgHkWkhunpvnkWEidKGWSoZzYgkWMeu/s4AJalWeaBfwfae8C088cUyXl2xxrD",
    	"Z7V2AY6Eq+/o6boBp8lI3cOx9TjH2o8issIbmwlvfP5M2SiA/9VeFPwO59aBHH/xPJplzgVwH0y0YiNvzEaLh98nwNyQY+1bHmPT",
    	"ItWAtkT9e/2kczBm8nx6Z8gu+mB7DV7D3CyFubk+cxtYpH5aGnCf4r1bl85/put1/P2eMHWmb+iAt+F7juL7P0gD/l2B8Rb8f22a",
    	"7I/P+z8Fxvv/tLWA/+AAlA78bwCgk4i818CbsuPg/oXRqkEw/tvCRm4S4rzmXQAcwIXldz7nP8eiLIyYlAHY2tGDVgNdK1jzkVD9",
    	"STEnoh6TzjmIZ4jAj2YUsK7AqGx3biZl6UBlAeNpGVbVIiTTrMU/eEWomqMot66pAEv3PPJ46UYEBak0z6eunllp8e5tBz6zQkHL",
    	"UwCeTyMdC39s+SDfG5t13vhMBdDfpIqC4+xn0Ye89FxFwU5y8huYytbRWNVcLBaZs7WwqP9mdGLno35qQJtnUAOqL85b4vHcJU9m",
    	"SF2R6j9dOdc/84B3NPq/BoH85CzRf0fh2RxGE3ybuKOajllnmDpiZZr6ghSMnjUORteqSAP+3f0439P7j7Wmvh3BAai/3Oc6sNT2",
    	"uw0NLJ2cnIgsAHAJ//xbLj5LG/F51nGTvZgTq2DPmYDhRQDbqWrnxnQCwubc4p2DZIYo7ocickcBAM29ZjKsUK2sSHqH+/80zpeq",
    	"iJyp24zGAOjR0pQnHAiDRfw+99RVYl400tEE5qH+nYAn8JnllUnwxtBtIvJpOhUlf2wFkN/szAWd7oQVkq5JcB7Lo1Pwq7BaneO9",
    	"yLJEsgDzCPq359x+k8G59kWoAa2RQw2oMShAWiQNL0ZwvlEO+k+SgH6BJ9OqWTJzO/G473nKQbvCajWWRd7v6HxbcZ0ZlYH3r/z/",
    	"/3FN/mukJ0pwAILlbPTVk4P9LRGpbQxwSRWQODW5n6UXfG4GaSs0UN3IYpjk58b0sP9ciOfsFQRPgXGi92xkHfa2YRS3znlbSBMv",
    	"z3H4FsC2IvKa32DKWwfyrQ2o4VeVtxkuY1RrE5gGuaPCNHSmKuaBAmmEbNuaMKrgcIKjpbCopFNX6cyNekYxFCD3TPiMtuUzK6jw",
    	"lpH9MtdhOWQKWxSdUERkCYAHYBF9yYM66zoFP8S5cmiaqL6jDH0Ho9nsRdCZhKn6LM8DZ6Uy0ICaWxGwU9zZFqvoP1EHIIlVhf/f",
    	"ee/JRDFemw7A5zBlpc4w6s87fH+7CPVnJQMNa8GUmhJZ9P4PhGUJWrzef3AASh/570wv810n29eIg8d9zkUE43tycZrXwIXdLpU4",
    	"GMaZU5gM4fxiJg832FcB9FLVjRoyC+Adtyus0QdC/UHr4wQXw+30JGzF+1uC68D6AG6gwk2urt6LuEF1ZeTr/9s77zBXy6IP35Pd",
    	"0yu9N6WJcKgqVT4UCyhgpXcQUbGggAiIdKRbUKogTZrSFZDeQUB6772X09sm8/0x83AeYnY32SS7m925ryvXtmzy5nnblN/MzMS0",
    	"sgditTQv+9dXm3g9yduFTvcoWEejpht35ux70exPsALaH2Edf9ZnTueemX5jHtKA6/PMWq8j2ZqsBJyQ5inENWLA1QM8j0l2dnHj",
    	"vLvjJP39NA94ref3wLYKOv673Llf2u9rG7vDX4sM6EHmyIBKFbajPxuoKSOyiH+O8s+e5D8Lu53yfBfTtVMkf3UsK3KTiHwIbOXr",
    	"f60b/8Uy52Kk22V3ZwPBytc5zZbZFTh9MPT7DwegsYO+RmPpvrtEZFJvd3nILmZPYPUABb+5Luo30mZHDvfCJED/EJGL3Bgq9jAq",
    	"M93bIn5BVYf0Qvuz1Doy2vIF1Jix0qwFZocX/h/mx+/UrozO7G/TsIjh17C08+ZYkdpuInKCiDyXdT9qSs2SXz9SlPFVYB4/f6UZ",
    	"Dnj6PP7ZTnDj6yYsWnoE1m5xKQ9mTKonk1q+r2q8pgpWJ3IjcICqzp+utXEWDKh6gNvcEf2OO+JtVRi172GTrL/uBv60Ctp2wXTq",
    	"q2OZ7UWxWpSOGrsBzef3qZnZ687y5w3tp06AlgUJH62g7U9ND5bGGiJM6WLtU6Hw591gv05VP+dO2PkVshmpteh6WPbhlQq1AWkd",
    	"x2IdnpLuv20w6f7DAajvJjrED7IHROTdPmzxlm5Mf8JSY0sBP6sQnaCB0p/3sTkEX8Q6BPyqs6mltdx0ReQhvxis34yom29jm7/u",
    	"qsBSqjp/VtAXqf6gqrqRrKf/l4D9gd+LyAVVGK3pGPsQ+L7f2M4BdhSRc0TknVRc2ozARYpwqeowbyV8MXOmnZ6jqlu5tl2bZfAm",
    	"CZaITBSRv4nITlhHsyWxacYqItP6qsbHnZTZInIp1jZwb1VdMB+AFgwYJ+DvWGHvelgGqq0KKdCD2DT7HTB9/+yyyPwQP78fwqR8",
    	"Rb/fTKuxG9D7WPeajqxL1ou+HZ/ohSAfPWwMgq9BJflPMtDHYLKeJ7v4DCn6vyw2wOsWrFXo9lih/ltlRb3p+atmtRSdDX2bhen+",
    	"U79/BQZtPU9c1GqXkGwAPCMirzaj3WetNzm/Yf7MLzbfceN8YoOdgKStW8pv1ACHi8izPp20Ed7zP4FV/Ybb0CEc2Y29hPUeHgYs",
    	"nRX0RTFfUI0RXXADYnMsin2Id/5qq6EQ+F5gPxHZXUSuEZEZyQlNxaXNqFfy7V7dDf/fYClysCjl9cBvVfUcVV04GbyNdoyTBCs5",
    	"JP67W0VkH2AfrKapz7X3vj/vx9pA7qmqy0UmgIFaFLyuO6DdGeklTN5ztRvjO2QtfKWsHuB5LAMwC9PDd/RABrQqje8G1Cwbcpbb",
    	"BmPdObm3k888G2tzXHQnoave/zOxjk3jMLnPt7GWn/dU0P3PxGRFy2C1AW0V3jutbdL9H5r1+x+09/9wAKooFMyi/OsCb4nIs33d",
    	"g7tsNsDtmEZxBLB3NgynkcfJVEyfvDimdTypq57/PUjZv4NlMjZqQgZgHlX9vKr+3C/2k4BtVPU7qrpsDUWcweAeSlZS1T2w1re/",
    	"EJGHqu18lTnsV4jIndm1RprhhJZF/Yer6p4ePVsJqx3a0W+cI4FDgU383LhZVTfP2qy2NUkSVCxbg/+KyBX9oUtXNuTsESxDsbOq",
    	"rp51Mwpo/Wyey0//Cmzphns1hvpwLHM3EvhmhTqCVND7JCZzWwMrXO2oIZL+H+Z0A5rZInZaMronAw9TufuPYvKf16iszyfT8o/D",
    	"ahufdcdiUazrz7CyrEKSCq2FFQpPrjC7INkvnwK+57r/QdXvPxyAKgx/5gyrWb3s5qSquhYw02/6hX7kNaZoxn6Y7m1VrDXoRBpT",
    	"EJx6/n8Vm5Y3C/i5iMxs1M06KxS8xS+sq9cjBUoRRFVdQFV/CJwEHO3ef8kjEZ/AahlOAo5X1S+o6siQAwWd1P20q+oBwHLAT0Tk",
    	"tZ7cQPyaUsgi4s3S+qeo/2rARVjR7X3AN0TkT34epxvl3CLyMJY9PBP4vaqepaoLNSsbUJYV0Hxd+tkk2Vf82rG5qq472A2GAVbX",
    	"UxCRV7EI8w5ulEoVOv0Ozx6shkmIpmDR7DZ/FPw+diVzCllnlD2n0kOwIN7zWG3C6n6/asuGWBWyn2t9aFkHsM4eUuXzCtn2pPVJ",
    	"rT2Hlv29hDU/WNiN+iGdvFZ71kp0Wayz0ieBy/yaNaxsO2fjgVksQzCiguPR4fvjp+6cDLp+/3Qz8CHkPaYRV4+QjXIvvF1EZqnq",
    	"SsAQEbmrP0T+OykI/kBVf4kVKu2CpSqf9xOinu1NQ1F+7iffCSJyt2ceOpoQebsG2ExVnwYm9bCgLz3/HSyNfwPWWWFlrIgIv2Bc",
    	"5ReEZ7Eir9khBwoqOJJjsWLfKe78zs66xvRoem4TtzfJlIZh3XZ+6ufwAcBJqY1w1n4T7wJU8OP/SFW9DjgOuEVVfy0iF+b1D82c",
    	"KtwPO8cUXCpwJPBDVV0GK0KcGdeKAdMZ6B5VXQyrbzvfawOKXUiBRvi95RysK81r2AyPPOrd7g1CLgE2EJErzLzoNmNe8Az17cCa",
    	"fj//AMs8tLuTMjEbdlWtfHeqG+JFLEpeaVtSh5wZ/tqpVe+QLgqP27MuXuLPneLb2Z45LdPcoH8fm5bc5u9T6fNPxLT/7f6ca90e",
    	"G5X9T3IUPoPVFdzaSb//9Pn3xIqr9+lpo4BwAAZ2SnC23+SW9xMZN/6XxttQ9deDJitsOl9VtwM2wjICOzXg+HjXX2sCpn081I2F",
    	"YpM6rTynqi8AXxKRv9cTeXSjYgrwlD8uVNU/e3ThDyJyQxz9QRXH5bwu/Ts876bTH6eS+7Tw1TGd//qYvv9gj/DnRcxSyRhSVbwt",
    	"3oauy/+dqm4M/EpEXs+zF4PISCyIyIeqepSv61wi8kYYEQOrKFhVf4QNmLoZK5AvVujyo27MdmCS1fUx2e3t5faUqnZgxcBL+2tX",
    	"cy9LnWoWwiLmu7hDMBTr2LUOJtWrthtQXnz7nhvB23Ty/3mbznGYLLC7gWlJg/8Jd4I+wCRVHVnWIW3DJ91A36aL4V9J1jMBa4s8",
    	"C8u6Lp2tXxGTBD3jr3GN75PR2T7STL2wsdtE+/p5W4gOgM0fCtEqUb42P5jWxQpEF/R1ecMPsA7gUhGZ3p8v+H5jThq7u/0E3hP4",
    	"e4WLWdLE7eA/n1VWWJOP4V7OtXdjge+IyKXNigRmRskorEfv1SLyVL0nrK9Nm0duf4xJgbbH0osFIAqBg5okQVUec9JsyUiFqP8P",
    	"mdMU4HjgFD/uPzL8M8ndw5gudhkReSGdZ/n55s7E8W4U7C8iFzU7G9AX69io/R60tgrAnd4rsOz5qMxInZ3p8ZdwQ3xttxem8XFt",
    	"evnU2+lunGoNdtlsN75HZob0JN+m9i4GaHU2nKuUTc0d0cW2JGN9tn8mqWF7U1vPMZ3832yqb2U61dduiG+vVOgoNA7runQ71kr5",
    	"KXcYhvr/TMXqKI7HWpb/KXT/RAagwgkyDXjdT7b5/URPmrULgNn9/QaQpTOfUdXjMcnC3sAdWT2A9mBt9nMH4vJmGv9luswpqnor",
    	"sKGqPu8SBamjvV/eVeghTLv5RmoBFqdAUEMhsFYZif+EGwe3NyviVBb1X405w7XKo/41yZWy86UgIvd7y9O9sNqAr+WRNG/dqU38",
    	"bJ9y4+mevozcZW1gwxFgwGYDOlT1L+5En4zJX4p+H5wPk5BuiGWQO7Be91cCj3VjUPekVbak4BQfl+iU6pgD0FaldKgn2yzZ6xe7",
    	"CThrlfWp0sX2ljJHbD1srsqLWPbmPixbkpqiPAOcGrr/yABUc+PZE5gXa0t5n4jMarEoRiq6uQPrQHAG1vVj3qwTQXcZgHYsXbgV",
    	"cCyW1lsDS8k1vQYii1LuAjwvInXLr7LXXBDYREROi1Rg0ITzr93Ps28CC4rIn312SMNafHah9S9h2v2Pov7lPa6ryQB0Yojjw8OO",
    	"xSZ9HtCs2oCydUxygbP8azHO2aBZGQB3ApbH2n1fCKwI/B+mNR+F1Yvd4UbmG25DDY0V7BPbdZY7G3NhNX7rYDWcgtUM4Ne3nURk",
    	"ou9jaVbQgsgAtPyNu4hNgtwAeMprAFrGSPQbe6pd2AcbR76FOzP3VpD5dKXpWwSbLtwGHC0iL/VB+uyfwLaq+riIvFVnFiD937vA",
    	"P1pgrHrQ2rVEn8aKCRGR2X2g9S804lwtywbc59mAzmoDtFFdwcrWsZT/LggaeN/PDcIUIEtDqM7A5Czv+r30XizKPAMrOB0d95E+",
    	"ZWS2v27CCoEXxTI16wOLYbKpnVT1Dg/olspl04PZGYgMwP9eFLYAnhaRB1o1Qpzpfc/E+n3fB2yeae+6ygCkwt9jge2w3rrrurfd",
    	"axPzskjllzEpxTn9oUd4EHShVV8MGzKzot+IksP5sBsPT/e0e0ytWv8qzquqMgBdZAPy2oCGZQM8a7GE38BX8EBECeu68pCv4zPR",
    	"sSuot+V3mTE4j5+7G/o58S7Wy/92rLh1it8bh1G/FCdovB2b5EKz/DEc0/+vh6kX5sOGj90MXO/tfTtzBIkMwOCMBKwPPCoij7W4",
    	"PCTd4PfBhmmsAewM/AmLSpa60AhOwvqBf8cjIj/xAuhen5jnn+Em4PvAqiLy30bsl9DxBk1iOiYLGId1/2jDtKivM0dP3Eit/w3A",
    	"QY2O+vegNiBlA/LagJ52Cko1WW9g0dcF/Hev+u8m92YgIhhQRv/Hpm2r6iifm7ORf21zo/8ULPD1PnOGf41hjvY8ikj7Xx2nZgXG",
    	"w30fPeP7828elFkXm2W0tao+hbVKv0dE3k3/P+i6nMWF4aOI2HrAJB/01fIGYpYF2BkbWvI+8I2sOGYKlTMAReBivyCeLCI/6KvK",
    	"+awryXJ+kf6Lb3dkAoL+fv7tDcwrIr9s0PWpvK//8V1p/ZuRAeimNuA4rHVhPjeg7uuoqh7kn+2QOKqCOiU+6XcTsHaf62H68Zex",
    	"SP+92DBNxSL9QzKjP6BlB90WmTPbYD5swNo6fu2b6fv9WuABnw6dZyMHdLChfbBHBdzAXN139EMDqDA0dQU6Q1W3BL6EFQN/vxPH",
    	"rw0r9v2FG/+vAPv5BVP7sLOReCvQCcCG3omoEOnXoJ/XEj0GLJxa0AIdtd5I0nHuUf+DMYlCU7T+DagNSHMDjlfVjYA/AD2SUVZY",
    	"x6H1rGMw6M7BpO0uZZHdJf38WQ9YBguI3Qncg7X8nOpG/8huus8ELWQDZYHuUf79ZGxuwA3A4lhHwM8DRwBvqurtwC0i8ki6rmbH",
    	"1IBzBtrD+NcJwGgRuaW/TfltQEFwivT9ArgN+ArWLuuqLLpBNqlvBWzwSAn4pU8XbusPPbixIqydVXVpEXk2OvgE/fSc6/CvjwBv",
    	"+jWmpxkr8f/fCZsKuh9waq71r/Mc0Hocaf9MRT8XZwOH+xThq4ApIrJHSqnXsY7/BUbWuY7B4CrET4bb3MDnsODXSlgR+WNYfduj",
    	"WHvsNkwyMi7T9ccxNnCdgXZMzqVY5uc5rNnI0pis8ovAt1X1GUx+fIuIvD5QZV8yyI3/pbBq/38PVFmJqrZ7a7ODgQOBF4BvA2+5",
    	"sa9Yga1iEpsNsQFcG/eXoRnZ/voM1o7t1BjeFQwieeK8wDwi8lS9k4izeRiCdTxbAZvQ+UI9LX7LipSXAT4QkXej3ibo5XNlQTfi",
    	"FsakHvP4sX0HFu1/x/9lWBYAjUDS4C0eLmC1jjPdyB+HKSDWAz6NBUYfwYaM3SAibw6ka1r7IL1QlFR1cWzy742ZJnYgUnQt21HA",
    	"pli/3B9gAzJSdG4iNhl3Ayw1+tP+tB6Z3OA+rJhnfRG5IbIAwSCIZuJFau9mbevqOebbRKTDpUXvYdOwZ/g1sL2nxlBZNuCZCu13",
    	"g4Am672LwGf93jYZa9l5JNYTXt24G5NF+uPeEcXDRXcERmbOwI1YgfDyWBfF9YHN/Ji6osKAtsgAtFiUYBFM+3W9d7gZ0FGqrCD4",
    	"K1h6vohVwy+HFQRf4triNODn8P42MjvbdwsBWwNnRYQxGEzFjPUY/vlreEZhX0we0YYVwR0mIu80ojd29NcO+vA8GYJF/tcH1sZk",
    	"P3dhmu9X3egb0cPpvMHALhae4bbRfFiR8AZY18RHsCLh2wda++HB6gCsA7woIq8NFgMykwKdBuzKnMEZ72PV8LtjEfZ13QvudwUv",
    	"mRRoI2BuETkvsgBBUF0AwL/fCJMCTnaHf35MHjEPcIyIXNGM6b5B0AfH/XJYG+yvYpKfe7AC0GewXvEjMBVE9PQfvIZ/ajss2ByX",
    	"L7rhP9zto3+KyH1EG9BgAPRBVmyo1r1Yy76rgbexacHtwFdF5Kb+evPPZElDgd2AWwdY56YgaErmwAcd7Yelsi/E2nbejEnqFsMi",
    	"XvthzQIOEpH3IpIfDIRBX6o6P/B/WNZ7IawQ+GpssNwkdwSGhiPAYNP9T3PHcHl3FD+HzXL5J3CNiLxQKYgSDsDAuDEOOn1qJgXa",
    	"AfgrcJkb/l9nTs//dtcI9/cC7hWw7g6n+UkbeuMg6Dzq/2u/6R0sIjf47x/1m9+yIvK8t0o8BGuTeISIXBnZgGAAOQIjsW5aW/hx",
    	"/xom7bgba4oxzB+EPGjAGv6z3F4Yi0nFvow1Qngdk0LfICLvD5ahYJEBGISGgX97PaaPnI7VQ6wGvNcKB3zmBGyBFTBeHlmAIKio",
    	"9f8VVvx/MXCUiEzMWnM+hMn/lsUkkclQ2g74GdYn/WCvtYlsQNDSswHK+rpPcEfgs1gk+GbgFmwmQLs7AoVoC8pAkfnMwjr9LIDJ",
    	"nFOnqMf92niniMwcbNOAwwEYpJFBVf0ccIKfHOeKyEn9PfpfoZZjPLAzcKlPMo2C4CCi/v8b9T9IRG7036cBWwXgfiz6tbx3TCmk",
    	"9rreJe0wLBtwuIhcVUs2oBGFy0HQ7GJ6VV0Ca4v9f5gU6D9YcOxxP3dSu9BwBFrLrk1F3jP8d0u40b+e79P/ABelgYqDtXlBOACD",
    	"NzUqwJ6Y/nd/j4K0zMGfZQHWxFqbnhoRyiCi/h9p/VPU/2gR+TCfnp3OEZcALYVJgF7LGgXkjkSeDYjagGBA1cRl58JcwCaYJGQx",
    	"4FngSuC/wBSsRmBoOAItIfOZ7YZ/0vd/HevtPwlrfnKpiLwcXcvCAQgGhiOzI/CsT3MOKVAwWM+HzrT+KeuXvg4DjsYKf5fF2tvt",
    	"IiJvZM/56KboUdJDKasN6CY7Nw9WVHd1OApBq2QFVHUoJhHZ1I3Gt71g+E7/vg3LFEDUCdDP2ngmmc9433dfxyb8Pg9cDtwkIh8O",
    	"NplPOABBl0VSrer9ZsbGwtggs/NE5JWQAgWDqZkB1tlrbyyC+T9Rfz9HkmE/FCt2+yJwItYR5UgsOvaFPBNQQVaUsgG3YYMF3ywv",
    	"vi+b13EssJc7FnFOBi1TJ+C/W9kdgfXduLyROXUCYMOjYp5A3xv+0z3osTBW5L0RMC/wgF/r7hGRWTGjJByAYODOdlgU+FBEpsSq",
    	"BIPFgc/mYhyADfG7qYLhnqQ9i2Kdv5YCznGj5mT/+Qz/eQMRebXMCShkE7k/AZyFZQKurpRxy87Jo4ArReT2yMwFLewILA5s7I/R",
    	"Pk/gBmxA1Cx3BGKeQN/07weL8q/v/fvbsP79l4jI42XNT0ph+IcDEARBMNAMl6EiMquCtjkZ/4u50TIKm6S9FlYMfK3fTBcA/uQG",
    	"zlYicquqDhGR2RUaCHzs9510GithwwWLInJqtBINBkAb0fHAhsA3gUWBJ7CC4f8wZ57AkMy2CmOzcXZqWsuiG/5DgZWxTOZnfP2v",
    	"Aa4QkddD3x8OQDAIMwGxEsFgzwhUmP79eeAibPrvD4BXgJ9jrQ8fcaN/OhY9+x3WGvFLInJbeWewaiL5maPwRWBDEflVZACCAVQn",
    	"MASrn/kONkjvDay49Gbg3axQOOyrBu2CrLPPKGBtd8SWBV7C9P3Xpux/6PvDAQiCIBj0DrCqfhm4Aht2tA8WPZsP2Aa4wA2WIX4v",
    	"mI1F7k9wA2dzEbm8Vmc7kyYt5e/5s9RjOwgGWBvRCVgb0bWwzjMPA69ikeqwrxrnALRjU5yX8a8PYnLGWzPHLKL9NdIeSxAEQdDa",
    	"ZJKfZHQMxzoC/RST/hyQXfPnwormJpb1OB/iTsDeWCvRi1T1OKwD0Iz0PlXcYNPfUyp+EeD5yNIFA+Ac09wR8D7yD7vE7huYJGW1",
    	"kP80hQ7gXqz+6JEKMp+I+EcGIAiCgMFeGLww8ALWCWM7YJwb+5OwoUdLAmdjBYylsgK7EvABVii8OrCUiLxei4wn244jgBtE5Iao",
    	"AwgGQZ3A2KwgOOyrxkqAiiIyKQYNEhmAIAiCgPIoZckN7ddVdQfgXKxF7rnA3H4jXRjTLZc6CQpNBrbA+vhv469Vq/GejJ8XgOU8",
    	"CxEEA+58y2fSJAM16BWHK7Is4QAEQRAEmVGShn5doKqrYvKfxzB98iisR/ZDWNFvfhNtA6YCKwAHA6f4axR6ELlPr/sY8K20XbF3",
    	"ggHuCETUvxfWOQgHIAiCIKhMydtx7gusBPwBG2o0F1Yf8Aam+dcsYj8LGIN1Arof+HnW0rOnvAeMV9WRIjIt6gCCwVCLEwRRAxAE",
    	"QRDQx/UA82NdM17AioLnAd5hziRN/PtJwPFYR5OVReTlett3esvEBUXkldgjQRAEQRAEQdB8J6DNv35OjTNV9ROquqaqruGPNVV1",
    	"WVU90p/ztfx/gyAIgiAIgiBoLSeg3b/u5Ab+/qq6nDsFn1PV5bO//Sr/nwb2Tw+CIAiCIAiCoA+cgN+ralFVv62qK6rqaqq6gaq+",
    	"o6r/TM8Noz0IgiAIgiAIWnyKqaq2qeoQVb1RVV9U1bVV9VOqeq//vIA/rxArFgRBEARBEAQDpIe2qi6squ+p6pWq+idV7VDVzxK6",
    	"/yAIgiAIgiAYsEXBX1DVWa7734MG6/6DIAiCIAiCIOh/TsDvVfX0iPwHQRAEQRAEwSCRA0WXniAIgiAIgiAYXIXBUfAbBEEQBEEQ",
    	"BEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQ",
    	"BEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQ",
    	"BEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQ",
    	"BEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQ",
    	"BEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQ",
    	"BEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEEQBEHQQkhvvpmqir+n9nR7RaQUuy3or6hqod6X",
    	"EBGNlQyCIAiCIAiCIAiCIAiCgJbIAKiqiIiq6hhgGeDdHmQCBJgHeExEZsauC+if0f+VgHmBYo3nl/rzHxGRd9M5E6saBEEQBEGj",
    	"ae9FR0Pd+P8pMBko9HB7DwNeVtVCyIGCfmL4J2N9GLAlMAKYVePLlICFgBuAs+uUygVBEARBEPS5A5AMmXfc+P8z8F6NRo4As0Tk",
    	"fS8GCOM/6BekSL2ITFfVw4EZItLhNS+1OMg/AobHinabZQnHKOinl4K4LwVBEA5AZ4ZOAXgzGfJBMMAsgCnljkEVRi0ukSvECna7",
    	"vmFgBf3WP40lCIIgHICuGdrTjkChiw76uxyoB8dpyH2qX98lgYnA1FiNoB8xEhgvIi/GUgRBEA5AN60OU+QzdkPAAJMDBY2V/YhI",
    	"SVUXBy7B6iUiW1I/bcypP4njtgF1bqq6mYi8EjVqQRCEA9C/tcQReQ3EHdK4Wfd/acUHWHH1ROBudwJiv/WMApZFKQJj4jpY1zqW",
    	"gCWBdbFMQBAEQTgA/bhrSxgOwf9EmWMl+jVT3OC6W0R+E8tR9zH/FWBpETkmVqPutfwq8EVgdqxGEAThAPTPC3WbiBRVdR1gLuDl",
    	"QVzAVfBHB4M08g8sAXwgInekYyMuC/36eBVgmKq2YRKW2F+1r6ECSwF/BRZU1VeAq4Ahg/RaQJ0yqiIwujdn6wRBEIQDUJvx3+7t",
    	"GVcBjvUb4VqDcL8nDfW1mKRik0Gsq34UeENVTxCRq9MxEpeGfl9rUfQaomJ5AXbQbavKDlU9GJNSPYXNVrkBmB7dbGqr80nHoKrG",
    	"mgVBEA5AP478d6jqJ4CLsaFNt2Ep20IWGRssmuoRwDPYVOaFgBmDKHolmcPzArAqcJGqfltE/h1OQL/ebwLMrGTsRwF2VXSo6rex",
    	"gXU/AZ7Aov8HiMivYnl6XE82MzIAQRCEA9B/I/+f8Jvd0lj0+14s6rUfpi9uHyROQAGYBqwDzA8ciQ2g0kFiRBaBof65nwA+xIZw",
    	"XaSqm7sTMEREQs/bv+p2OlR1BvCp1EUsTWFW1XZgAT+ug8rHPViR6jHAv4DrsAzg74GfqepVwGOYrCXqYSozAptjU8oyKkVVXdF/",
    	"nhXzPIIgCAeg/0X+rwI+hUX+d3Cj/3jgx8ARbhQOFgegIzMKhg6yzz4Ji34OA85zB2AYsGuZExCZgH6yz9zIWgAYBaylqnuJyLGq",
    	"OgTL4s0L7INlssJ47dzp/4I7ASf6+T8WOB/4MnAGcFF2LYiMyv8yDjgOeE5Vh4rILC8A3sWvqZ8QkZfdIY3jMAiCcAD6SeT/U8Ct",
    	"wBZ+Myxg0a8jgY39OWMZ+IWF5Td3HSQ3/DY3/r8IrA0chGWAxgN7+HN2jUxAvyzanwe4DLjTjdTTPPp/jEdcp/njFKxdaEgx5pzb",
    	"7e4kbYBlO4/EtP/j/e9TsKzAX/x5v8Uygh2xjv+zlr8ARnrXsGT8nwbsC8wN/EVVvysi/40AQhAE4QD0n8h/Mv6nYKlcBZ4DzgJ2",
    	"BB4HXvGbX0RvGHAR0JnAIli07iLgEXf4FIsslzsBW4jItXEjb7p+Wivp+TPjf24/h5/EMnYKfB841Z2Ao70rEMD7IjIpVvZ/gyFu",
    	"pD4IXJAd92BzAO7CMgE/Bs4QkVdj1SquYwfQ7oPpNnKH80DgdneWRgJ/V9Xv5E5AJwXq0Y46CIJB4wAIvVAo1U3kPxn/Kco/Grga",
    	"WBmThfzK/xaRr4EXvSu6gfMcFk0enTl6hQpOwIV9kAmQQdZRpdRNp595gCvd+D/IDdd2rH3v97BMwGwROcGdiaFubMWQP6PNndf9",
    	"sGL3bfyYHwJM9nNirJ8Lp2LZsZNU9RtZvUwwhyHAW6r6fx75/zXWQWkeP97O868Xp0xAFwXqcXwGQTDgHYB0M57X33NWH0f+ixUu",
    	"6idj0cWtsFT42MgCDCjpz0Rga2AxYG8/HvNJsiU/Tkd1IQdqViZA3WidF3h2kEVUF8NqMKZl14lURLkgcCEmVzkI01+DyVTGYNm6",
    	"3YA/q+q8vo9LqUB4sHcFyq6FnwJ+6de4B93YfxNYDZMB3eK/+wCrhToJ+K6IXBCzMf5nTd8DtsWyiL/JjP90XZgPy6TgTsC2wH1l",
    	"15jUhW0uEXklVjUIAvqwM0RvXTyHAQuIyMv9IPJPmTxkKrA6lgE4DtMajxmgEbCkmf6c37D+ycDtApT27apYFPR3WLp+TBfHQsn/",
    	"50R3AiYCTXMCsk42CwFTB7qEJU1dVtWlgEswaVZb2dNm+zF5NzazY1SFqH6bn9dLYLr2ycDWIvJWWtPB3DUpc6T+BXwCa/35Dtb5",
    	"a0fgu77G17nR/5yv6e+BCcAa/vyQqsyRUZ0MfN4dpZsw3X9HhYDD+8DmwHZ+jA7tJDDxbRF5ISaRB0HQF8ZRb6b7ZzbR+G/rofGf",
    	"IjOjgP8AlwK7Y9HYmSEFankHtwPL5vzADZ1bsWhnV8dCngk4HYs8X6SqX/ZjrL0Zg4VE5I1Bol9PhvkHvh8mAtdj0dQbfD+96s7p",
    	"hczJVpYbSEm+8ihwM7CS/0/0Y/fOSViG5EvA/sAbwPbYHJQvAz8ENvL2qRdgmbHhmKZ9BHC0H5sy2FvQMqcF6GrY/JQb/LpQ7OT4",
    	"HgNc7o5shx/T6fi+Hms/PN6vM0EQBAz4IuBmRObqiPyXX7RH+81xAtYX/lBMHhS0rgMwHdP9TwPO9RuuVnEsFHq7MDgZGoMocj3F",
    	"99EtInJEhfXYG9NZfx/T/I8ti7a2YRHqnwGburPw0mDUV2d1D2ldOlxedaCv4Qy/No4H/iQix2b/vp6qfhfLkG2MZVOOAA5X1XNF",
    	"5HpVHZqtvQ6m7ErmoE9W1QuxTMrxWFH1iLIhkgVM4iqYlPQR4AciMqNsf30Rq7eYFZfpIAgY6BmAZhg3dUb+Kxl9ReCP/jqb+Gu0",
    	"xaFCK+r+JwNfAT4D/MmdgbYqjcPOMgEXqupXmpUJGGSylYKv8XBVbVPVof613SURx/i6n4rVbkzKzsU24D0siv21TN4yfDAY+6pa",
    	"8LUqpKCKiJT8MduPo6N8jRf1a9ojWBHwX1R1MVX9har+XFWXwCLTW2GZgP19TV8FjlbVMSIyK3t9TVKufBsGUdBsFz/+jvPAQrpW",
    	"FLCIv2BSoZdEZCcRmeHH9EfHuAebIlMVBEG0Aa2zR3i58b9ljcZ/bvSNwIoL/4Klzx8Hnvffh0azdQzLGcDiwM5YZ44nu0jZ15oJ",
    	"uDCGhTX2VPbzmFRw6kbuEG/xCRbF3s3PzbFu7P8Q+CYWtX7RjdviAI7uSypyLndiVXUkJn9a1I/7T/i6lNwBfgaTNO6Dtaos+rFd",
    	"ADZkznDA1zB5ygRsON6iwDGqehtWOPwK8IaITC7XrGd1BzqAswTDsPqgLbHaqeOAvfwaka4DyfjfLk0FTteIdIyratxLgiAIB6DB",
    	"xv8WPTT+yXTFozDN5iqYfGRfv7i3Res2WkH2kyJyP3EH7iq61v3XkglQrP1kTAxufqZwtn9/tPdf/7Pvg0cx2c/XgY28iHJcev5A",
    	"k/S4oa3Z30a4Yf5pYAWsCHo+5kzw/dAdoyewdrf/8d8Pc0cgHauHAzdi0f82P9Y/4feFmcCKWP3A9/z1xV9jtnfDeQ14GngYeFlE",
    	"PszPsWT8DjBnoANIE4C/htWMHe1OwEgs0/iciOzUXZvbIAiCcAD6j/GfMxwb8nI81vbtFKywKxyA/u8ATMGKHRfwm3NbnX3h80zA",
    	"j/21dg0noOkdV+bFJBbtmIRlHkyffjOm+d8aeENVx7vxNaTVJRVuNItnQpLUpg1YCuvatQrwSTfEp2AR+f+6Yf8K8J6IvK+qmwP3",
    	"i8hz3TgZ74nI89mv8+ffqKqnYtKg89zBmNudj6WB5b2IeEtvZfsyJjO6B3gi170PBGfA16sNGOEOp2IZxouZM6NiIvBT/3tymN4J",
    	"RyAIgnAAWsP4V1+bKVgryAP8xnanX+SjLzb9uuXnKsA3sPaR79Lz6D9lmYBCH80JGFTFrG4gLoD1rp+a6asnYnUdO/ok503c+Cz6",
    	"+ToZk361ZMtOESkmQ9EdoAnA+sBngbmw1pJPAWf69ejVzo43Ebkocx66Gj41xI3ztkoDEN2IP9N/nOXXxJf9Wpi2fUF3BlZzJ2Uz",
    	"YLqqPuTO2v0iMqV8+nMLOgJDfQ228K9J83+bH4fTgH9graRTJnI8cALwTOYEBUEQhAPQQON/MnO0rY0gtQb9L3AF1hr0eb8JD4t6",
    	"APpj5H82pvPfA5NwNXqWQzgBvcdUN6hOdcM/actPx+Qor3rEv5g7fyIyvVU6KWX68FL6HKq6KvB/bvSPxlp3/hO4H3i6fChXyhhk",
    	"xr36TIm2VFvRxfuniHzJHa9SF1HvYoVp7ur/84Y/bvL/WTJzXn4OFDNn4G4RmZnLnFolOi4iM1X1BA8y5V1/isBf/fozqWzA4E+z",
    	"gt8gCIJwAJoQ+R/ZhMh80S/e52N62O8Dh4UMqN8yyw3zGX5DHtmEfVXqixahg9ShU0w+MaXsb2/R+jIfzaL9c2PZjPWBRYAXsG48",
    	"d4nI250Y/Jq/RgVjtSHXQnekOrrIIHxs6JhnMV7EirKvcCnMqphUaF9goqreA1zqz9N8OFwLOAHT3DEt54NO9vXsuF8EQRAOQP/p",
    	"9kONshLFiruOxNLbf8dSuyEFot+0/JwIfBWTIByAReOa1bmp1EV3oHACGsuQrCBWy5yDprcZbrLhvwpWyLwWlsG8HrjeDeOPXf+6",
    	"M/j7QcF2sYKTUhKRiVjk/2ZVnR9Y152Br6jqY8CV2ByIUis4Al20O5VOHKRo8xkEQTgATTD+JzfZ+M9bg74AnIX1gH4c0+KOaVEp",
    	"kJTdmKSFb1QFdwI/AeyEZWt60vKzXicgdQeKFqGNbxGq3j5RW3HIVwXDf1WsSH0C1qnnd8DNIjK7zOgveX//Yot1cCpV6Gakns24",
    	"BLhEVT+DZT32B3ZQ1b+589OvHYEuHEztQmYVBEEQDkA/LPilSinQWODabErwIVjaV1q4T37RDdkZdXbJ6dPDxB2xH7jhf3mDdf/V",
    	"OgHRHSio2MqzguG/InAXsIeIPFGpOLbVjP5uDGYtXw8RuRe4V1UXBr4F7Also6rnJUeg1WoEgiAIwgHoncj/yF6W4Kg7HKe48X88",
    	"c9pLtholrJD5aaxobQfmjK9vtUxGEetZPhs4xo/p3nRmkhMwMgqDg/Lrl7fHXMXPsRWBu4EfisgznWUIGNizHbSsAPp14ERVvciv",
    	"7ckROFdErvf1KwzgwWJBEAThAPRj459MZ74xNoDnXawv+YgWNJxLvoZvufG8JHOyAK0W/Z+FTShdGtgc6xc/tA+cgDaiMDgMf5eu",
    	"+PVrEaxP/PpYxP9HIvJ0eQegwRjhzrIiKcr/NvAHVb0Ay/DurarfAE4RkUdaqVA4CIIgHIAeDgASkY5OjP9JfWT8t2PtP78K/MEN",
    	"zvuAZbBe8x9iLQm1hSLn07F++XO70Ty8xSRARXe+foXVZKyJFf+WsILtcb2sF++qMDgyAYNI7uM9/Lf2x4vA3iLyQIXWn8TEZ8sK",
    	"lDkCf1TVS7Guayeo6nXuCHyYinAjGxAEQTCAHACP/Hf0cqvPWoz/32NZgL2Ah4Df+k3+KExS0yoFiskBmO3rOdW/agsVME/Hin47",
    	"sEFFf3fDf3//+4n9yAnI5UBtA0XfHXw86u+G7Kp+fRgF/FFE/hmGf82OQEFEXgV+rapr+Ll0rqqelK9nrGUQBMEAcAB8EE1RVVfD",
    	"emAv04utPqs1/idjxZ4PYRHzE7G5AN/GxsGPrTRNs58a0e2ZMd3uj/7uAKQJzUmKtTpwoP9tku+bPwD7+e/6kxNwiapuKSJXhfEy",
    	"8LT+qjoMi1h/E/gXcLKITI5C1p61FM3W7T5V3QX4LrCnqn4eOE5E3o7agCAIAurqBtNfbqLqF/cT3Xj6N73f7aca4/8BNyqHYNNI",
    	"/+o3/RWwATFpbkArPHLDuhUeBSxb8UlgK+BvwHOY5n+476+fAP9xJ2APdxZ6u81p7gT8BPgzVqvwS49opsLGoIUlP+7IFVV1Bb8O",
    	"rAf8UkSOceO/zTv6lKqdCqyqX1LVNfPfDYChZ6jq2qr6pWo/V1q3tMYicoE70mOAs1V1Q6+fiHMpCIKgVR2AjDH+9TYsivZBZlD3",
    	"F+N/PCY7Kfn23gLcAezuRmiRGP5Ck7IWJd83uwEPA9dksxiKmESsvzgByWGZCZyLSdo6gBU9YhlGS2tLfpKB+m1MevYQsIOI/EdV",
    	"CymjWePxAlaYv3wrzjvofLlUgJWBZ2r9XFmxcJuIvCgiP8TmsRygqr9Q1SG+H9riyAyCIGg9ByDdEJ4HPgss5i3zTgAWdAOu0EsG",
    	"XDvwXmb8T6lg/OfbPdwNPLzV37RwAJo68GsrLANzJhb5p6wwuDMn4MNedALa3PCfjg2O+4kfO5+P3TggJD8lVR2pqgdj8yeOEZHf",
    	"isi0rAuQ1ip9cUP5UWCYqi6c/a5RGYv0KGRRc/HvC/lzGijrVHdoponIi9nvapUGFTPH6ny/Jq8NnKyqi6W/xxEaBEHQmhmAIW48",
    	"qRtub2KFtl9z46/D/97syP9GWeR/j06M/1yTPgWbD7AuJgOYEhHephj/nwW+BPzFnbRKnZf60gkQ39aJwALAocCXgSOBl/xv0QWo",
    	"tSP/RVVdEjgDWAr4noj8KzNOS/VJ4KWETQf+THZM1SxNyh6SSWrSI7UeLQAd/vPs/DmdvVYPnYM1gPt78nnKswHuFLV5a9CdgLeB",
    	"v6jqOkky1CgHJgiCIByA3s8ECKb1PgbT1u4A7O2G3eQmOQHlkf/JXUT+qdBT/zFszP3ObvzNDCegYUb1bN8H38OmMd8LjPa1p5MW",
    	"oeVOwP6+P5vlBBT8fScDG2KdoaYAe4nIw9n7hXHSmnr/FPlf0x3Qx4BdROSF9LcGFKOm/38AWERVh2UTcbsz+HNDv5Q9kjE/yrMW",
    	"C6nqcqq6jF9jx6vqMqq6vKou4c8ZlSL15a+VshLlDkZn0X9VncfP1Scb1QUpRftFZJKI/Ao4G/itqm7try/hBARBELTmJOAUWR8K",
    	"XO03jx+5Q/AnLJo02o2uUgON/41qNP5zJ2AUcDkmXfo+cESDti2wAtqfYjUhF7txr1XMCcidgLw70B99vzZKZ93mxtRorBZkTUwW",
    	"9i9guPeFD1q3v38yOrfEMkknich5eVagUR1w/PUmq+p7wAR3diWboPuR85oZ+Pl03XmBRTDp5FzAfFimbKT/X4c/v4QNM1wC62Im",
    	"Zd3BZqhqB/AOltF6HXgDeFtEZuXnTbZNeUeetM1rAM97e+eGdb/KHCMRkXNV9TngcFVdSkQOj1ahQRAErekA5J1pxmHddg7AWoL+",
    	"CrgCON9vMvV2CKrX+KcssnsyJvnYFPgHc1qDBj0zrCdjWZmVgF+7MzCiSueqMydAsW5T9ToBqUD9Q3f8forp/vcHnvZ93x6OYMsa",
    	"/gUgyU52x1pR7isit2ctKEtNyoLeA/yfOwBa1vIyGfxD3NhfBuuMNU8y3v2aNhG4253TN/3zTBaR6f7/FwCXiMhFqQ4AGwxYcudh",
    	"PJbNHA+s40GOgqpOAl7AinpfEpFpFRwUdcd3SWxGR8OLmrPZAQURuUtVdwaOV9WjgMPckWoHitEqNAiCoHUcgPKJryVMd/uoG+gr",
    	"YO0VX3ZDS3twgyk3/qf00PhPN7dhfqM9E8sCPO6G4MgwAntkXE93A2IbLKL+Qg8cqkpOQBoWVk8moM0NrRLWrnZz4AZMstbhr1sc",
    	"IJ1cGKz96N2o/bUb4/uKyL3NHOaWJDZeMNuuqkuKyIuZgT0GWA74NBa9L2Kdg57z4+81N8ipMXAhPqX6bf/53QpO0VB3CD6BNWrY",
    	"FBihqm9ikqinfJJv2tYVgYki8l5Pi39ryAa0+Zr9CGse8QdV/ZmITIyjOQiCoDUdADLjeS43zvdyA/soTI97A9aNZ0gNhnYl43+P",
    	"Hhr/+XaOxlqDTsDkIL/GNOxtYQzW7Pi1Y11WHgau87Ut9vC1GiUHShHOScBCvn1LAb/D2sGO7KO5FQGN61yjqgtgk8jXwQpytxOR",
    	"13tpknNBVRV4EFhFVV/BMmBruNE/CSsUvhN4wQ33iv33K2QWyAzxtvLrXJl2Pv9eXfrzij/S8xd1h2QV4Cuq+jZwH/AIlhW7w7dF",
    	"mnlOZHUBb6jq9u4EHKOqF/k1/f2yzx4EQRAOQIsZhaMxWchvsWmwu7mxfYb/vhojsRnGf36jHYFFgo/Aotcn+3bFzae2rj/b+/74",
    	"rTt39R479cqBUhef6Vi3p+8Dz2IF6m9iMwk0sj0tf+wVMUnNcZjMZUcReb/Zxn+maU+Zhzf8Grcsll18ALhaRF7rxNjXvBC4ivac",
    	"b2E1A1RwDv7nXMicg7wG4VVMonmDF/yuhLXn3NDPg1uzXv7STCM8dQECZovIj1T1RHfMfyQit7gcKLpwBUEQtKADkAy5If64HIuE",
    	"pQLhP2LR4q4KhBul+e+ugHka1hp0Pyw9fitRD0ANuv/VMe3/cZjGflQDDOuu5EAnYvUmnTkBqdB3hDuLnwcuBC7zv8W+ZUDo/tMx",
    	"9gVMvqdYhPuuXjD8S65pnx/4ChbtV3cyL80N57wmoAd1CKlA9z1MYldV9it7/84KgN8DbgZuVtXv+PZv6zUD14jIs73gCIg7Auv6",
    	"+XyTb8MDIjKpmVKkIAgCog1orxUIjwdexAqD7wMOxCLus7A2nG1N1PxTRVegR9xJ2RFYGNOMR3u6rg2TWVgx4/eAf2NFkKMaGFWv",
    	"dU5A+nkiVmx5NDbY6ECsI9EIrFtVGP8Do+g3af4/mzmJR3qf+WKjJ86WTRWeX1W3xYrJC1jm8JSUnVLVtsx4bkTb0boj4lmr0Lw9",
    	"6Egss3ASFoF/BdhBVX+kqktn7UQb2rM/ZWhUdR1sBscpwM/8mvIHVR3biTwqCIIgHABaLxswwg39k7Fo8Zf84j8vppUtZO3t3qth",
    	"yFej5EqX+A3weyENodqWnzu5wf23JkmnOnMCfuzvm4z+Nqx+YzpW5HsIls3ZB4vKju9h8XnQD6+FLr3ZDSv43U1E3hGRu7Es0aGN",
    	"dAJyQ15Vx5QZ/n8QkbNE5N2sqHaZJsiPtMEBiZTFmAC8KyLT/HE5Vq+VHIE9VHWRzHEoNMH4P0BEbvdr7s/8aYfmQ87ikA+CIByA",
    	"1qbkN7HxWOu8vTCpxrHAF90J0F6K/FdaXwFOw1Lt3/L3bs+MzL5+0E+2I01U/pobECf7vi00ycCuJhMw2Y+Pg4BNPBp8ov9/FPoy",
    	"YKL/yXjcHGs1/EsRedMj7m0icgdWzN8QJyBF/f37rwC/dGfzDyJytoi85dHx9B4PAau1SGYWrEPR/emz+uedIiJXYPU8LwM/UNWt",
    	"VXV46unfU6O8gvH/axG5w9dPRGQ2sC+wmKr+OoaFBUEQtGYNQGc3nhRxnwocBnwdi+atirUL/ZobcBObHPkvd06GAa9h3Yp+BDyF",
    	"yZX6sihYMIlUGgo0s4mGdrXb8yHWdWUrrKD7eayottTkDFKlmoA2rJ7k/4BdsPaje2FDkcZGoe+AMv4Lbjx+DovA7yMi9+UFv8kJ",
    	"cGnQoW5E3lFrUXA+XVdVF8OySkOAs0TkmTJtfz4B+DFgTVUdJyIT+6OOPeuetBjQ5hOSpawAWERkKnCFqt6NDSDbV1UvE5EHezK8",
    	"qyvjP9t/BXfofgSco6ovi8hZ7iCEEx8EQTgADIxsQLs/rsT68O/hN4ZVsK4Xe2Ht9cb3UkeI1Br0dqxDxs6+fe82YzhOjQ7AaEy/",
    	"voh/7attAZtYuhWm+b/Jt63USzKy5AT8DMsc7YbVISyJ1XBc4obamDAYBpzxX1LVxbHhfSdWMuzdwGyvxwnIDVtV/RpWRH69iFxX",
    	"bvhXmAw80yfdrglcm08Gpn/V7yiwll9f89/lQ7uSI/A2cJKqrgx8R1VXB84TkRnVOgFdGP/teWvUbE7AG6q6L3CCqr4iIjf2UlvX",
    	"IAiCcAB6MQ09FhuOcwwW2X0Pi7zf538r9fI2jQTOwnTkv8QkJH01ICy1Kv2POyI/p+8KlAv+3lN8H52FReB708hJRdsvYIWDu2KS",
    	"i5NE5DJVnTfLMgUDp+hXvWD1aOBGETnfDfFSBXF7R08zAZmjMZcHABQ43qU+eQegrq5n9wPfLTdu+9HgtJIPKZsPm9ROpc9U5ggg",
    	"Ig+p6tNYNuRXqnq2iDzXXZajm8h/B5XnBLR5dud3wAGq+pK/V6EJE52DIAjCAaDvsgHD/ftF3RlYBNOg/gGTc4zupSJOcQN3C2Bp",
    	"N7ofwzIUw/vACUjGdZsb4Kf0UVQxTfv9FDZZdCGsWPrYrLZDe2EbZmNtW7fG2i9OwYYYTVTVEX2YqQmaXPSrqvtghedH5a01uxg2",
    	"lWcCDlHVAztzAnLj3iPdWwL3iMhlZVkBrWIy8LuqOgXrQPVofzJas21ZBXi1mih+VgNREJHpwFmquiawm6reKCLXls0s6Mz4P6Sz",
    	"yH8XTsA/VHV5d+J2AmZFe9AgCMIBYMBlA/K+/IcAe2Lp/jOB27DIb1sTjfA2TN/+Xax7zEn+85f8+7fpffmNuOH9OSxi9093RHp7",
    	"G2Zjvbo/j01PfhOr3wDL3IxoohOQ2j5OxuQ+u2H93k/AZAxfDcN/wBf9ftOPvZ1EZHZenNuFEdmROQEHdpYJyAxKVdXNMPnO30Tk",
    	"kbwDUI0O+wNuZD/az47LFNFfAbiqB5mD5CjdraovAjur6lLAqWm4Vyafqkr201VgyB2947Bao71F5LCoBwiCIByAgesItGMdgY7E",
    	"pmt+H9Pkn+3Owagm3ADKjf8zgHMwPfkETHpzhDsA9LLxPcwf7Vg9xLA+ckJ+4l+vxAq4D8J67DfTCUgyj4lu7O8MvAHsJyJPqup6",
    	"/vcw/gdu0e+yWNHvESLyUi0R9TIn4H/kQMBHffGxIvJ5gKNF5IOeRO6z5z8OrKWq84nIO/0hap3Jm5YGponIa3nxb7WzBNyJSMW6",
    	"v/VWwPuo6ski8qEb7VKn8Z9nVGao6gHAX1T1QRG5KqRAQRAQbUAHtBMwAivsPARYFos4L9vJEKhGGv9neiegcf63M7Do+6ZZq9Ji",
    	"Lz+0j94XN76/DHwSa5NadEPpBt83mwJ7u3OgDd4v6TW/hxWJ/9uPgw9UdXQY/gNa94+qDgMOBq4WkX97VLlWo7yjsxahbmSOxFoN",
    	"jwCO6anxX0Fm8xyWuaOfDBVM58rnsCnsPd6ulA3w+QB/AZ4B9lTVhfx3VWv+q3ifNhF5HpMb/lxVF03ZhjhTgiAIB2DgSoLGYAWf",
    	"BwBPYK0fv4MVo86qMEG4Ucb/aDd0h2Idic7GshErulFaGCTH3DRsqu63gAuAl9xQmo1lI5rhBOQTfZfy15+AZWD+7vtkKNHec6Dr",
    	"/kvu+A0Bft9Z0W+VhuRHNQHuBBymquu4E7k/8JqI/DFJZOqMLufFwIur6rC+jlZnrT/n9sDG4zVKmzqN0LvD8w/gX54JWFJV1wIO",
    	"L4v8F+vYd20i8k98BkjMBQiCgJAADXhKbnB2AKcCj2Cp+k8Dp2NykDE9LBCuZPyf4a9X3hr0bkw3uysme5nt/z+QI9DJAdoF+C/W",
    	"8nNslhkoZk4AwG+oXw7Uxpy5B5tgxdh3AedisqP0/mH8D3zpzwQ/N3+eFatqHQZr3h1of0xa+BRwm4hck+n96zqns5agE1X1A79W",
    	"/bePZSvpXFwVeCGroyjV+1kzSdA9qjoVk+kthQ1pu6cnkf9O6gHEry3nAd8VkYtCChQEAZEBGPBOQJsb5ndhEbsSJgVZB+sEU6xx",
    	"jXLjf+/M+B9doaBUscLbC7Gsw3ZupA6G6P+W/tnP66QAOncCDmZOJmBGjZmAvNB3rDtk38IkR392h2tkFP8NnuJfb8F7hYjc3xPp",
    	"TzeG5AOYbGUlbK4EPhSr0Q79fcDK/aBIXVW1HZNQ3t+E7UnX3lGYVPAFD8405H18vxRE5D2s+H83VV04OR9xxgRBEA7AwJYEldw4",
    	"/BBrEXol8AMskpf04tVIgsoj/2d1YfznNQkz3CBdA1gPi0i3DdBjbSqmFf68r81ETIqhnWQKcjnQZtgQt2rlQEnaMQX4DCb1GYbJ",
    	"vm51x68tov6DZ+CXO55jgFPcYC81Sgbjx9av3Tj/A9ZWdJ2UIaBxvfbFpwYPUdUlsmLjvlhTxdvlisjb9WZTKnRq6nDN/1HAicBF",
    	"wF6qunij9PqeFSp429HHgB9HO9AgCMIBGDwU3RAdAVyKFZkti+lNP4kV6XZVIFwoM/7/yhzNf1fRqiRFehabNrstsLAbuQNJjypY",
    	"lmNuYEdM1/sIFtkrdbNf8kzAZlRXE9CWZQt2xjoNpULfd7NBcHGjHwTGv0d0FwS2B/4sIlO8o4w2oKhY3MDfDbhfRK4Rkbvc0TxE",
    	"VddOtQINnpz9CJap7Ovi3xWBpxu8z9p9zdZ2539/EblLRB7FuqjtrKpzZy1EG1Ug/jvgs6q6VhQEB0EQDsDgKxAeh3XaOAAravs1",
    	"JhuZzhyNfrmxObFM8396FcZ/7gSMBK4Gnse08YUGd77pL07Wztjcg8trmIJcixOQnLRJwOJu8K+MtX69EJMdDQvJz+DCDf1dMZ36",
    	"NQ3UeKfC3p289ec/VLWQFQYfmAqDG5UJyLb7Xrznfl9ErLP3vBx4qN7i304i/4cBHw1a87/d63KjHyenql4nwLe7ICIvAJcBP/R9",
    	"FQGCIAjCAWBwZQPS9NeTMa34xu4QjMf05AXm6MsrdfsZU6NOVdyR+AuWAdgEk8sMhP3T5p/ly1hW5XRfl0KN+6Q7J6CAFflO8/U7",
    	"yDXD+2FFmeMzyVcwiKQ/qroi8AXgT0147U2x9rV/ziYJd5R1B/qoRWijMgEi0iEik/qBczVZRGY3OPJfqc9/MevccyWWNd3dHRFp",
    	"YB3HuX6t+JbLq9riTAqCIBwABlWBcAGTitwN/MqN0COwtPtkNyYnNsD4T88dCryDtQb9OlZIOKXF91Eq+v2kr9PfgFexKHypB45Z",
    	"V07AVCzrsi/wTayu4sRMZhVR/8HLzlhXnkcaEf3PjP+VgLXxibVu/Gs3cwIaVhPQH9pWNlCCk0f+u+rzn6Q5FwAjVXWTRsh1soLg",
    	"D7D6ra19lkMp2oMGQRAOAIOyQHg0cyYIX4EVCO+KRZu3dIPzr3y81af20OkYDdwJ3I7JCsZisqNWvAGJr9FwrO/6A8DN/hlLdWRn",
    	"cifgG77+M4FVskLf/YDbfH8UIuo/qKP/K2HzHs5qhCHnr6GqOhewDXB2NuRLu5kT0NBMQH8oVm3ENnQX+a/UItR/fyqwjqp+qkGa",
    	"/WTsX+XXjE2SYxBnVBAE4QAwqAuEL3MjcwJWILwNJhP6S53Gf+50jMSiW7OAHdwBoEUdgBm+RkM8qjasAbra5ATc5EbVOu4M7OaO",
    	"02HAB5mjETrewc1OwJ0+9VUaoVN3o3Bn4C4RebyrdqK9kQmoN3Kfipn7qjVrlZH/SjMRPsSyitup6ph6i4KzLMAM4HxgS1UdEVmA",
    	"IAjCAWDQFwiPxwrezsaKTN/FZDtJfy4NeJ80tOoUrID1/2i9eoDU8nMtf5zmP7c3wCCXTPf/HNaBZDmsGPF0dzJiom9E//Po/18b",
    	"FP0vuPG5sRuMl6cBYzVMDD6gGTUBXRn6XkDb7l8LuVTJi5c1tcNMRczpuc00fCtE/g+odsJviviLyMNYdnHbsi5JNCgLsGlkAYIg",
    	"CAcgKGKR5bexjMArWHHrPlhLyylZgXC9U4pfBC4GtnJnY3qL7K+COzDzYxmMK4Anqb7rT3evXfR1/oobU9N87ae68R+Sn4As+n9H",
    	"I6L/3n+/5IOiNvAgQNUZvywTcCdNzgS44d6WZhR4AW2Hfy35c4b7dWqEqg53o7vkj4+emwph0+s1OfJ/Zy0TfjPZz6XA/I1o31mW",
    	"BbgA2CJqAYIgGIi0xxL0yEDHjfTHgeuBX2BdZ84G7nGDtK1OrfsorHf9ilhr0CP999Ii67MzVvB7VYOm7ba54T8eG9K2IpZZmIIN",
    	"UCtkmZqA6PyD1YXs1qCXFlUF2Bq4WkTeqbWgOM8EqOqvsTkBB2ZR7446JT2F3Mj3388DLA+simXK5gUW9evXUKxGZ11ssNgz7kg/",
    	"5te2R0XktTwan9pj1ulMtWfG/yFlmv+OnnREnO7YLwAAV1hJREFUUtU0H+AxYHI2oK2ea9iVmITx6yJykX/2aCYQBAGRAQhZ0DDg",
    	"fWxS5Q3A7ljUEaqfINwVQ7DuQvNgBa/T3GkrNOgh2XHQiEe7GxAbAUtikpx69cXpGJ3oBt1B7gQcjE30HdqA2otg4LGZG7HPpeh9",
    	"AyYJfwFoF5Ebe9pNqKwm4EDqzAQkiU+K9PvvJqjqXqp6BdYz/3KsMH5tYCHgUaxF7nJ+nhaBG/1vnwJ+DpwH/EdVb1bVg1V1HVUd",
    	"lhyMTE5Ub+T/wO40/1VKgZ4HngC2qLc1aFZjMMODMF/zzxqZxSAIiAxAgN8QhvrjUr8B7Yr1uz8DeIaeFwerOwDvY12G9sD07nfR",
    	"/QTdanT0abBZyY32Yp1GdNL9r4INTjsdeAuTTBXriPonR2obYENsYNoV/hlGh+EfVJDpjHNj99isl3uxzq4/ozHpzxn1OpwVMgGH",
    	"qmrNUXA3motA0T/ztzHJ4Kp+3jyAzTG5169FH4jIVFX9JBbdno5l0D4NHCYi+6jqEGAudwxWw7JrW2PTtJ9T1YuA80XklSwjUKom",
    	"2l4W+T+03sj/x19axa/B+6nq0iLybJ1ZgMRlHnyZICIPNnCIXBAEQTgAAyATANay8xkspb0VNjvg78B1bsD2pDC15Mb+fZjUaEv/",
    	"/YxM8lJPi865sSzGSnUW6EpWu/AtrAXnnfRc+pNP9F0Sk0CNBk4AHvE1aXfjJQjKa0Q2w2Z13OGGYalSVL+sGLbLab+quhnwjIg8",
    	"3wgjMM8EVHAC2roqgk3v747EWGB7LPu4GNZqdy/ghmSkl/3vysA1wIJYtvI54B/A1aq6hYhchNU4vQ38BzhZVed2R2BTTO74Y1U9",
    	"GzhFRF4uc0Ya1u2nBxH7aap6jTtCR9Xg4P1PhijLLLyuqv9xJ+jBOMWCIAgHIKCCbn8kFlU/FZMfbINF184C3nPDtVadepoSfD1z",
    	"Wl6uWGcGIM0cuNydiS3qHDqmfiy96E7Qee5gtPnXWo242f7Y0J2eB/w1J7mjVYx0fNBJB5cC1jnrWhGZ1ZlhWqaTr+gMZNH/efw8",
    	"Pj79jsb00K85E5A+j2/zLsBPgQU82PBXEbmnvC7AZUsz3fj/F1ag/30sC1DwgMU5wAWqiuvdh/m5qyLyvl8rLlfVZf2c3BnYXlXP",
    	"AE4QkQ87ywY0MfJfKQtwF7CBqq7SVcQ+FfSmuQLdvPblwG9UdR4Rea9BmYUgCIJwAAaYJKjNjevbsOjaTphu/UxMjzuihgLh1FFn",
    	"KHA8FuE7wR2JRvXpLwD/bYBRU8DkSltjMokt3SEYW4MT0IbJiMZiEc0VsD7fN2HFiqOiCC+oovh3ESzzRmfnmapuCLwiIk9lnXHK",
    	"HYEU/f8q8ISIvNtoCUi1mYAsUl1U1VWBY4DPARcBx4vIY2VGv6a++G78T3Djf0FsmOFFWEEwWGR7u8wJUBG5WFWHiMjsstd8Gite",
    	"Ph0rsP4h8C3f5svKaiaaGvnvJAtQVNUbga+o6kP5dS2P9qd9rKqLAcuLyHVdOIkPeIDkS94ZqBDXoSAIwgEIOpsZMBabE3AUljr/",
    	"IXALcCEW3R7RzU0kzQNow/T0a2BRuzsa1E+fBnfOEf88T2HD0S7AMgsvVeEEpAK7VOi7q6/dod5qdQxzJjMHQWfHH1ih7gsi8mpn",
    	"kVo3BKcBq6rqZ91Rf1hEppQZ0SWP/q/gjndTis27yQTkXXdUVXcCfgu8DHxTRK7PnJdktBbLIu8TsNqZcuM/nZNzYfNNtivLBFyc",
    	"RemL2fuIiLwOHOQ1AYcD56rq74BDUubFn9fsyH+5bEeAu/04WNmzAOVr2OadkVbwoMKzZRmBStKlu7HM0gVxHQqCIByAgG4kQalD",
    	"zT+wAuHdgKWxycEvZoatdhL5T8b/Z7CU+/3AfA28AWmDhufk2/0mJk34izs73TkBbdmMg82BjYFrfc0kk/wEQXdGdBsWFT+/rCag",
    	"Uq/3O4E7VXV+bFjYd1X1bXcEXskM3o2BJ5sR/a82E+DbMcIN/+9jEsP9RWRymeFfSXbTnfGPf5+GHG4LnFvmBAwRkdn5+2RtRx9X",
    	"1W8BP3YjfzVV3dUdBJod+e+kZiNlATZS1YeyLMo439ef9GDDAyLybJXXyCuBDVV1UXcuoxg4CAKiDWjQXTZgHNbB52A3kA9wffs0",
    	"v/kWygziWZ0Y/3Nh2YNigx4lfzTq9WZjEbX33QmY5k7AEph+v71Coe9kTMO8L1Zo+EePsqXuSmH8B912w/FvV3Sn+s7uovVpyq2I",
    	"vO1R9PP93FxPVbdV1VVVdUE/dq9Mke9ecGLSxOBfA4d5+81xWDeabYBdReQnbvy3peFdnRj/K1dh/EuZE/CwOwFvuRPwXZcBtZc7",
    	"UVktAiLyB+Brvl63qOpyqvo5LDvw62on/DbweLjTP9NKqrqEqn4b6+YzBLhSRC5Nxn9X7UyzrMLz2NT39RscNAmCICAyAAz4AuGZ",
    	"wJ+w9PSWbrCc5cbxSL+ppMj/aRWM/44W+qzJCTjDDfotsUxAynp0+GddH6sbeNyN/w/8OaVo8RnUyAbAa1mhZqkrw65MFz7Dz7P7",
    	"VXURTB7yFT8Gh1ZTNNyETMAB7hgv4OfEt0XklqzYtthFq83ONP8dmQGbZHWF7JwszwRcWCkTUGEd20XkdlXdBMtQXO1Bj1+KyD3N",
    	"jvxn+yRtT7oGbY61QX0Cy+T8T71HFZH8VFvwkDuIfwsZUBAERAYgoLYC4THY0J1DsMzAIVgbzqlYxDwZ/59tQeO/khOwMybxyTMB",
    	"M7BI3A+xqOY/gN/75x8dN9egJ5FzTP5zay3XttwAzLICr3lRqGJTcf9PVbdW1U9nUXdNz2+OPauCFZ8uiNULfc2N/3YfxqVdGP8p",
    	"8r9AF5F/zTKOxbJMwFzMyQS82VUmoILj8jywiTsRy2Pdz5o29yGXQPk+WUxVNwW+A7zhn+cWEXk8tfZMzmENDlx63k1YW+KF/b0i",
    	"CxAEQTgAQdU3khKma38bOAK4HWvltwXWl/8vLW78d5YJmOaGyPJYHcShbtwchmn+R2MZqTD+g1ojv7hzORc2M6NHxbruCIgblith",
    	"kf/LvDf+Xdjk3O1U9QuqOm9ZN5mGOAPZawzFZD9jgE19/kCnxbOdRP5/2Inx3+6G+Z7ASe6QlzqRA23Hx+VAHT4srNM6DBGZjmX1",
    	"HgWuU9WlcrlQgwx/Sc6bqg5X1dVUdWvg81iB9IUi8i/gdXfgJJufoD2slXo6FY/H/TMIgnAAgnoKhIe5POYEv6kcjLX63K3Fjf9y",
    	"J+A94HvuDOyHFTLe707AG+4QheQnoI7uP5/z4+u5SkWxtbaUdCf8v5nh+IKIXIJNm50FfE1Vv6Wqy+QR5QY4Aqm49LfA6sD3ROSF",
    	"Goz/7jT/bZiW/UdYzc0orFPZVD//yp2ABys4AV1lAnInYDd/3dNUdVSZg1NPtF99rRdQ1S9hcwwWBm4XkfNE5EFvfVrwAMun6hmc",
    	"mLUYne5OzdrN6ggVBEEQDgCDpkB4vPfhvzDr83/nADD+cydgtBv6h/rnugMrcB7iTlAU+gb1drJaBevV3+NIczLkVXU0JvX4bxoU",
    	"lTkCE0XkduBs15Wvgg3E+ryqji/PCtRavOrbvx0Wvd9DRG5rsPH/rjvguwH7YJnGT2NzBaZUcALmymoCas0EvI5lAlYDDnPHptY1",
    	"KZRF+9tVdSVV3QL4sjsYF4rIVSLyctpPWQ3I036dWSYZ8nU6mg8AS3s9RGQrgyAIByCgntqAEVga/tNYRK59gEWXSn4TnoW14cM/",
    	"Y1tIfgLq7/0+3GVlD9TZoSX933JYrcqbmfH50WAtdwRURJ4QkYuBf/rx/E1V3VRVl6w1C5ENsVoZOA44WUTO76p4tofG/27uAOwO",
    	"POnP2Qkreu7MCRifzQmoJRPQLiIPY1Kj76vqllm71qr3rxvuc6vq/7kj8gngXhE5R0TuFJFp5Y5CFrXvwLJCKzbI0XwYy1h+oidO",
    	"XhAEQTgAQbmBLNlNZiCmljUb+NXIAWQBg17/vyiWSXqkQefPCsDjHsmXLoqGkxb9XRG5Eeua8xKwprcSXUdVh9bYvvJYTMO+v3++",
    	"UoON/x/441GsvmAoFkXfuRsnYC5MDlRLJiAVBp/lUsejVHUhH7BWqGI9hqrqGj5nYBPfpktE5HIvNqa8CLiTl3oAWCp1/qnTAXgZ",
    	"+BBYNtqBBkEQDkBAC+unC30g1wiCRur/P+1G62s9Pc4y+c9QYClM3lNNB6FcHjRbRB4SkQuAG4DFgeHdad9TZyFge2At4Bc+lVi6",
    	"6fbTE+N/dzf+xzNnFsiIGpyAh6qZE1Cho9H+/vP+3RXhZms1HFgG68R0tojcIiKT8jqLalq9Yj38RwEL9VQGlGUUZmNDHCfE6RcE",
    	"QTgAQavu+5l+44/jIGhlPg286kZxoYf9+ZPRubAbuy9VK+PppJXoGyJyvohMygqLOzN2U93BXsAFqdd/FX3+azH+dy8z/jvK6nRq",
    	"dQKq6g6UdP8i8gbW9WxrVV0xteTsoggbEZnka/hUXmBdSycfPx5mYDVIyzTI4XwaWKarDE0QBEE4AEF/pM1v9ssA62DTeNtiWQJa",
    	"TzoH1gL06QZJMpYG3uppMXGmP5cq/z85LNtiffuP6iyLUUfBby77Gd9Jc4FGOAGdZQKSsX8WJqHZkxqLgKuQ+XTHc7hun/ozmE/5",
    	"GoyOeQBBEIQDELTSPp+BpcR/AxyN6VknhRMQ0Dr6f3HjawQwT+YA1Csz+yQe/ae+4uRuJ8z6Zyiq6jhgD6ybzTOZJKiRBb+VjP9y",
    	"CWC5E/ApdwImd9EitNuagFRL4ZH43wGbqeqErrIA5Q5VA4z2F4CFKq1tD1+rDVgo6gCCIAgHIKBFIv8zscK/U7GiyT8Af8ayAZOw",
    	"biZB0CrMhxUAv1KPA5AZo/NgGu/eqFlJDvdmWL3A6ZWiyZ0Y/7tXKfvpLPJfwLpyTevCCdgFywQc24kTUEtNQMk/2yXAB759vWk8",
    	"v+lrM19P5xFkjsj7vm6LhwMQBEE4AEGrRP6HAidjqfiDgdOA87CJoEsDE8MJCGidAuDF/Ou71D99d14/T16jFzIYQJIZbQfc6Ma0",
    	"5Nr/LiL/F9dp/E/HuidNcGO/rZtMQHdOQJc1AW48F7wm4hxskNr8ngGRJraJVc+0TPVr26L1Gu2eyfgQKxYPgiAIByCgFSL/p7iB",
    	"83Mscjof8EesheHJ4QQErXLtcuN5IeBDEfmwq2LbKp2JhdxJnpEkRs0dYSCKzRxYDbjYpSnSoILfroz/DjfkT/D2nAtiWv+2LjIB",
    	"yQmopztQWs9/AOOAL/bSfSht6zuZA1Bv69nXgEUiAxAEQTgAQatE/l91439EZgzMC/wJywSEExDQz/X/bSLS4QbzksDXVXXzrJd+",
    	"T1kIeLdS//8mGqVfxaLxN+ZGch0Fv9UY/7Pc4Z/qxvjfgfmrcAKqGRbWVU1AKph9EpMfbsLHi7mbzRv+OXvaKrbgUrFP+3osmc87",
    	"iDMzCIJwAAL6YeT/ZOZE/kf43zS70c8DnBhOQNCfB39lE3PnUtWj/XjucMe2Xt3+3Jg+vTdINQcbAPeJyBvZLIJmRv5nYd14xmFt",
    	"Rw8H/oNp85MT0F5Hd6CHO8sEuGOV2pteB6yhquN7sZPOe8DYOt5LM7nZJGBTVb1AVZdOsq1wBIIgCAcg6E+R/1MqGP+lCm0A58Hk",
    	"QOEEBP2q448bjiU3kDcD7gW2AYYAfxeRO1OEtg7Dbl6sWLRXOhi5kb4ycHsma6on8r97lcb/XG7Mq7/mr4F7Midgcjc1AdVkAjqr",
    	"CUhrfbu/9wq9cC9K7/m2f45hPXE6/H/aROQtrHmCAmsCd6nqnv6coqq2RWvQIAjCAQjoB5H/V7sx/vMb/bxEJiDoR8eyt9TsUNUl",
    	"VfVsN1TvcunKSOByN7ikTm33MDdqe+u6+ymsHe+9/nNPjf/v1xD5nwvY1ddqiF8LxgMHljkBU+pwAuaicovQ2dlrPoZF0VfvRR39",
    	"dP86oj7/TcX3z3Tgv8AZwG9V9WZVXVNEislZiNM3CIJwAIK+0vy/VqXxT8iBAvpXl582LBqNqu4I3A2sh0W6/4hpyF8FZve0YDeL",
    	"xo/wx1u90AI0GbsT3DB/xrMXM3vY579a439uN/41M/7T58ydgEtrdAKqaRF6oTsBs7ww+H2/Nq1Gk+sAssnCE4HZWR2A1PF6bcAz",
    	"WCHzfcCm7ozeqKqHqOpIlwUVokg4CIJwAILe2J8z6zD+KzkB0R0ooLe1/m5QTgZWUdWrMRnbNcDmwGXA3u7oPt6gAXbFst789IIk",
    	"ZQU/Rz90adPKTdT8z40VrqpfH0oVtic5AXfX6ARUMyfgTTI5kD/3aWBpdwh6qw6gzZ2ARlxr3/K13w943j/nccBPgHtVdUNfpygS",
    	"DoIgHICgT4z/Qg8ibMkJ+FM4AQG9F/VPOn4F1gaux7rzbAcchkWOvwh8yY/JqdhMi55G7ZPROZcf85PqaCdaqwMwNzBVRKa58f+v",
    	"PjD+u3ICqpUDlbcILXQzJ2Ar38fv+ftpk9c7n/UwKcsA1LPv3vDr7Vn+etv65z0L+BY2TfoyYGtgqGcDJO65QRCEA9A5pewm0oiH",
    	"lL2m1PlIr6HZGkqDHqUmd/uhDiegUXKgUpPWTRq4f6nwmvUcfymiXYpLTpctFju8iHJN4N+YPvxUYHtMaz3Oj+c9sbaZF/nx2eFZ",
    	"g0LqFFTtA2jz6Ox43z8zan2NGh9tgKjqUGAJ4FFVXbYK47+9h8b/XG7804Xx35kTkMuBpnbRHSjNCUg1AaUKTkBeE/A3Vf2KOwZz",
    	"Awv7urR7AW3DH+m1fXvn9u978jrpaxEYjXU9OhbYw9dppDsHP/E1HAtcoqpbeG3A7GyWQBAEQZ/R3k+dkhHYqPWOOoxXwVK9I7BC",
    	"u6HZ2PtinVH2mf666q85tM7XnO7bOroHetGC33RHubH0cp2R/67kQOrvsTsmvZirxtcXYIx/Pw0Y3qB1G+XHSjJSinWcD1Oz7Zzt",
    	"0dl61rE964ASN/5O9qVLYOYBDnGD8l5gR6xYdKwbpW9j0dUJwPfcERVgskeUe7KPSu6ATMoi0doLn7moqsPcaLwCWNiN+/IJvynY",
    	"8Bbwo0z3/1gXE34Vy9qNqyLyX8kJkMwJOASLZH/TAwvjstcpdwLOAI53B20EVmegFeRA53t24Xw/fwseIS82c719PxeBKQ14v6Kq",
    	"JkfnJL/m7uZrNj9WUH4pcAfwM+AcVd0O2EtEnlTVOOuDIAgHoOwGdi2mDV27AQZTyW9Et7vxsKbfCLXOG8lorHd2O/A5v9jX66jM",
    	"DVyO6ZoLNRb8Lg/8Bhuuc3APNP/VfOa5/UY3A/gdNkX0Jn+vUhVGRQGLSl7kn3lNdwDqXbf5gTvdaFq7Aftihjt4VwOLqOq6dR4z",
    	"BVWdgUkCbu0ljXmrZSGnqerX3HhsB36J9Ykv+XGnbmQuB/wC+LOIPKyq2/pr/EJVZ9FzSUfKkhVU9TB6T+40HNjMjfad/fwvj/yn",
    	"4+4wrAB6N2yQVrnxL37cLu7rOA0r+KUG47+SE3Cwr/k/gH0wadCICk7ANHcCjgP+grUW/dD3Z+4EPAJs6YGEHbHagC1U9cWyzGoz",
    	"1lt8eu9cqrqwv5f24HU0K1L/sq/JXsBpbvDfhmUCxntw5kDftz8HblLVI4Dnojg4CIJwAD5uDMzCtKHzN+ACmbpdvOUX4vkbYICV",
    	"3Mh8x7dvvuwm19MbU8lv0tMzuUitEfrFsUjddHdQOpokF3vab2yL1hhBS07ANP95/gasW9FvtG+5MbVAA/Zvh++PV7HMwoJ1yqjE",
    	"X3O6G2iRBai8H5cAPoFJfR7z9RpbdpyPdyPydf/dgi1sRA31Y1b82vRsJ8duclCW93Pn5U4c0rSO49xRugzLkMzbw0BAunbO9nN+",
    	"ezeeOyqsebp+vev7Zk0/d96v8JrD3Bl+B/ik/34tYNUm78v0eV71bVjXP5vU+Xrz+v553ddgAd8Pkj1nBvCU77s1fP88H6d+EATh",
    	"AHzc+NoEK/o7ogHR3Fl+gT4IeADTao6qIzKeXnNhj+acAvzTDZN6pCxTgZWALXw7tQZnZBQWcdoei9APx+Q68zQwpd7uTtkXgaOx",
    	"qOC/Mt10tVGzdmAH4H7gSiy6W++6rYpF336OFYyOrbOW4n1gXyx6urGI3K6qY+qUAE1U1ZOxwtVz4rLzPw7sGBE5WlXvxSLI/wTO",
    	"xGpOJrpROxqLtP4Z2FdV/4ZFmjcEjvPhTPXUICwCbCciv6X36h7WwyLgE7AI+5aYTGauzIFPmv7tgKMwac+O7gyMyM6fkjvDD/l5",
    	"+g//+6/9PK01ut6OZU238fNrKyyDNVfZOStZhuZ3HhjYJJP4lbJza7pL684BPoPVcSwJ7CciT/TSmu8CvCwi1zWgU9VF2BC62ap6",
    	"HHAz8Ldsvaf607fEsijvAd8RkUtU9etx6gdBEA7A/xq1M/zmNbROB6DNnYikFR9edlPqUZcS364Z/rvh/h71GLLFTH+uPVivsVhP",
    	"6h+4E0ADnYDc+D8KkyL8s4fGuzJn0FIj12267+sRde7ftqy2YwowRFXrfc12VZ3qx18UAXdyDHs//ntV9QuYvv9QLJL8B+AW3wfz",
    	"uvH4HXfSDkz1Gqr6Tg9rXlLGbYwX50qTI9GSHWtD/LMd4efUuZhGPncCNDsu98YKbc/A5DZTKzgBo92p+CamQT/E16kWJ6Adi9Bv",
    	"7YbrDh5kmKdCzUHRjf1jsAzBDn4+dmb8n+nG/y+wmoLfp2tpNpOhWUXmeTOIet8v3V+mqWqqS9nMnTD1QMJKWHHwen49PkJEPvRj",
    	"rNBLtSZBEAQt0wUo77LTqIc06TVp8GsW6oiijnMnYHcsavcjN9zbmmD8z1On4U4/3xe5YdiIRylaAHY/XElVh3gnoJOAz/uaneTH",
    	"3Wis1/x0Nxq3w/TXH/j/l4CSiNT08P8p+uuKZ2xKTXwUsWLjWZi05jMicjUWJV7AnYBV/HO1l8mARrsT8ASW/RiVOb/lNUpvuxPw",
    	"OXcCPqxy+FVbZvzvhWUbKhn/SbqYjP/F3fifUVYj0JbJuc7E5D5HiMjxWPbuXXcE6EXp1YyeDgLL2okmOeOS7qyeg+n6i+7s/9D3",
    	"5QRgaxHZx43/ob1YaB4EQRBzAAYBHe4EPOtOwLZ1OgGVjP9/VTAEgoAGZgJSq8yXMBnLD9yIvQz4hhttl7kR/GP/v8XqmOyaDLG3",
    	"/Zifq8zQayZTgaGqOlxELsJkNgu4MblymROQnMjRbpg/gWUCunMCvoVlUqpxAlKr0e6M/0Im+znW1397rMZleNlQtRT5P8ON/0NF",
    	"ZH9f37FuRJd6wcEsZbMXXm1ABmch5sh7RmMFwDMwjf8FftweiknWnsiO62Kc5kEQhAMQ9IYTsEcPnIAw/oO+Qj1KPhwYJSJnuAH7",
    	"D+BwTEqxBFaH8imsoLK9gZnHYi9edx/DIudjXKJykRuUC2LR45UrZAJSi9q9sFa8Z1SZCejOCWivMfI/FYv8L4pF/rsy/s/MjP8D",
    	"s6m4ywPPeZvcQrOHgWWOVCOOl3asAcSXs0nIh/j+eAVYU0SO9X02KpMfBUEQhAMQ9IoTsE2NTkAY/wH9pBaopKrzisjbIrIHprFe",
    	"0I/HVd0p+GSqIaDn0qNU3D/Dj3N6oSMNbsCPBJb0OQjDRORirBnAAlU4AXvX6AR0Jgeq1vjPI/9J9rNjN8b/X8uM/3bft+OwzMEj",
    	"zV7vdGyo6mj/rB/UMTk6MQMbininf38N8FXgpyLyNRF5zB2dQtT+BEEQDkDQ107Au904AV1p/sP4D/rkWFZVUdV2EbnGjdjjgQP8",
    	"+1nAuvVGj0Vktr/W2F5ybsCKfWcCq2XDpdrdCeiuJkCymoDHa5ADlTsBPYn857KfGRWM/2lZ5H9N4JA88u/7ahlMjnNPLx5LI337",
    	"JjVAArQGVlg9tx+PdwBriMjJfrym4WYR9Q+CIByAoM+dgB93kQnoLPI/bxj/AX1cIOzGcZuIzBCRA/04fcuP5e1V9ZMiUuxhJiD9",
    	"T5o/0hufB3fIn/Ge9HhBckcFJyDVBHxYhxMwpkJNwGQ3/repUfO/aDeR/7F8PPL/Gzf+80j4Wv56j5c5Rc3svDSvOyez6+gAVFLV",
    	"kdh03yHp+BORrUXkdT9GNas5CIIgCAcg6LdyoJD9BK3gCBQ9utomIv8BNnJDczHg/zIjtKd8gEV06YV+9G0i0oH1jl9TVce5DEjc",
    	"CRhSIRMwoY5MQEeZHGgtN/q/ibXkrFbzv5g/t6vI/1/dycg1/6XkyPnzNwQeFpE3mtn+s4y5gWkeme9pK1HFahdW8/XaUEQu9SJf",
    	"6elrB0EQhAMQ9IYT8CMs+lgI4z9otWyAOwKpneLtwFXYACbcqO4pb2BRYnpRunEtVky6bn5N9uFSleRA1WQCqm0R+kXgSGCnLiL/",
    	"5cZ/3ue/2Emrz3LZT8lrLQr+dXHgs8DVvXwfWsg/e49qDtxBKwAPAqcD94nIe+6slXrJiQmCIAgHIKi7O9CH2MCaMP6DlqwNwCYF",
    	"f2y4Ez0vyn0TGOXFuNrkVqBJInK/n5ffLHc8usgErNxFJmCvKuYEjMF67+/tz7+1hj7/0/n48LHOuv38pizynxvdG/n3V/eSs5Ve",
    	"f37g9QZ0qSph8wTe82Mk5D5BEIQDELSME7AdFvlbGzg6Cn4DWrM24EVsovQ8DdDkv+mG6fy9NPis3QeCXQBsqqpLmQ+jhbw4uYua",
    	"gK5ahD7RjRxoHHAXcCFzpg53FfnfPhvyVU23n3LjP+nnhwK7AjeJyPPZhN6mdQDytR7mn/OVepyONLAOy9o8F1H/IAjCAQhaxQkY",
    	"607AD/ym/qcw/oMWJDfaZ2OFqT1uJ5m091iHmKV6oRVongW4ACuo3doNSikzOmvNBORzAjrLBJSwrjhjyyLY5ZH/xcom/Fbb7edj",
    	"xn8qjgU2AJbFBmf1xhqTRf8LfrzQE8M9ywiNx7ItL/WyXCwIgiAcgKDHFLHo3+PACX4jTrKfKGALaJXovxtk09wIXrpOgzL93/OY",
    	"3KXuyHMeye9KUy4ir2IR9N1Udb40Ebm8TWkXLUI/7GJOQFeZgFLZOV/oouB3RBea/65kP8lwTvtrL6xl5o3VFM2m4toGdABaAnhH",
    	"RGbV8Xrp/xb3dX4tHIAgCMIBCGixTMBcwE1ueIwP4z9oTT9ASsCr2ETgRhhjzwCLJAO9p0Z/La0g3SD9sxvWP6iUBegiE3BONzUB",
    	"3XUHqhT5P7Yb439aWavPQ7qQ/QAkmc9G2ByCY/w5hWoKb5Oz151D1Q1LAy80yElcFmuhOqmn2YQgCIJwAAL6cNLqCDcSoogtaEkH",
    	"wL8+CSyR9OR1FgK/AoxQ1YWrLSrOBj9pen9VXU5Vt1LVsV29jhvGBRF5AzgV+LGqLuedjgqVBpbVWBNQjRNQPuRrUebIfjrr9nMG",
    	"c2Q/v+nM+M+i/yOAQz3ocHM2KKuryb1jfQ0Xyh2qWrICvj/a3aF5hsbIzpYDXnSHLO6hQRCEAxDUbcxoHzgBpT7SbgdBo46lhzFZ",
    	"27x1tHhUl6RMw9qBLtfda5VH+91gXR+rrfm0G5wzqogSJ6fld5hG/bf+s1QydHvYHagzJyBdd6aVGf+dDfkaUxb5/00XkX+ANjfc",
    	"fwF8Avh1dxHz7O8zgJeBL6rqlqq6ct5y0x0tqUKzv5hf53pcAJw5MgWsRuShXq5hCIIgCAdggO6Hot+42wboTSV9piH+eePGGTTK",
    	"AXjJv/90gyQejwIrVjIWy2Q+KSL9CVXdDJuyK8CVInKJiNznXX6q6UJUEJFJwK+ALwM/9Ah5oZP/6aomoFonYIY/p1zzP7OKPv+H",
    	"dmf8p2FnqroesA9wnIg87L8vVbEus0TkDhE5F7gb0/Fvq6pfUNV53fHSLrIC6eeVgZdc/1/ooWQnDStbECsofjpOvyAIwgEI6iFp",
    	"akdjLQ3f8xtvYYA6OM9hvdtnx/EXNKIQWEQmuxOwaoMciqeA+VV1fK4/Ty0lPdo/UlXXVtXtgM9gxcPnisjNIvJ+rZp1l/y0ichV",
    	"wHHAkaq6Zvp9J//TVU3Ah1U6ARP9/VKrz+ldRP7PrKLVZz41t6iq82ONBm7xz1SoJeuYOVsvisgVwKVYDdPXVPW7qvop3y8fDRvL",
    	"HIEUsf8UVgzdiADGiu4gPV3WySkIgqClaI8l6POI+AdY5PLbmGRgKzdA3vQbdHEAGP+zsMj/9tgkzjXdEXjSDYuQBgX1OpeP+HFF",
    	"d51lqnAo3lXVd4CVVfW2bPgTPsV2AtYH/lXg3yLyVpnBmiLTtR7TqfvPYcDqwBmqurGIvOjOQbGrTICqgrUUPReb8/Egc3r8lzsB",
    	"x7vh/zpW9LyjG7Zd9flfs1rj37+OwOoaCnhGo9YIfLbu4lH4D4Fbfb8sDawEfFZVnwMeEZGJ+TZgkqYhwGM9KeyuwKqu/5+WHMI4",
    	"BYMgiAxAQA1R/9l+c90U2BeTHRyP6WRPwdpyTuukY0crHV8d/jgK+KpHHp/2z7ypr8HsFv+cAX0uA7oHWEhVF6tjIjCuuy8A9wKf",
    	"dYNxiKquoqrbAOu60Xy+iFwnIm/lWvQUia5nIJnLhnbBps2erqojepgJWKWLTMCefu6tCezcReR/bGb8H1KF8S9Zd6bDga8AO4vI",
    	"K9VKfzpbm6zAOhVcPyMil2AzTIYC31TVb6nqUr4fSr6/nheRGfUU7Pr6D/Hsyj1x/wyCgMgABDVG/QVrITc/Vmy3FJYivxeLlG8J",
    	"nI8N8NkFeB8b2FNsYeP/aOBL2OThf2NRxuewjMCngLOwzMBoN1Iiqhb0RLYz3Y3eV7LMQC1FnpJFnO/Fik+/5effJOBWEXmlk2h/",
    	"o2RNaTbAm6q6EXAt8DdV3VpEpteYCTgH2BYrkh7PnExAwc/BX2NZxqldRP6r6vaTyX5KQFFVD/Xz+1sicntn291DJ0nL9tm72FyB",
    	"NmB5YE1VXQuTVH4yGzpGTyYPZ/+zuAdm7o2sZRAERAYgqFGqMBnrhf0b/93BWIHbcCxd/6I7ASP85js3rZcJqGT87whch3VqGeGf",
    	"+WB/7m98TSYPwPqHoPl1AAURmYFJXtavxTir0MKzoKorABv7sbg48A8RucKj2B8rAm6SBCRlL+bCsmWrABer6qIeiW6vMhOwICYH",
    	"msDHC4NLmCzmQ6zLTnea/0OqLPhNtREnALu7U/ZOs7rlVMgKFEXkMRE5H7gRk1aOBVZU1UWyrECtA8bS89b3QMWLqe4gzsAgCMIB",
    	"COhG8jPd13sn4HtYZO84LMI/xg2WDr9hvZQ5AX9pMSeg3Pj/shv/12PRsw43QMb4Zz/O1+J7vjaFLoYVBUFXBtpNwNKqOqq7eQAV",
    	"WnjOo6pfwLTzy2M1BWdjEXJV1bbcUWjWB/EoflFV1/Hz5zeYdG4F4GpVXTX1n69iTsAWfLxFaLkcqB0YlhWydlbw22Wf/xTdV9WF",
    	"gL8B38eymz8DjlXVdXyb25vlBJYZ9gURedM/3z/daP+Cqm6tqqur6vAaB4yl9VkDuEtEOuLeGQRBOABBNZKfiVgk8UBM8nIMcJnf",
    	"fIfycalC7gRsgckPkhMw1W9q4vuu3oc08LUKbkCUG/87lBn/iaJ/9mG+Fsf42hzoazUx274gqMZAu8+Pq9W6u75lBuPSqvpNYBOs",
    	"FuUyb+H5goi85sfhho2Qr1Rh/Ke2mev40Kz9ReQeEXkKy6K9BVyvqjunaLY7JlLlnIAJFZwA7Sbyf2AXxn+bG99FVd3AHbAVgK+K",
    	"yL9E5F5gf+DQzAlo64WsUMmzOAsBd4jIwyJyDnAblhXZSlU3VNX5u3PoktPn3YwW888Y8p8gCMIBCLpc21TouxGwH9Yq8GDgWWxw",
    	"UWd6986cgPn8Bj4DywjU+5jpj0a81nTmSHi6M/4pM0DG+Zoc7Gu0n6/Z9GgXGtQgA5qODWj6emdGWirYVdV1VXVHrKvL08A5InKb",
    	"iEz0KHIyVK8CPqeqIz0T0BSHtCzyfyg2MOsOVW13Q/s54BtuyP9RVc9U1cVd9qLljkAXcwLKMwGV+vx3KvtJEf+sMHaUqv4Ga8/5",
    	"DPAlEbnVt6ddRO7wWoPkBBSblQko2+dfBW7ydWhzyc4rIvJP4GK/Zn3FB4yt3cV+lez1PsBkTYT8JwgCogg46CTqP8UN3+2xqaJn",
    	"A7djEe8RVRQoljsBFwF/Ag7BioULdUahJHud9gZFtNr9827I/8p+uqLoa9KBFew9AWyDRRPPxmYjRIFwUI0M6AbgAFWdO/XjzyPX",
    	"mSE7Arihk6Lej1pPegvON4AviMhV6TlNjvwn47/N5SYpEj0F+Kmq/gc4AthAVY8BzvQJxrhxrp4h+CgT4IXBF3phcN4iNE0BHpcN",
    	"+UrGfzuQHIyCF9wW07VLVTfFMnafAE4ADsvmGRSzz3aHqiYnIP9sxQavYyGL/o8F7nDD/iO5j3+GKcCdwJ2quhywWBe1HMnQ3wCT",
    	"/5Sase1BEAThADAgCn2nYX28d8LS9ocArzFH619t9Cg5AS+6Yb0f1j5zQp0DaEpuUKdI2A7usBTqiLq1Y9H7d4AfYt1+5sMi+NVu",
    	"Uxumub4V6xK0M3CQGyb3Y5mQthi+E3QjA5oIrAdc3lk3IBG5Lm8X2okURPzY/hewi6reCExvZP93j5JXMv7bk/GfyVqSAXueqt6C",
    	"yWsOAXZV1T8Bl4jI+7lj4bMFhroTIFiHseQEPILJ8MYyp9vPoZnxr0BBVfPi2WGYHOmnwGexAV+7ich/8wFgZe0z2ztxAj72GRsc",
    	"/b8lm/xbyjsI5R2fXF71VDcOxbJY17Z/hfwnCIJwAAI6KfRt95vrBn7DuML/PraHrTxL/ppD3bC5Fmub2daAG2WKZt5XZ6eO1Fpw",
    	"IiYfWJCPdxap5XXU1+odbHbApsCPMO3t3zH504i4CQcVZEBtIjJTVe8CNlHVKzpzFqtp4ZmMbs8CvAl8UUSubFQWoJrIf6UWmP73",
    	"V4EfqOopbowfCfxSVc9zx+fBzBBPRvhFvu3nY8W6W2BdgM7Bphkf4Zr//zHMVfWTWE//nYBlsAj65iJybaXsSYWahKZmAsqi/+OA",
    	"2zvr1NNJK9FSF1mlTYBXReSl6P4TBEE4AEG55GcSsASwGybzOQ4b7jXG/17s4WvP9tfYFfgvFqkb0gD5TxoCND9wpRvsjZAUvQT8",
    	"EtP03+7bXutnL/oaKpaleALLBnwKmyz6UrauQVCeBbgEa+O5sog8WMnIrMWIcyPxEmAPVb0TeL/eLEC1kf8uhlIlw/VBYCdVXc2v",
    	"ETsAPwYeU9UbgDuAR70rDiJygaq+7+fVae5ofwbYS0SOywz28Zh0cS1M0reGv/0tWHHyv2vprd8LmYAkU/oG8C/X/nfrqHU2sdn3",
    	"b1FVx3kw54SyLG8QBEE4AAxuyU8HXlAGfMeN9HMyXW2xDsM6GdW7YxKdi7BuQO0NMNZHuNHf7q85rAFRzQLwuBtL27kT8H4PHZZk",
    	"UIwDnsSkQNsBB2CZgOt97aNAOMizAOL9+h8BvoVp3bUBBcZv+Gt+V0ROricLUGvkvyvDNWtn+l/gh6q6ICbR+RqwNZYdmKyqr/r5",
    	"+B4m/fm7OwufxLJrr6nqsZgEb3lg0azz2MPYVN9/u2Qm/xzFap2pZmUCsuj/l4AOEbmnAZH6ZOh/Bcs63p4cmTjTgiAIByAi/zMw",
    	"XfrP/EZ6NqZfH0n903sLbvRvCKyEFf3NzIpl6932Yia5KdbpqJBF7kcBV2NDeHbFZDxa52umtfwz8HmsQHglrCh6WmQCgvy8UdUS",
    	"JoP5jbd6fLvOiH3SjV8O7KuqK4rIoz2cKptH/g+pJfLfTTvT5Ai86QGIczx6vSLWFvUz2NTx1YHNsczim/4yS2AR7nexzOBz7mDf",
    	"Czzm7VDzbEgaulXswfaWZwIOUdUDe7oGvj2qqnMD/wec1KDjqJRlFG50aVkU/wZBEA7AII/6ixvjnwLWdkfgIL+h1lro29l7zMT6",
    	"Tm+Bpeufo+d1BH3RWvYMrK3n17EWgWPq2PaSv+4YrJf3M9iwoUOw4uBZ2X4JBncWIMlj7gJeAb7rjqL01BHN24yq6sXAlqp6GDCz",
    	"FseiEZH/KhyBNNdDRWQiJgG6I9uGoVhL0LFYlmAtrJh4BvCqd/0pVjCyc41/sc5tzTMBB9aZCRCP/m8L3O3Zn0I90f8so7AeMB7L",
    	"lhDNB4IgiDkADOpC3ylY+7wp2MCqO7Ho/HtuoJYaEEkvucHyPUz/fj3WtafYIjrsYdj0zbOwIt7lsUh9oc7C5TRB+D3gt+4MrIn1",
    	"556ZOQLBIL+uuUF9NvB1VZ0nl8vUMVyqICKPujO+uRv+UmOf/7UraP6LDZ6KW0wFzN4Dvy3LEMzyfviPYfMPpovI4yLyvP+tmOYg",
    	"lE0/Ljay+DXPBGRzAtauZU5AmaE+BrimgQXaBayV8TWeQWprVOenIAiCcABoKblP6nKzPLAVpm2f143PaVTX27/afTIV+Damwa23",
    	"409fOQGjsCjsXe7IjMKkS/VG6TswSdAMbOjTOHfGvoZlZCZGNiCyAB61vsUd0S1rMdarkAL9DVhaVT+bHIMaIv+HNTLyX6UzkDsE",
    	"oqpDfJuHuWQqPSRp5/P/a+L2fZQJcCfgsGonBmfG/8JYl56zRGRWd52dqszSlIB1gYWBv6VZAnFmBUEQDsDg7O0/GZtu+xtMWrC/",
    	"G7eHYkV3HzTAUE/G/2f8vc5wR2NoC7a9VKzI+DxMb7wDFqWXBsjWJmKtCH+PdV86EJMvHOTrliYSx/E9uLMAJeCvzMkClOqZ5JsM",
    	"SxGZ6a/7Ha8x6PR1u5rw29t6cncI1AdjfZSpdIO/lP29t521nkwMVncSdgGuFpFXU7aiQdr/HbFuQu+6zCii/0EQhAPA4JL8TMUi",
    	"Zb/Aik/PxjTFU4BjgcvcAP0i8GEdTkBq+Tm333yuxfrzj2rR6FMaDjYDaze4KlakV8/AsTY37j8JHIP1MN/Xjf9TsGzJNr6vhvm+",
    	"a4vDmMGcBbgVG8aXsgCFBnQaKojI88B1wPfcUJVyJ6CZmv98iFmfnuQN2IYKmYBDu8oEZHKc7YA3ReSmenX/WVZBgXWw6P/5qcg4",
    	"zqggCMIBGFzr8iGwMqbxnxdrQZn0+MP8cQzecaQBTsAsbNDOe+5YjGrx1HMJk+s8hxUyb421F5zZg2Ov3Ph/BdgHk1+N8bW63vfR",
    	"vL7PVvb9Ecf64M0CFLFo/WaqulAW4aUB9QDXYZ1ztnfjs9Cbkf/+EJVu1DZUmwlIRcKqugHW1ejsRhjpyZHxSce7Af8UkXf8GAoH",
    	"IAiCcAAYHFH/GZjWfHtgL6yLxkHM6fJTYk5nmhENcAKS9Ocr2PCdv/j7D4TodWoN+m+s6HBXz3aU6jD+X3Xjf7o7YR1ZgfCbvq/u",
    	"8H23vf99RmQDGIxZgAJWC/AU8IMGGnOpHuB0YH5V/aa/X1uzI//+5kNUdQx9nwEYW23Rbr2ZAHe6ij707KvAH1yO1QhHJGUQNsE6",
    	"//w1tP9BEIQDMPgKfRdxY34dNzjPw+Qsw8sKfTUbqtVTJ6DgxumSWMvC8zFpy/ABdvNpw2oa5gc2o/quQF0Z/+VrVMyGm53nz1/H",
    	"98kiUSA8eAeEYTMk1lXVVaop3K2hHqCIyc9W9aLgYhb5PwQ4oJGR/2y7V/bzqE+kQNl7fh2rWaLeNa2QCTjA5wSskxUyL4INXDxT",
    	"RN5rhO4/GfqqOheWgT1DRCaH9j8IgnAABs9E36lYEenBWGp/f2wK5tguotb1OAFpIFc7lnZ+CLiZ1pf+VFqjoVhB81+BjbFBXlO7",
    	"OQZT29XOIv/FLlqojvV9t7/vy4N9306NCcKDyvhPcp0ngGuAnyVdeb2Gc1YP8IE7GFur6oqquhY2OfdAEbmzSd1+lgUeza4jfcUd",
    	"fi7TKK18lgm40+urDlfVtVV1Piyrd4mIPNkI3X8W/VdstshbwOUNfO0gCIJwAOjfhb4jfKLvtlj0+AQsSj2qiim5uRNwrDsB1RQG",
    	"ixuz38XqCs4GhgzQdU6tQe/BCjN3xlp4zu7EgEmR/09UEfmvtD+S9Gia78vzfN/+zPdTFAgPHpJc52RgPuDb5Zr9BjgYb/pxtjmw",
    	"B/DLRmv+U4tOVZ3fz51H0+/6Iqvi7/0SMFtVl0kOUQPlW0kO9Cs3zn8AXCwi9zXKQM9kRSthsqITwvAPgiAcgMHx2SdhEaxU6Hsg",
    	"1oFnNBaZL9UQ5RY3To8BrqDrTEDS/a/uz/mLb8uQAdx1IhUFX4DJnrbBCp+lAZH/zt6v3ffltb5vU4HwSr7e4QgzKCRAIiKTgD8C",
    	"u6vqYlmNQCPkgwALYoWpz/nxS4PP5fQ+qwNPe1ahL6P/6b0fAtZoUuYQrx16Hst6FBuV9cgKf4cC+wFXisgjEf0PgiAcAAZ01H8m",
    	"JgXZFtgbm+h7EPA6Fl3ryUTfSnKgSpkAccN3Hkxz+m/gQTeOS4Ng7We5w7MasIEb4m2+fvVE/ruaIDzO9+1Bvq/39n3f4cdCZAMG",
    	"hxToGuBerH1s3a0sy7r9HIVJgc4Adks1Ad0NtarxMwxxJ+OBJjgYNW+Pf/sYMJeqjutqJkJPBnKp6qKYjO864ETgqCrnBNRS+Ps9",
    	"D7ycFG0/gyAIB2BgF/pOwqJ1B2FFosdhPeSHVCj0pU4n4IpOnIAi1qHmfeDvmFxlMNx4UhbgGeASYEtgCTfwh3bT7aee/ZIKhIf4",
    	"vj7O9/1BfixMigJhBosU6Bhsku8W9UiBKnT72V9E7hKRFzE50MaqummaSVCno5G2cQVgooi87xIc7eMFLXgnnpexzERd0XlfpyTL",
    	"WQOT/ZwvIneKyN3uDBxa7cTgKqQ/KwNbAEeKyDSi8DcIgnAABqTxn0/0PRQrDt0XKxYdnxmojUhdlzsBSQ40iTnFxp/GooXijkFy",
    	"UHrrIdlx0JsPxYp0/w08i7UGbXMHaekGRf47cz7wff2w7/t3/Vj4MibbiAnCA18K9C7wW+CHqrpCT6RAXfT5T+0qX8QmVa+iqtvm",
    	"RcN1ymEmYHU09BNnNW3XPcAn65HPJIfGI/9fxLr9nCMi96pqoZMWoTVnAlKUX1XHYp2aLhSR+0P6EwTBYKKdwWP8d7ghuQem/z4X",
    	"Gxw1HItIF2n8jTF3AsCizR3YEKvNgDOBJ7D+9VN68Yaeio9nu1E8tYpC52ZswyzgJKxDzyaYNONYLJrYqMg/nWQDRvr7Hw9siMmB",
    	"VsEyAzMjEzCgpUBtPj12FeAwVd0BmFJtRN2N/876/BezCPMHqnoksDuwt6r+JWtdWaoxWp1aYI4Enuur4t8uioHfUdXpWIbi0To+",
    	"Y7ufi0sCx4rIu/lrJSdAVZMTkA9Y66jS+E/R/19jXX9O9kxCGP9BEIQDMIAM/xT5H4NFewTrL/0qVhyqTbzwlzsBbcCemPzldUz+",
    	"s1YfSH/Ejf/53aBY1Y8F7YMM1DQserg21h70JSwyP70Bciy6yQa0+TFwPfAk8BOsfeOMbBBbOAIDjzQH4I8eDPiViOznRmCxBuP/",
    	"kErGf+ZoiIjMBv6oqpsBe6nqhSLyYG701rDdawCPZ5kE7UfXWcXqmFb19qRaSyGur9fCwC5ulB8pIjPL1yjvDuQG/CGqemANTkAy",
    	"/rfBsinbJ4lWSH+CIAgHgAHV3lPd2AfrJHEqpjUf3UsRn9wJOArLAiznDsnn/e/ay4Zm0uHfCbwN/MIN7kIfyAcKWCT+AywLciQm",
    	"kxrdROM/f3/193ob6wSyLbAuJk2a5Y8xER0cWFIgN/g63Ig8S1W3FpG/lRvy3Wj+Kxr/5e/j31+uqs9iswKWBf6RSY+0K+PTjePh",
    	"wKLAjWUFuP0iq+LfPgmsp6rzeuS+S6O6LLK/PrAR8G8RuTFve9pVi1BVPbAsE9DV/kvG/+pYVmY/EXkrpD9BEIQDMLCi/hP9hrkH",
    	"FlGaAKwJ/APTmg/t5W2ahk3MXBDrSf9+1vmmLyhiLTGHuwPQ1g8GsX0d+AbW7aPUB+fCTKwgeVlMmvUNLFPzqjsBGh1CBlxXoNfc",
    	"CThGVZ8XkbsrGZHVyH66mhjs7/WYqh7lTuYBqnq+iDzdVTYg+/0E4B0RmdwfDVbfpg5VfR4rBr42ywxU/Ey+D+bx9RgNnCQiL1Xp",
    	"FBVrkQNlEqOFsTbAZ4rIbd3tvyAIgnAAaKmJvtOAL2EtNp8Ejga2cunPHzGpx/s0R/vfmdZ9LqzY9XbgYje8+8qgTNKbtTEZ0A1Y",
    	"hqLUh/tthjtqB2ESght6KfKejpkON+y2dwftWGAHP3bOwNoQjqxxNkTQGvUAd6nqn4AjVXUHEXm5gu68ZuO/E4djEvBnVV0X2E5V",
    	"nwIuFZGpnTgC6fqwCnB1X7f+rKIY+G5gG1Ud5hIeyZ0gN+yTBOsrWLbtPqwHf0ctzk03TkBejyFZC9XjgLtF5IyUEYgzIQiCcABo",
    	"ecnPFCyS9Avgc8A5ftMc4oZ/CWsj94dedgJKWMr5XeBCdwb6Mvovvu+H+texWLFtXxoWY7GBP+cDOwIvYMXSw5tocOfG/yE+mOxc",
    	"rAahiEm2vor1CZ8AnJ4dY2E4DAwnIBmR56vqUsDvVfWHIvKGG6nSWbefWo3HvEe+iNyuqo9gbXB/par/Bm7PnI5C9j9LAUUReaW/",
    	"atUzWdVEVX0f63D2XyC1P9Xss62EFf0XgVN9mjA9KWzuzgnwa4f4sK+jManjEdHvPwgCog3ogPkMH2IFfccAi2N67quwyPYQbBDU",
    	"nzz9+1l3AubGIuHNkr+0YXr2rwPLYEOCUpvJot+c+upRzDIQfb0tJawoeTTwT6xF5+6+TqUm1UdUMv7PB37p7zfSnY+r/Fha3I+t",
    	"lfxYiwnCDKii4DYROcKd0BM8WqyNMv5zQzkV8YrIRBE5xQMVawH7q+p6WRRcs8m/j/Wj1p/d8V9g5dzx8c+8kqr+HGvveZOIHJVJ",
    	"fuipY5M7AeUtQoE2X8v9MUnoT31uAVH0GwRBOAC0dNR/hhuP22ISn3uBX2HdZMZmXX7UnYA/9pITUMCKkD+d+llj7S1HhISkS4Zi",
    	"7VHHAVvTnPaoyQGrZPy3ucNYzOYVvOTH1L1+jG3rx9yMmCDMQJkPkKLzh2JR4t8BBZfqHNYI479SNsCj3k+JyFHAvzBZ3v6q+nks",
    	"Kj4cmA94pJ91/uksC1DAmi0MVdX5/HNOUNVfAN925/4wEbmrp1H/GpyAz7us6Gd+vd8nq6EI4z8IAkIC1LqFvpOAxYAfYsW1x2Ia",
    	"1FFuaBcraFTHY0WmYJHdZsiBJJs8uxvW5vJGNyZDOkKXOuKhwHvAaZiU6xEsojiqQY5TZ5H/fd2YL9f4F7Nj6TTfnt2xTMCfMZlS",
    	"FAgPnM5AU1T1p5hW/Hd+vWio8V+hQDgNwLofuN+71HzZjdapwOupRqBsKrD2B0PWHSdJhb3uTD0CbKmqJazO6DbgVhGZVVYIrE2Q",
    	"c92hqgcBu6vqBlhr0p+KyHPR8ScIgqB1MwDJgJsCfAHTaU/BBkfdg0WOC50Yi1qWCTi8SZkA8Rv3dlg0+Wz6XmPfKhQxKdD9wDXu",
    	"QI3HIu7SxMh/oYsC35L/fZwfY/v4MXeUH4NT/DVDEtT6TkC7F+qeC2wATHS9ftM042VFsojI/SJyJDafYhFgNVXdTVU/7dtXymQ1",
    	"4lNyC6m+oDcM/vSemawp6fuXUtWt/bxYApMuHSYi14vIrLy2gebJudpF5FbgKSxbd4aIPJXWLo70IAiC1ssApN7+o7Co/+ewji1X",
    	"uoFdTYS9PBMgNDYTUHCDcF2sz/9vsUzFqJD+1FQ0PQK4CJNQ7YpFZNubpPlvq6K7T6qVGAtMxmRkmwDfxzq0nJ4dm5HlaWEH1A3p",
    	"R4GfAZur6p+Bn9Tapaan/fSzNpbvY+1ob8BqBDbFpDXPAQ8AL3pmQMuj8eXXu1oj7Zkz8bHXSjUM6XW9VmJxrEj+Ux7weA74G1YH",
    	"8L6IzPYJv8VmGuBZgXSS/awC7A3c4o5HnJdBEAQt5gBIVug7wQ31aVhh19NYZFZruMDnTsAfaZwcKLX8nB+baHk5pnkN6U/P6ztO",
    	"wnTZX8IyAj1Zy+40/7W09iz684cAlwGPY7MmjvXjJ+1vIuNDq9YDgMnQrlfVe4HfA6er6q+8O1Cze8en114HeExE3gQudSN2OWBF",
    	"4GvAKFV9A9PcPw+8Ue4QdGLYF1T1o+GDlSRF2Tpo2f8PARZ2o39prLC2hEnh/u3bO92fW/Lz9mE3/rXJcwhK3u3nAGzmyp4i8mQc",
    	"1UEQBK3pACRDUIHNgS2wnuxn+Y1yfA+N63InQBvUIrSIyVZecwMxIv/UlQV4EcvybIul9F+psZC63sh/VxOEx/v2/RKbGfAbrM3r",
    	"5W5cDY/d2Jq4odzmbS1/jMkFT1TVn/jwsKY4ASmK7QOyxgKP5hp7LCPwhD93UTfCl8akjG2q+iHwDvCmX8PeBKaLyMTMsJ/t/z87",
    	"65JTvh2j/No1H9a2eCEPbKQWxu9irXpvB17IB29lMp8XVXW2qi7p3zelhWlm/A/DWn0u6hmbZ7LMQzjjQRAELeIAiBtvk4EFgB9h",
    	"mtLfYwVlo7GC0WIDhtc0Qg6UpD+b+Q15/6yFZdx86HEkdBQ2VXQCVnx7cNZKVfvA+KdCgXAJOAXLBuyGSR/+hA02G98irRuD/80E",
    	"JMnPZOAnqnog8FdV3V9E/pP6zDfYuEzXizVc4tNRNpSskLXWfBWbUn2zb8t8bvym6PxYPz5R1Y6scUIKqCwAvKaqu/h7D8FqodTP",
    	"nSGYrG068DbwoL/fWyIyo9wIz7IIpeznxzCp5ovNuBYmR0xVFwKO923d0bv9tJVPBA6CIAj6twMgblRNxrT03weexfScb5W192zU",
    	"BMt65EAFv/Esg2UpTvMMwJiQ/tCo1qCnYfUU38WyP2O6MSaabfyTZSrEj8nbgWeAH2CSoFOAu5o4yyDonWnBKQJ/iKruCByjqieK",
    	"yMWdTO+t9/3agU9gNTAfk+Hk75Pr/T0b8aY/7sueMwLLRM3nx+E8/khzN4ZhWTVxx+A1Pz8+AKaIyLSuOv9kdQGlTq6rDwOfUdUx",
    	"bpQ3JAuQ7ZOiqn7Wz/H/AEeIyIyY8hsEQdBaDoCUdV35sTsAFwKXYhGpZujp65EDiRuZw93wuwe4OabFNnTfDMHqP04D9sQi7ff5",
    	"Gpf60PgvlwSN9e08BPgmVhuwBhaZnB2ZoJbuDpTkOX9V1Vex6b3LA8e4wVm3JChzJJZ34/u9rgzmvBi3QgFwMsyne3DiA//9s9nz",
    	"xwDrisi/qzG2KxQVa3czAURkpqq+hrXivLURWYB8UJqqbo/VW50jIqc32iELgiAg2oD2CrOzXvC/xbpK/Bq42A3wIU00qnNd94lU",
    	"PywsRc62xqJpZ7ozEMYeDa0HGI1F+K7zG/48nbQG7W3jnzJJ0BA/Vi8GDsSKNo/G5BYSmYDWdQLcqG0TkeuxrOTywBmquqxHoutt",
    	"xZlP/r2vh9tYyvvrp2FjWavQgqoOcYnOEFzmVOEh6bOUv24NEfz0vHuBT9U7yMy3qc2zJONV9Vi/7h4oIqdng9XC+A+CIGgRByDd",
    	"ND+JaUafw6K8P8cKzcb10qClWp2ANkz3vxbwf8DJmGa2PRyApjkB5wMTgZ2wjkvVdPvZtxeM/0rH0PPYMLOn/XcPxuTglncE0rCp",
    	"Z4GdsYLck1V1s6w3f1sdxb9LugP5ZCPkMslgzwz4ktctpOnokv+th4Z+d8PVXgdmAium3/Uw6q++/qsCf8UybjuLyC2+TzSKfYMg",
    	"CFosA+A3hYnAG1gR5fJuTPf2AK18WFhXTkCK/C+IRaSvBB7ym3dEoJqzX1J0/1SsKPirWJ1IWybFml3B+C/0kvFP+UAzEXnf3391",
    	"TIbxVObQBK3rBBREZKaIHIo1Jvixqh6lqvP53yUrhK0lCLIM8JAbsgMhW5Q+w5NYFoxaPldax9TlxzsynYDNRviBiLzeC21ZgyAI",
    	"wgFo1g3VI1G3+cV9Sazrz5/dwNNe3tZqnIAUbd7FnZa/Y4WpYdjR1CzASEzHfD6wFZY1Sl1NOvqJ8Y+/51uquqcbiMsC/xKRO0Oj",
    	"PHCKg31fXo4NqxsDnKWqG6eou6q2VRPxTseDiFwnInc2eVpur66Tf71bRK6r9nNlcp+0jqtg8srPA78UkT8mRyuM/yAIghbOAKSb",
    	"pYhcjRVQTvSb6olYJqDUj5yAebG2eN91w+40LApdaLGHZMdBqzzSPrkOeAQr0m7HJAb9xvgXkbeBnwLH+Hb8XESODeN/wNUFlHyf",
    	"vigiPwTOAfZU1T+o6tIiUkyyoDrrAxhEMxhyuc+8qrqfB4YeAHYQkXtSnUJIfoIgCAZAFyC/4LeLyL9VdXOsDd6u/uc9sJ7whV40",
    	"6NLNJTkBYN2BjgFOBzZ0h+ApLPo3pYXS8tMwuUzJHaxiC9UtJLnP77EBTVsBiwHbA+f2sfHfBryjqj/DWoG2Ab8QkRP82I6+5AMz",
    	"G1Bw7fz5qnqbX69OVtUrvUPN+6lvfRNmBwwkw7+UtUL9NrCdB1v2FJEHo8tPEATBAJ0D4INvkhOwBdYCtL84AX/0994Nm/w61Ldt",
    	"1xbU0w/FCqynAGen6aAtpi1Og8LGY9rp8/pD5L+C8X98GP8D3wnIBlO9Cuyrquv5teILqno+cLm35UyDs6Jotczw95+/gBX5jwPO",
    	"yuctpEFjccQFQRAMwEFgmRNwbSeZgJFuXPVVJmB+4NNYPcAnW1D3nzrqTPXPtiqWEWg1iUJyAt7EBnCdgGUGRvXBDIbOIv9h/A++",
    	"AuE0pOo2Vb0D2AIbEPhdVb04HIGPmj4UXCKVDP8vYhK+hbDp32eKyMSI+gdBEAyeScDlmYD+IAcqAJOAL2JTOv+AdbYo0JqdOWZg",
    	"3Zbm9s8yrIVbl47BirF3wCRBEfkP+rQ2wIdUJaP1fFW9AtjMHYHvuCNwlYhMzRwBBrozkD6nr0tyljYAts0M//1E5M0so1IM4z8I",
    	"gmCQOADdOAGKTQnuLSeg4AbzYljv739iRahjW9RoLmAR/+mY9Oc9Wnd4WQF4DZvBcKQbWf/AsjXFXjqHIvIfdCULKrih/zdVvQxr",
    	"crA5sJWqXg9cKSIvdWIkD9Ro/zxYDdWmwFzAv8sM/5QZiQ4/QRAEg80B6KIm4Hsexe6tTEDqCPQDTDd/ERY5p4W7Pw3JOgEN8Uer",
    	"Rh7nwoZunekOYhomN6LJx0VE/vvIoGylKHlqGepG8DTgPHcENgO+Amyiqvd5YOFeEZld7gy0UmYgSaD8kQqei/63FYCNscGJM4Gb",
    	"gL9XMPxLLejkEDUdQRCEA9C8moDeLgxuAz7EUtSLA7/MZD+terEvn6qsvTRpuVl0YDKg64CVsOzQ3m50FJr0ucL471uJTStuc14f",
    	"kDICFwCrYRmBXwHTVPVubGbEU7kh7MaxpHO1P61DcnAy412zvy0MfAmT+swHvIrJDm+rUAtRimMyCIIgHIBaCoOb4QQUsELZlbGW",
    	"dH/0m9e4PigyDbpnKPAXrE3rjsBJ7hg0+ubcVsH4/3m0+myKo1rMDSw3NEd4JL3cCB2SR8/7eX1AcgRKwH3Afao6H/BlYD3gi6r6",
    	"Djbr4mbgyfLPXO4QlK1Tw4qL8wLcbJZBivCrd/DJo/ztWJ3U54E1gEU8iHI3cI2IPFf2GVrG8FfVoSIyq8Lvh3m2Y3aFYzjmPwRB",
    	"EA5ACxUGpw4zI/21bwZuwXT/Yfz3T2NxCDZA7kTgQOAhNzpGN3CfdRb5D+O/sYzA2rvurapFX+cPgBWA1b2ItpBJ1wrALFX9nYhM",
    	"7e8yoeQIlGn+38Fa2Z6nqksC67oz8GVguqo+hg3Dehh4obNjrcxgT93SJDdI86FkFQaU5UZ+KZMw5ZFuLXvPRYAVsWzGBEwi+baf",
    	"fycCj+X7oxUj/m7k/1RVR5Wt6STg68BUVb3Rj9v0uRakdebDBEEQDkA4AdmwrD3deDyL1i2UHSyUfP8/CFyG1Ww8605BI2ocIvLf",
    	"e1KKN4Hjspa/k4FvAev7Pt0cqwWa7uf7CKzd5nDP2rVisXBeLPsi8CJwrqou7kb12sCW/rk/VNUXgaexQYQvAu+KyEw32D/tTsK0",
    	"coNdVdN0Yu1EvlJu3K8qIg9kDsXcmBxyOWB5YElM2jMTeAm4ErgfeLrM6G/LMgatKPWZ5deX+7GaozY//o7Fso/jMAni4R50UGBq",
    	"ynikafdxlgdBEA5Ac7sDSR0GX8GjNhtgUbgD3agY2YI9/xmEmYBRWJ3IBHcCDm/AsR6R/943inOpyPpu+B4B3ODOwQEi8g3/+wis",
    	"qFZb3PkpVnAGXgZeBq5S1aGYvGZZP74/D3zDj8epqjoJeAXYHbhdVc8EHs8K/l9NToD/j7pkJ0WzF8JaAs9yw/5rwO6qeoo7V/My",
    	"R1Y3ybfrX+6IPCMik8uch9zoL7a6c+rr9pSIPOWf73BsLsz33QH4E7CRiJwYZ3EQBOEA9J4T0IjuQAUskrUQNsXzAqyrzJgw/lvG",
    	"AUiFv3/A6gG+DlxaR+1GpSFfEfnvJb21qm4EnAb8BusaMxewH3Csql6HtZJM3awGUiakWK71d/35k/64wv8+DlgYi8ov4V9v9HVZ",
    	"H5PivIBlwoZl18V2X7Pzs8YG07FsypL+muOAO3xbngGux7INrwLvl2cPyouBB2Abz4KvIar6B1/fXdxhegP4KXCqqo4SkaNUdQjQ",
    	"EUXCQRCEA9D8FqHlcqBaMwHJyP8xFoG8zF8njH9aSgo0HItOnuHHxBOYdKTWLE5E/nvhVPZIcZurUvDo9yxV/SpwCvBrLPI/jxuj",
    	"w4GfY5mAi4Ht3XFvG6jzBCq02ExG9kQ37p8o06tfCyyDzfpYHWuTezM202Q08Blfz2uxjKdgDQ/28HNkkj9397xwt6tC5NxxGcBM",
    	"8sj/+thcmCnuNA3DJFC7AqepaklEjlHVdj+uNTvGC3HaB0HQ19EM+qJfcjO6A2Ea4Il+AT4Rk+1oDZ8zdf35FhZJ+5Pf3OJi3XoU",
    	"sazNtcC9wI/8Jl2soStHWwz5arqjpsBMl7rM8q9FEZmtqhtnkf9k/Hdk5/RIYC83/C/3/TpzoNdIpMh6XjugqgVVbfPHEBGZCeyT",
    	"tcc93o3VXwBFEblaRA4BfiYi/8JkQzu4o3WNXz8XAY4QkedUdUj2+oWsKPijbRkkUe4PsG5wX8Qi/1Oy60oRaxLxCpaN/r6q7iMi",
    	"Hf746BjP6lQiMxAEQd/cTxg4coF2dwa+jMmBxgGnU30mIBn/KwAHY/KRW7FIWWkAOn7TgM9hxXv/ZGAWOKdOTsPcgL8Paw06top9",
    	"Gn3+mzzIS1XHY5Keh92AL2SOwXLATn4u3o4VnnZ0cv2agtXprAd8VUSeyTvhDNI1bhORoqoeg0kZN8bkPb/Cugpd79+/AxyEzTl5",
    	"Apum/QQmmfsAq4MqZAO9BvNxO9KvlUM8oDALK/4tVQgcTMNqA/4E3IZJsvLje4If3xuLyGOD/XgNgoCBLwFS1WEenepP3YEES5OP",
    	"waQ/t2ItP0P33/r1AO2YlOEkTDf+mBuUY7qQKvSJ8e964eIgMASSMz6X/7wuFlEtZ7Yb/p057+m8HeEO/zT/ObDi3gJwGFYD81ss",
    	"A7AXsIp/vdGdqml+btzgTsKvgaWBNVO3oNCwf2S4T2FObcQbqR6AyhnIuf2e8y2sUJuy4YXv+doHQRAMTAcgRTdUdWVgS1U9QkQm",
    	"N7pXd5VOQGfGxEzgJ25A/AWTF8RNb2DctEdj0f+/Y91RnsMin8MrOHjtvV3wm8ni9sRaOl4+kCOC6XOJyAuquqmfax0VHISlgJP9",
    	"73/DOtB0ZFmsWf7cEzHp39+xqPWgl1aklpMiMlFVf4xJ4b4JXIIV824LfAeLUv/V17UdqwvYEThIRB5JmYS4jICIzPCi81WxyP5P",
    	"Mc1/Hkxo92NwVeB37oDdWCH41A5ME5FXyus8giAIBmIGYF4sWje9WePT3QkYUkMmoA2LEH8Z+CyWFp/h2xkXZQZUPcDFWJHjD4BD",
    	"Kxn/fVHw61FWwYYGPTzIjKpXuvjzc17cf5Eb9MkJ0Mz4Pxkr7v4BViswJA73j9a26Ab89ap6juv/7wHexaLTl/k5MMad4VnAL7EO",
    	"QydmQ8SCOcwDHODO1Kl+b3nF15Ay439/ETk3liwIAqIImCJW8NfR5Bvf7JQJoHJhcCnriz0da5u3CzaF8xmi3/9AlZ20YQV8n8RS",
    	"8lOyrjHt/aDgd3Zyjhk8OpVCF492Ebkf+C6WudnaDayOzPh/WUR2dsM/DNbOpUC/dAN/z+wYG4NNrW0H3seGjK0O/EhEpjQrSEPr",
    	"ZxTn9T7/p/ljMb+vTC43/r0DUKfHeCxnEASDxQEQysbQN7lF6BDvDrR5J04AbjTsgRW+XYHJRSLlPTBv3MOA1zCJ1+bY1M4pwFAR",
    	"eRtL6eeyn94u+B10HafSVNhOHknS919MrrK7OwOz3Ph/SUS2zRy4Dn+E4fq/6/uWOwFfweotJmZSq2lYu9DvAyeKyB0pgxArWLGu",
    	"SF2idxSWBTgdWABrIPEx49+7/3R6jMdyBkFAzAFobiagghzoJ25I7AosiqXHh/ualAZSh6RODM32LAvSPhD7p3dy854L64W+mh8D",
    	"e4vIm6q6JzY0LPr8989ZH/9V1S2xiOsWwGMisqNHUdXP3fHAL1Q19lnlYM9sbDbGL4BHsIj1EF+/n/t1YLqqHhh1FJ2yIDDVayyG",
    	"eJ9/wWoCCsChufEfyxUEQTgAfWtAVKoJmIVN+d0QOFxEXkxdWAbBfm9z52gGNqVyoqq2DxL5hPjnPBqL9m+hNpnnWL+BR6vP/kfR",
    	"I67/UdUUuf5eWQ3FO1j0dXQYrl22xL0N0/7v5OfATGAj4Et+Xbyfyq0tA1vDKcDz/nOH11gcraqLY3UB/3KnNNYvCIJwAPphJuAS",
    	"YCs3FgrATqq6M4NLFzwE62AxXVVPYo6uerDcyGdhhZCfw7IBBbJuPyED65ddbYZg9TlXZed0RyZXeSZWqqqT/7fA4dgsgGexFqCX",
    	"ishZsTo1F++nachXY3VFo/xYDX1/EAThAPTDTMCWwL5Y8dYGg3j/3+WG8PqDeA0eAN4EzgzZD60yOXi4yy60vKA4lqj7GiwsU/IN",
    	"rOblRf/dz31No5C6yja2Zc7p8OwYDYIgCAegH2YC2kTkKlV9DRuIczaDK/pN2cTKAlYUO5g7Az0pInf5sRHGPy2jaW8z9VZQ47oV",
    	"sYLgfwJrAz8RkVdVddggvhZSy5Tl/Brqx2CsWRAE4QC0QG/sgog8gEV/gyANqwvZDy2RAZjl+yr2Fz1qxQxwu6r+BljBW1rSjAnt",
    	"g2U9VXVqFE4HQRAOQGvoiQsMspaLQeeGZbTkawnSJO8lVXWTCtNVg9qyX08BT6vq1yOCTT0ZlRI2P6FjsN5TgyAIB6DVdJxhPARB",
    	"axirihVttwHrYb3sg/rXlYhc06hMwLsMskF+QRCEAxAEQdDUoksReVlVv4lNsJ0dK9MwByCM/8bcS6eIyCuVCoWDIAjCATAK2oPq",
    	"PZfuSEz5DAZqS8GQYnS7Ti/FKgRBEARB6zkAxXqKLcP4D+j/BcXiBr30oMg1ItvdFGvHKgSt0iI0CIIgHIA5LKSqP+5hpHNe4CQR",
    	"eSMyAUE/NPiHAz/2Y3x2jcd4CVgUmC9WNAysIAiCIBgIDkAy1B8BbgSG+++khv8vYFMrp8ZuC/qbfMe/7QCeBh7GBqzVeo7MxZxp",
    	"tuHcBkEQBEEQBEEQBEEQBEFAw9rA0RtSiQa8p4b0J2DgatTj+A6CIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiC",
    	"IAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiC",
    	"IAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiC",
    	"IAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAiCIAi65/8B3tUq9+0qM/IAAAAASUVORK5CYII=",
    })
    -- [[VLTH_MOTIFS_END]]

    -- [[VLTH_ATLAS_BEGIN]]
    local ATLAS_CELL_SIZE = 64
    local ATLAS_HASH = "79b3a5b688"
    local ATLAS_BASE64 = table.concat({
    	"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",
    	"ekLz/xLAcks6b3nL2xCXhzaZOsrl/+Ij/733X1nc1rvF/fnzlre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1v",
    	"ectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95QzcWdMiZmPKWt7zlLW95y1ve8oacBnToK/9FEan4",
    	"f+dtsSv0BAzRAirNUt3lFHl5y1vebM2AoSYDchmXt7wt5kKN5NIkl85LaC9+BeIwxAvhJBT7kayOy1ve8jb0nGRDUT7mhcDylrfF",
    	"XPkjOZbki7qNXdyqIfowqMUFDmWMvz6S2+nWN5QUXfOMw0keptvwWs/Y7HF5y1vehqy8HGXWTBkCa12piowrLo46QN7ytlh5NEju",
    	"zPe2nYa6J4BkQYVcUf8uJAhJu19xCBp/m5OcYd79DJKbDwUj0Ly/0STvMc94j1vMk7z8+tuowHGjk47LW97yNuQcQiX9PIvkLJIP",
    	"97J8tIq//r++J+MeIDnG6glD2RAw63vJbHkEJG9DXrg56/80khHJBbpFJM+w+wxBgV6s4uEZpvuNqiIwSr0sFE2UY0WSr6jgH9SN",
    	"+t2KvR4JMWP8MH2ud3QjyaOSxrg57qjAcYcNxbmRt7x5ClFhcVeETDR0gucge4XkCOco6FHFf0WSv9A1nyQHjPwnyStIru8ZAjLE",
    	"xnmhRn8Vc6KX9rV8Qe1MW4A4AbugmwCY7sbMEIKBFEWkDKCs360HYBUA2wLYTp/7YwDmAngTwGoknwTwNoBnAFwFYK6I3AsgckJE",
    	"RKIe7JKiiJRJfhPAigAGAPTrbwP63TdF5CxdNMo9PgSW1XfmZExU5zOVA8ctm4uMvA11MgirKPWojGvZeSAigyTHARgPYFDlQFnl",
    	"4/+JyP4uGtitibOO4EHfa5nkSgAOAvAdACsZuVbS9d69670BfJHk5QB+LiIzjOOjpxOF7ZgmuS6AjwDYUH9+DsCjInIfgMpQGf+9",
    	"QPRSaiPTSdOnGYLCMGQRzhqCi1qZ5AgAYwGsCeBAo/TaZj3/W+jnDgC+ree7GsDDAK4WkZndLPzrVIzpzYuC+W2otLI+V2QM3Xur",
    	"GLnuu3stO5L+Xe6yxV26lEEt6nElwa0X0eLAiqIKb5nkxgCOBzACwPkicvXixgxn+mIcgAs9J0AfgAqA/UgOisgB6h3vqnHiKf4V",
    	"kisC+K4q/07xr+gYp3H+ue8quj7uD+DrJC8AcIqIvGrgwT03N8y73QLAMQB2BbBEYL/pAM4VkSs0UsBelgMiUiG5LIABEXm7x/WW",
    	"5jP4s8ia7/SzmbCtNAGPmGAgIBX9e8dG+82FzLoldGzDsyRHkjyE5P1eKLdCsmy2SL+r6N/2N/eda6+T3LiXwsAB/P9H9b1H3vY2",
    	"yY/2eh5As2Pc5MfsaMaJC49P6AYIUC+Ep3sVNuCP+aGeDGnG+1iS8zwZOW5xgrwZmTFOn9+uCzRrgJMHF3bTWPehKySXILk/yRfM",
    	"Ox00a59rL3q5YKF9XiY5XqMIPTfHzTgf58GdygYCW/bW+fMNZKgnZZmOiZ9rDsvz3Ur0Usow3FMhuQKADZqEtTgL+UX1+nZFWMg9",
    	"my8AUrDsokaFjl6z0g2hY+OxIsmtAJwDYHMs9AYDMe+x6Lul+RvGqxpSsiqIw8HLAThZRD7dawqCiETaR48qFv4sfS7qPLxIfxvK",
    	"nj+mtE/H5r2Ou3UBrNxlt/gmgBki8k6KMqltCpTOD7dePCIirw1Vj5mb48bbbWWkALiA5AwRmT7UIwEBz7/vIX9D5X5k4EDjSKIb",
    	"IgHm/Thv7yEAvgJgPfNeiyYKCsSQzwsAnAhgDmKv+PcRw5xg1oUIceRgAoDvkjwXwE9FZAA9UD8oMM5p+oNmzY/M8xLAgSpnD8TC",
    	"yEivze3jARyKhQiHi0k+B+DmIT2njadzV7VwW20DxiNS7JJn+zLJm0lOVIaSujzSxtMxPuAd3bneZzQW5mi9h5tJfrlTFqbpl+Ek",
    	"zw94NBiw8kNtsMZvFZJ39DAbRFHf25YBL/dxftLYEIwA7FBHBGCHbosAmPH9VWUkGWR3tv+QPL6XaGVN325mPKYvkNxsiNbHcON8",
    	"jJGLFS9CWiH5BslNhzIzXBXPv5tf95NcleSvvfWh45EAy9SjlM5jST7hebgjL4JRJjnJJvqa862kesHL3jkqnrx5RK/V382JswHG",
    	"w7KJdie1itH5SHJ8r41/MyammyiHI3o5bUhH9oxiurY36CtNbmUzgdbuJPTDDOi9vEE73VAYSp0C71QzsZ2CdGI9g8NeS69t217t",
    	"njDmmcaaBTzyFH+7wM0ieRfJUzRMOobkNiQ/T/K2BCFRNmNhr15dFM0Y2img5J44FITDUDMAzH2dH1isummzc+bOXqFOVTk2jORM",
    	"vfd39fNJkksOpfogRjlYURU9H+ZSNvKOJP/lmNGGoCFUS/m/l+Ros/+F3WAE+BSdun7dneD0opmb15J8XwjG48GHfKYg2zdl3xDw",
    	"maS6bF4XST4eMIgG1RDaVSGf40m+auaBe9YBkmv2yvg383tthfVF3hz/B8n+IUtnbRbLqzxLziq79W4Vb6Jf1UnFL2DZLTCTdGI9",
    	"/L2mf/YJ0EDuW+v57CRXzz/NfZQ1iaZtk8UI8X09YcWAwPo7yb1DVJ8k1zW5AlFAyfKxsYUenx87dCvOPWMDYPs6DIDtu6VvzD19",
    	"z3uWZuRZ1lvFUAt3VF7Wq7QbBWgFXTCtMTPbKr9DpAhUQRWAvwdkJQPeYqcIjxxKRkCdyr979yWz9nbECDDKbNFT/KcEvPVlz+nl",
    	"lMDHNIK4ZELeQKhWwCQznyveNVy7yashUOh0joAX5YrMnK6QnENym8Axq6qCTO8ZT+6h/Cs3ro8IIBrceNh8SEb1zEvfxRNgaTR3",
    	"rl06uKi555tkFO/3CKE6qp26CWo9iufXYTxIFW+Iu5dJ7eof0x+bkXzLm7QVL0Kyd+D4JbQvtiI5N3Ccbzx8pdcnzlA3AIw3t0jy",
    	"xIABsIu+8z7HCW02990uoeiInnNYuxY2r27DrDohbN3SBpslFkg5GbLYwHzwo77T9Hx9Q4EX3Uv6te/IzY2Hqyi4U4dKMbwGlf+i",
    	"P67abQT459Lo7ZQqkUAGjAJ6RR/HJnHjB+bQ+lofgDUMgSnWEOgkBNC84zPMO3L3eoL+1m+KfS6h323ryYFI137psQjA3QEdZtB3",
    	"FmOoJAHrQKO++F9gYYJHpJ//AXCpl/SJKhSZBLAfgA94yaK/UPxc1IEEsUif80gA6wDYBnFCi01MKgI4RETm17o/ETmI5O/07ztr",
    	"eP5FRKglw89BTKtpr90P4C4AR+o9Rm1KiFwDwGQAS+k1i4a68U3Eia2H+hR/8SPLAqVJuw4x/V3Z8CJX9O8ntT9v6IWkJyzmFTx1",
    	"vL+r/y/wEtwLAD4uIlMSxqfjiP54ICl+gUu0a2Oyuxvj2yJO4rLj7lUAE7uEntTJxs8A2Nj0GwHsCeDmdlGWOlICVeDmav9Vk4Pu",
    	"vrYL0L3eoecc1IV1pIjM7u0pQtF1LfLWwkEA40TkHpIfArCjJ993BvA3AJ8AUCDZk5zwJPsMz/+FHv1lCcB9AHYVkdmWbEPXPkei",
    	"cABJABgXWH9TTQw2624f4to1X9O1FyZh1b1Ht35PQVy/5lAAH8WilMjU7y4m+TUAZ4jIVKMQOspzRzYgWgvgq+rcOwLAGJMoLOZz",
    	"DIAxJK8AcDGAO0RkoEOJ9E4Gfdx8VwQwH8CF+mxlI8Mr+m5vJ/kAgM20zwTAWjr353R57YeCEhl8FMBG3piA+fszJIfXoyN2E46r",
    	"4JVt9rclvFC5j2Uc08S1xySc63vGg1ztnoppl9Q2IetSFU/EPVrdtmD2l3rvxQ/hmdDxKFM+/D3eD2N1S5vGxAiS9yW8o/tIrl4l",
    	"1Ckkl1NvT1Io/Pckl+tGfGMeAUicF30KB7uG5DMezSlJPqsJ67fop93cd896oXOHhZ6sodUV2gGHMPPpJOOhdOP0i134DlY1uFM3",
    	"pm5tU185mbA8yYs0gfVhk69TqJEzdrPnMY0MKcLeeq439NzL91okwMyPEUpl7EMkTzLzx8rFQQ9Ke6itltuj+Q/1eP4LtSJMWUcC",
    	"zDq1vObUMAHaajH5eweoQGd6XuCyd/z11ar/BiIEYxT2E0JJ+HlAy3cih8a861u8d/OGMiWFIivumJu8YywUUHogsnWmd/92HXPR",
    	"oD26Hs3QaGfrYJvl8blbLGothT1kUFwV4AWeRXL5LJ+lnkTnGlCcI338ojn+faoA/lCVi5P07x1skpC5lhtYR1aDHrUrTGbu57SE",
    	"UPYsjQwEFypjUE4NHB+pkBiLHuFet/jQOjYX9gwZACe5cGgD55MuUm5GewtlVu3FdjDE1GDs+qSTUw3ItKy2Pv0cqXPHzqlpbTIA",
    	"HOvQZYH39dEEnn83bpYz9+36dw7JpTQ3yG+X9ZoS7OV+RQGo5JYW7qQ5Ea8mKLjjjLEgPQILFG8u+TrCvfUmOzdhBBRShPyWPUPg",
    	"Xb33cUZnKXhY/pGaD/VywBComHNP8gyBkmcI+MnH40g+qPcQeYZA2yHBCcr8zd57meUSu6sYALcEjukFA0B0fX8iAGf2Yc1/7Zac",
    	"nlKN0NdoAD8FsAZiiEko7O5CeNshDpVHJrQ7AOBYfXGD9YbtdUALgGMBfM7jjx8F4CqStxnISah9TO9tgog8lBZsQMM8YsKR/QD2",
    	"BbAgAG8qKsdxH4DdAXwLcYXb4Qmnn0/yFsQhvBs0XNrnhcYjvdYSAC5zIU+tEBi1geO2THJPAEdp6LrPhELfRhzC/bcr657AkXsM",
    	"4rC2Pd61PRz/tT5TpQfKvdd7jw7CEtr/nQbPhUDouCNVcXUO/A3AlvpOC16FY3hh81qQlkJCSDkCsCqAyZpM9Uwb4EChRadP5wE7",
    	"PT6NrC4G7lXaDOv4hsr8Ph0HJcSwiWMN/M9fN9Y364YbGw9r5cz99PuyOec3SN4pIhPdtdE7ld/XMeuYg8U9DuBRA3cqag2EXXUd",
    	"2MhAXSLEEAro80sP1EooKHz254hhMRWzbhcBPODBfiLfSLTP1ygcqAXoqLvm2uZei95vzwE4UEQeck5OrfpaNuvDXAATSJ4H4GDE",
    	"EOJ+sx741X9/irgarl/9t+KUTBEZ0Pc/VSG4a5s1uGhk5dpdWFuF6ME6MHVy/3/cjBfXZqi+t7qZ+9uSXEVEXuq6+WsgJ8sEaCZr",
    	"NZ/B4NRmLVBjgZ9aBSZST5tFcr20PeQmeXEpA81xEKDRxoO4hUcTlsSK5FuMd2vpbOcNGB24zlJ+iLANSZElkk95Vq67//2SYCwm",
    	"3P8hTfqteJRf1rvV3ytVS7X2wbbq1a+17ayfFwXoTS/z9qm1bevR5BUzeN+1vM/D9PObHlQhy+auMckkBte6T8mKzrTT1biNd3WU",
    	"yjrrPbs5K0+T54kd53l27XsKspuZ/v1pgBHNrRvf8s5lKfXG9UpisHnWkwNJkbcEZErBvFMLB7LPf6g5b6HLoU+jSL7jRfIjhYou",
    	"WasSdAJrWD2RgIsNZFCa9GJPSyA1iQxt7WlJlXobYPcZ9Kr/TnDsT/6aqjUDTib5UoJOVG5nBLDBCMCoGhGAm3stAhBgZrTv81ta",
    	"EdiXcYd3JeTXPMx2RviW66ChK3tKzdOKeSw0uQA7Q2SEnqvsXaOe+3nXW1BKGRbAOky3Eeb3Q8wLL3sCMInGzz7nIMlDzPlGmOsM",
    	"bzPlp1N2Dk7A/Z9aLTRvxtVvvAle9vCtXY2BN+98OZ3wz3eQ7eV1XUzWSdMIaGKx/KMHZ4oUxjFLMZyzWtjc8T5U7MWMn6keA6DU",
    	"LAVmLxsA1plC8uyA8j9oGMD6Q2uAMZweCNAobqX7DDNOqMGAEXB2L9CEmr6aHDD8rw4VczLyclQgJ6BicN7LditU0jiNlvSgEc7x",
    	"82+SGwe48AvmvY5qEA7kOyGbggwGFFKf0cWvV+OU9hVDhksCu8/1gVo31hCYqXkESxgY9cEkX/EMET8voZy1AyA3AN4jf4cbmJcb",
    	"4++QXJnk1kZuuXdzdzcY79WULRumK5jwDGtAHAoa6jhJROa5Ut8h+IR3bBQI9RX1HCcBuAwLGWKkSnjb/40Ans4ivOTgQCIyH8BZ",
    	"3jNeqKFJmrBnxYRFC1XCX0VzzNkkPyIiB4jIPHsdvXbUpkEeIQ7DHxtgeXoIwBmqEJUTYAoVkqsA+KLJkHfjayZihqdiN5f9Npn+",
    	"mwL4fybEGjUBCZDAu290fC6HOHS8J8lDROSSViExHuPUtwCMrANOsok3nucihi7MTZHl5joAn9S/CwCWI3kGYtiZVJlLcwFcnAXr",
    	"gob6RwP4CWK2iptF5NQ2MhV1FPpmZJyV+w7Wdx+AT+v/i8A4zBhbGcC6HvTrRQD/1O8W6DluRMwM4s7t1ppDSC6dJvNLxm1YYHzO",
    	"1r7wx1ZFx9BshQNNNuwoJe2LbQBcTXIv3a+rWNLMGv4OyWMB/EHfm4N9fhDANJJjROR+B2PTebWZQqDeR/ISAIe7ddG9YwMHKugY",
    	"qAD4to6jovbRqgB+S3IjAO+mJANKnr4TAVgJwHgA31aqy985Fh4LFfXYfT6lBClHAdjJnDPSbR0AkwAcquw+X0eYWcjCk/KGtkPc",
    	"HAR+JSzKDnWziLxM8g0AT+n7dL9vRPKjIvJoV60VCUwljbQF6vkuhrwaNeguE4/Rcy5o8F7cvX8iSy+JgUssYTz/LnoSBTwIj5G8",
    	"RD0GE/TvxxKKabnw9yFeMrV0wKLfUq3ainefu1Xz3htv6mEBT1alk/UdmohIraCsNDQlvssdKv4UeZ7RjVvxKiQwTjUDAZzlIlQp",
    	"9v+0FuqLvIeZq8UIgOPXX8YUdWKAkas4lCIACR7XgQDXddWkTnOOzwc84n/ykx4TvOD22hd2MxzIjIdfBsZS1eqgCX1QDvT36C6O",
    	"BBQD62Kw4jEW1paZ5c2rCVWIJUom4fZlj31sUNeshrzINTzSp3tJvWUvAlqzUm+A3Wes1ghggPOfNaoCv0vyLMMwNZhHANr+rH8N",
    	"yLL9zH5nBmBAZ3Yd6iHBAKgHp7y9fq5bjTlH/19KJ7k7djOSS4VCzIGKsfZaIXz1ZYEiHJkXxDEDYSOjEEaeYnST0niFoAMlj+LL",
    	"HusgTRt1aEK7MXFtYAGbbnIRpAZTzgxvTEUk7+2FKpemDy4K4JK7pfDT/a6gVouKimOceqcBQ8Q3AEYbg0IamXvOwDXjRqqE4mtt",
    	"7/jMXCkYADt7VMULTOl6B80Y1Q6FrF0GQA3Mtf37xjroHF3fnhNYFA/x9rEK8I1Vrtu1RoB5lv0DlI2zDJyzHiPg4QS8+5MG6lLq",
    	"YiPowgQI6H0KFfqYGcdlzwn2HgYkMyZHG1pqn2Xo503IoCSFdDYW4vAv8ZySIeXcr9Trs/nYfIElGVcLfixAHznoFQGz7EEf1ueb",
    	"lRsAHYH/rKIUzNbp/Ko6C90+HzUOQ7fPE+125jZbCMyFzJ4QkVvqzYoO/D0GwHcQQwY+4B32Hy0C8WstjsHAeWYihotUu/aW5p6l",
    	"HZnldgJr2LJooEoOJnOiiEzwFMr/3Z/CpKYCmKrejhMMU4TL7r+YcRntBe3KHnfwH41ufNgyO+jnn5Wx4z1QLyyaIb+zhi8jEzYT",
    	"xAWVEGAJ6bYiVxXF2+6h46lkxtg0xIWLCm1gMXCQmDURs67AMIRsAmAzEfl7ynCAQhW5kPS8tNAGB2lADCliAgRKALyrkAEHE2EI",
    	"IlEDToUmoVmNtjc9SF8RcWh+G4U2fEsZyIJzA73F4S4e7Kds1g/390TDvFItrF1R+fcJD/5TcQXA3LtTyF1Bi4DtFrh+UiEodhEE",
    	"y93HnQDewUIoUARgGcQF3G4zfRCCmhYV5vN1xHCgVUwfVBDDESeT/IyI3NWFRRMrBqoD7x1WAGyq/bMyFrJCFYys9RmQCqYg5SjE",
    	"MLFNvSJrRcQsgCemWCCTJFcQkVcA7E/yLAA/Ulnc5zGWETG0Zydl7DlDRKZZ9jYDgy2r3LsDcQHM9YxMLAQKSt0A4EiFEsElO+et",
    	"rc3J+zGImX4qBqL6N2XzKik08VGSDwHYwkC81kZcYO6WrpmvNYoV1cNVXgicayOvfLZN5qoEvKhTjLe7GCiSFdrcPZ1UjbUj4z7b",
    	"IyFBdoLxbNaCQPmeR/9cbS0iYZ5tX8/LEZGcT3KDagxLCQwY7n2/1qliJS0mxtuo2E0dvK+TvKT4yJRaL3UYAjTK67vNTEGnNxIS",
    	"fl8n+R8XOrdh8oQIQKcgQJYF6PyAV9d6rzbP0iubdQTAk+cX1umBL9Rxv+8j+abnNXuB5NJJHsI6IxAXhu69ixIFZwUKSt0W4n6v",
    	"4lldJQCJsrCgcd0YVfWiSFO9+64EElvpefTdPuPNOUcHmJJ8VrlC2l7sALvPFp6OUw547Onz/ZvjVyR5rtk3Sig8NsWLKJSMzG4n",
    	"C9j/isPWwaBUVx0A7dNpDUQNSqFaS+10jOg2LYA6+bSJYLu15PBAxPOyroLupVWt1JxnLy+kV07ATJc9/NQsU0mymNaC3SDrTSnB",
    	"2Ch5k9/iwHwmn9tckZd6lA+7rx7rMwj9NbAwl2rcazGjiqh31BIwZhxcFaDImtgjxb7cM+wYmBPHGKaLdhV/csbu1mlXFPaUlcNI",
    	"/khlwY4Gbuf+3pXkscrm4ReDG2WE5DCvImY9hsR63vjzDYB3SJ5Cche9n9D9/chjzJK0aUDxXiYcPz9mnjFoir1kAHhMNKnAb8w5",
    	"P1cN/58iDKnULTJE58JvEhw7h9RT4Mt7J1M8ZdE60/bqRtlqlKYVdE5bxd5X9F80LFG+ofNrxtWv76+h/PdlCWMJYPv9Sr1lD/Jq",
    	"oTtrklw6UCis4uV3hSoNi1eUtJ0sYIVqDGum724NVPUdGXL41TjmPUZD0vEpz9dqelWffq4boOj9r11zAlAhS4X7aiNUtR49d61C",
    	"oaWG9b80DABzjj0DwrmaB68cEOp71iPI0jQA6h1MHh3e+83LtdGN7ZsxPvRzey9KEuk13t8o/V0LSoB7vmsCCnxNbGVChTx3/Am+",
    	"J6WLFutSoILvzoFnOLFG7YNisx6opGPN+NipzihdqcHx1yhl5uSkRdJ46eZ6Y9lh5gc8Wj13jjFelVl/IX6jG2hAA1z49BQa1w5s",
    	"tTppOw2ArBJwAxVWrTesJhVwWonIHUwWXNdLUrVK6wFezlRSTkCfOd+FgbUzqsc508G+6NfPHwZ0AutE+Lg6Vu5LUPJfT8D8j2vV",
    	"+GsUk56Q1PtIgDrUPutrnmMklEPwgp6rPyGZuK0GgLneWiobvxlQdJ3s/JVX9yIy+y9h8rycw3MtRRXYPnjIRsa863xT72GtNHME",
    	"GqSLPbye5N56koXr0Ksl7WcqZSToIpJrIsZ3R+ZaDpf3KuLKwg/rbxsixs2u6GH+AGCiYqf+3Q66JEetqYnD2wL4B2IqQYsr3AbA",
    	"v0XkN6Zj10KMA4sMLvgpAHc6DDnqp0+r6Mu+E8AzWLS63HC91vOKy41I7oOF1Zor5l5HAvg4gNtF5OYW8wZGB757S/HZUoM2cxUA",
    	"7zeYRjE5JawG8O4Q1WcloYLv7HoqF7oKuV5Vy7oxfv6+OsYYeHdRwjsJVhSud/6Yd1qskUPjMLr9deQQWdo6qUJd5/apVeFV1HMy",
    	"y4z3pAqslYzyZahztaS45P8AuAIxhtlWPCWA80luJCIHdTtNqJGB6wD4HRal4KShBJ7oVSKvp48jVWa2Me9bEFcQvqFW7kaVSrCO",
    	"ktHlBGyGOA/jCBGZ1umKmwbHP5Pk6QB+bMaIy3+6QCFQ57qcEY8ymyISuerHym63scEd23E/r13VoJuoHD2gxs45BgNvcfNvIq4O",
    	"/A99/h1137Emb4CIaZAjk2tXBHCAzsW25t24uWzmwiSSv0OcG3AUYgpImzcVAVhet7LpAycbXwFwPoDzbFXgTuLE3TqkbHNTtP+h",
    	"eYnfDawVf9fv7Zo/nuT1ImIdOG48n444J6ZiznW/0sLavEqQ/DWAA3W/7yuT4EMp0WBb/e/fAP4TWGPcnP2qlydHAFcH+sI9//mI",
    	"qY3FjIUvAbi0mtzz6Lm/rXrgdB07ErgWEefZrtGQ/tdqBCAB8mHDlCfbYhkeBu7khGIeV9XyoqcRATD3vl+dUIXzzTE/DHjIL0qh",
    	"EvJFgeqRPwxgkGu1/Zq5F4P1u9ezXCskv1EjZB/yVNMUyVinS7G6O+o4+rzOg50UanKRx8z0njnheYU+rMev2kiITz9X1WM/HPgt",
    	"NEdd307Ve91Jf/+8PsuOaTMp1OMlC3in3Bi+1dDgXhoo8rRDjQhApuwQjcoTs/9mGgL2i1e55/59mvedtgfQeOVWMLCEwQDj1dnN",
    	"RiHVCx5ixOhv4FyhYmRMoF3evtNwGC9y8csE3HvFVIEfYyt9m/MsoblI/xd4L04OvEVy42q5WR1mAgpVjrZz5DshOFQg2hElVIcu",
    	"dYLJJrT2GXpSH+bjv3NLo/4Lv6BYNYa9NtIAu/H7N48ljibXqWhkyDIa5ah4eR1PKiPWChodtrCpivcMm/sU8SQ3N/s4lre/tTrH",
    	"zfn3byLPrKocq1Ew7G2Sa1ehTXZwr+WazM0jyf3r6p9WDAAzaT7qhfsdBm5cEsbKfD/OKJgWSvPROqnlmjIAvBf0ul57gbkXuw2Y",
    	"sPMn9bhTA6Gg41tIyHTPc3zgvK7Y0CdNCHwgcJ9ls9C+3igW2hMusz2hVWZcEKseA2CHgMB/w5U674YE4CaMv8FAgrcTfKNJXmH2",
    	"mafjUmrkS7hEqAmGVmxQzzXaUmM2Watjv5QrBjdjALh5czQW5f32w6I9ZQB4x6ziURIG4SlpVLDNwADwqWAXePP+TYdFbpRy05x7",
    	"v4Cz5NImoJJ2Luyt91bxsNYRyes7aQAkwJYqNWCwTkbeq46Hq3QOPJ6geFhign27Df4TUP7LCcr/gSH4hOm/S7waOwNpK/9p0VIG",
    	"qv+upPLkdU8hjkxewPo+HXIX1QFxfXKLeWdO19jJW0fd5/er0GbP8eo9VLx9r/LevXUoVrzciltSqIEjqv+9VkP/qwQIbBzE68wq",
    	"kGB3/xMD8u/wKse5ufMDz/CqdW9W/3tNn22R/Iu0BYQ737dMWM7ReV2uobl+B4kRkbJuFYcVF5GJAC43IRYX4vtWRvdcDwVq5G3d",
    	"2vz7ZIrUk4UABdbSwNCobqpjcDiAM7XfBryqjEFYTcL4/zWAvc0YHq5VIr/joAAJsJ9IaXLHGzhZQc/16zrHfxS47wF9pjNJDjcQ",
    	"M3SYQs21vqEwjlyoWkReArAr4sqnliq1hLi67WYAxur77vYKnuL9vQDAWwsfuSFYjdt3+wBV862NQlb02m7/t/TeJOHeu6lyctmb",
    	"x5F+Rw82NlrHyrcAfBnADojpISOPcrBiaGgPEJHLFAITdYvyr3NjHIALvcrR9OA7F+gcKnvwGgdL/CFiCHGfHt+HmGJ7osKLyt1U",
    	"CdnoNiUReUWpwA8w+pGDcFwgImNFZIYzrFU3Yg/IhYI/1/S5iyLyS8RQ8D7EUB+a8TsSMVySBt5jK4kfZPavpo9IWu9LZfSSZoxa",
    	"2FZos7qBhd5VaxMDz7GfQiMrVeTm5no9R38sNe7NVipeEkDJH09pK9ORTtLNDe6roC/1dLXOgoNavyvrPqfrMQVzns1T5PKtVrZ8",
    	"PuKy44IY21wKbH26XYAY5wYVSv5gXL2FOgT0zmHP/arB2F1g7id0r/163OEiMl+fkQ30iQB4G8ALAe73NZvgkXeDdinEpbO7Dqea",
    	"YPzV6jOXO7AeYkxf2eM3rwA4jOSwhDEc6W+Hmf3d+C/rOdfTaxRSvO9OLRzrONYeAFt2+ThoeN6KyCwA/6oy/5ft0vt3xuElRtGq",
    	"mHczGsCfSY5Tpa7U4PrQb963q58wgBjP2lDtBk+x/LPJUxKTpyAAftplyn/JU/4LZkGvePVrKnpMxRj2BeNccHkELwHYTRXhYrco",
    	"wg0q/06JryRg7EVE5gH4DIBHAMwG8HMAJ+o4LHepY4Buruh9vhaQd686wgl1jnaj4u/Wnce8dQYJMtzV8DjAGAEFo0OUzdimMeju",
    	"1bE8y3MyiHctu7491opO6/Q/AHP0Xp3+VKxzW0LH49VJeqpxvP0DwKPmXiPENZI2MvfhOydXAfA5Y+jD/F1tc88xEcAcX/8rZZA4",
    	"tqxJeHEv7SkATyckMvqJUqL7PgXgI+bndQCMFJE5WSV0uRckIpeSfB7AJ43AtQJbAPxLRH5rXtbDgcJE2+qErzRpTJU0EcUf2A+b",
    	"ez6I5F2qjDNwrwUAd5hEuErj3SLvknxF34c1ANaoobi5/Z5WI2JJIzSGIU5QfrLTip81/jQUd0kdia1Jiu3qRvEXz0OyPIBltD//",
    	"N4ZNgs8yuk/R9J091+oAHq/RX4UqQtAagZU6lJeaScCuSFQDBq075z66IZBYVa/R7OCDSZXCsk4CTip6N0oN8y97Xu6yWSguz9Kh",
    	"0eJcKGgRmz0QF52ySc0MFGXqc4mpNZLrHTnEGt74fhYxyYPU67V210xQLN29zgbwVRG5tUnZl7Xy7+5zJuIikPsijvzZ3/2CljSR",
    	"AlsU6tsi8t9uKgDWhPJfqjaOnH4gIveS/LjqA7PN3Op654COh1DEs69LIrP1yPC7EEeqra6zF8kz7HtwBRxNAbhHECdEr5Zw/nkA",
    	"LgNwnIjMCyT0ur7byyOMoN5Tq0VfXfHBQ5VlboeATpVUDHMegJNF5PEaichFTYK/FMDPPNKYLwO4x1tPbbGxZbzIxPOqWyWRYDhd",
    	"9RYROSW03pQy8vCVvJfxvArreiqliu77vFE4YTwk7VoApyGu8FpLyFsld76+JNf5HwLwCV2AGmaBUZaHD5kXCb3G06YqoYjIb+tk",
    	"t2lF2ZgT+G6ZagLLGHQv6WBd17Pa13OMOV2g+FQz/tx7/qAu0qwiHJ8zi5sYbyQAvA7gTd+ANZGWN3Wfpc3kp7mP56oIObfPbYjh",
    	"FAUPgle3EWjur9ai6tiRBuqQCb6Qst4jCRiuxToW09cadFBkZgQYZWdthTBu5jGWuPDyNABHiMgT3coEZBhr7iO5qz7P2h5rTcUz",
    	"AmoxAbnxuLsa12Xz/V26KBZrOUuMYl1L+X8KwNf1GYpdqPy7/+8DsLuIvEHyl6og7aFGV7X1+Xl1BlwqIld0A0tMCsp/uYH1OQIw",
    	"uwsrHjeiSNf6Dl0IMQaAv6nCO9K8yw0AbC0it9l3ovLA6SnnquL7ecTsVRvoeHhOnZp/EJEXrEM5oBNtrcdFZt2Yq/fUUvV3b00+",
    	"BcApzTrC6+jDvwD4iefs+xrJE9VJ59arSPXmfQPr44EickMzz5e1ASCeB260WyDqLLVd9MK5/nnbsgDWup4KLCeQnid5O4BPmecs",
    	"Ig5Pbq/e0ppUeW7xIBkBONEsts4SvV2vVTDUY6V6PA9oPuwXAZihE9d6pDZztHw1oDEDJB9WA8A+//u7iQa0lvFHcpMqBoAbM08o",
    	"9nsvY+w4ZfYs9f6HFJ2C/nYWgF95wqIE4CoAT1SZR07Rv15EftqsEejRjR2g9/+Qp8CLof/cFAsjfoWE8TxoBHY5waMSmbFVqIKl",
    	"dGNvKZKnALjdKJP+/W2kf1/oCdUsqA0HlbHiBpVdZY/OuADgHBE51KPUKzWhAIiRP1kaxM4I2BLAjZ5RUzCRgNVEZIIm7CGhj913",
    	"2waihtc1oFi7kPgExLkykQeVc0r1biIyq910kE0o/7uKyGwdQzMBjNUo+ioKJ9wIwNbq+HlIn/UZANcqXPV/iaBDXfkPOJbQg8o/",
    	"ejjHyelm81Th/qq3Fh2qDqiCv755EOvf6pZExhHSk9w5D/U87wVnkKRpDOp9NCqTWWt91bHrKOJvx8IoQ6RzfjsAf1UdkLr/uio3",
    	"7fr4EoC7DAKFNZzqlcwLgZkqZQ96jAZvKjNGoQ4WlILu+6Z3jgerZcWnXQm4SQaZPRKqPE7wCwdVK0DlPYd/rj3ayWhhnm1fj70h",
    	"0qIdG1RjtzHPc7KXLe8KoSwfqgzYJYXAbOXdUkIhsG5hAbKFwEpafbfUSDVAQzc2qkm6sSjAlFEy1GoL6jzPeUYWFBMqATfS7mmU",
    	"daeJQmBjzTsrB+51nFcRVlJil8mUBcSrPHtvgNGjXKsgmLnHpbWwkWX8eJPk++qgVQwx6VgmmYFAAbBiB6rcVqtUnFSorBgq8tTI",
    	"9dB7bD/juqlScxYsQFkUWe0kC5D3DJ/yZJybz7vUqSOWrIx3/9cYU7t413LX/lQ3Vr2uY47sE2C/+6ulX0cDxcaaaWlPvoJa/jMQ",
    	"47tdEtPSAMaJyEmaBJYEGSipt3icHlMxlt4MryBENzVn1U1TL81GXiGgE9QzNsGbSGI99M5KU2FwgvGUuHM9pMVtCm3EDjtvy5UA",
    	"jlFvr4OWLANgDxF5pIpn2lmmd3p4+ApivPsXnBeoW3CcvrWslniFZKWepGlNXvoqyZMArAxgpuJzq4YHDcZ1gipU6wJ4WUQe97zz",
    	"Vd+XzpNmPMRF47nbHMC7xttbDf9YLVrmoFWXkPw7YvxnVGX/N0XkvjqrMpZrRAYdy8bmKn9+mvI4c+NiPIAJXnjWeXkdDn2y8Yw2",
    	"UtTFT54fCeBjWJiDJG2AxhXVS70r4pwAGwkoaoRnnI65A3RBt94wd+/r6XyweURPAHipWnTG5Zl4XvVBwx5VNswhzqPebtiPjcg2",
    	"4vkvGLhEZCMdWBRC6I/zSrfBx7L2/Oeta3QdQQwznYmFRUrdOP1/JHcTkftDuUF1QktD0dVNAfw/71qi93BrN+ZToTbRwg2IE8JX",
    	"MPe+LcmVROQVzZ/oB7BfIMJ+dSbQsRYjAEVTSMla/xXlfN3M87AW7d9YyAk+J1Dee8canPMdiwB4HoONDL9r5HlGb9KiF0GuV68g",
    	"RuQVnSqT3KgT/M7m3Vwb6NvpJJeq5tU0pe1neJzVEcl7u7VkfbNzIuTpb9CzVwxFBrL0JCVwwL9jvA7VtqhKBECaKUZVxRNX9ryp",
    	"tTZXKObIRvqlXnliCvGVPU5oF7XcyC8Up+9zdAtFXWwhwkI7PIDedW4MeLcHbSTAO8Y9+yEBT9Y59dSWqeJVd3/faMZcu+Wj7Zvf",
    	"N+D571qZt7h6/vMIQEPPsYt3PScf/0VyuWYjnkZGuussp+cMFQrbpZe8/4E+vCRQ6NXWy9oiUOxzRiNFE9HOQWoqx96XUPxp9yrH",
    	"7q77+FXy7qsWIuoCCJALay3hLXQDCZUpH9MX7yqhXqLfMVDp0IW2D8HCSpCldkJmjDDcUhUqPwS3W41F3L2bwwICo9Ltk7jZOWHC",
    	"m4Vm4QQJlQGzMgDShAAtZ5/BGPp9dWxFEx52oeJpXQQB2ll/2yoAawsppKUqc+HdOou62OIuA+Y6W+j5lm9XIaA6lHFb7dgu5H8K",
    	"hLw/nzT361CsE42ODin/9+bKf+8r/7kB0NCzXJBgBMx0BQM9J2dQBpu1p+R9v7eeK6T8X9CLyr9XMfnTgUJ+95r+PTPgNDk8rXlU",
    	"yiZqLGWSh2mYqGKYMEYDuJ7kVADXI+byBeKs7k8hpjqyYQ3HiXyYgf90YxEpy2kLETmH5EcQh4FpIDwuJPph3ZL42+2+fQAmisg5",
    	"eu4F7WI28VEwAB5EnHG/oheKO03hHW8n3JMLxf8/xInNS3mFKn5hKj1LFxc/aTiZvBPHorUkLyg0YWfEBYhG1sHRvy9ihqTIsBrM",
    	"T+kZogQhvwDA/ym9rFSBns0FcHFGScDLeHRrkZmvBxj2inKVOgA+zSPqTMyvePfQLnIEB8c5QKFoFo7j4FV7AVhDHQOz9bilEEOH",
    	"LOvTW4jhMO9h73AMayRH470JyDDXnOhgR6gjCS8L2I8qhA4aNegVthsMwJO6kv0ph/3U3YpdlrMmHSgo6GTBQYihfduasR4hhgpf",
    	"QfKziOs6PWbfu2+UuGJvhv78IwCORpxobEku3DVuB3BQm+HQWTAq3Yw4IXhtQ4TxMQCrk3wBwDc96HQZMYMQ0njuUoaY0dsVAz1e",
    	"b9pmVY8xyn4SFVbFVPm7vRvpvswC4BhToAvSPF2UHkPM9erXAghVFLZ86hWDIz7CKf8kR+iCC8NskvliYrL/BwGcCuAXnqGyEYCj",
    	"RORY5ekdTGAAeInkH3VQl02/rAvgByJydjcXdMHiw/QgytZwTp3zYEutUeDm7wgAN5Esp1g1eAsPT/6qiBzVIRpQN9+m67aVuU9f",
    	"Ia0kYGgvB/A9xHSPzfbJdAB3p7UYNMLAovPZGgEVU9BqUJXhvyFmuXhXF7WVPRrgmQBe9t+NwcCX9BxWsaZvaNVBQdou5b/sKf/l",
    	"XPkfcso/AcxSOdlHsmPVenWelBQjP7udVKImF00A7IzYobuzzlPLfvZVAF8BMIPknwD8EcCjgTy7IuJiWF8E8AUA63t1YWyV4JsQ",
    	"O4ylVm2pLl9nSyLyDslrARxhnrUfcbG7uxE7WytGR7wdwFNpyZFSlolj6u0dCeAQIxALZhEoeB408Uodn6M0ml2p/OvnUjogN8fC",
    	"ghi7A5inkYDp6qncog7OX2vJ3wPghyJyjyrFIxAnjdjr7ADg3TYtKu78vwbwAwBreQmPR5N8Snn0Q4LeRRFORFzRbhmvlP3PSb6p",
    	"C0W/iAz0ylweatc2dQmKdciPMuJI365ezY5PZjgOSwD+qTKmnkJ7aRcCc9V+31RWrp/ofLhZRE51XqmEiueuOuYTJHcCcLzO7Xpp",
    	"jv9XiFCN7rfazSPuqH9NgZ+3VMY7GeGcAFsC+DqAixFz2xc9436arhW+0e9oNL+q57DKv0s6P0cL9hS6SPkPJfxO1iTwXPnvTeXf",
    	"pxYeDuAkkj8Tkbk1qCszLzoIYFCdbsfpvTUTUWzVWTSocJ/LdR1AgMBkQ92OBzCT5Mve6VZWR2AhUCjPoiEma32PQZ1P7PWq8QCu",
    	"AXCY9+z7GMeSbZep7Cll4vRJE6dmlOSxJF/xsMJJiYTUfcc2gl9rZw6AR0l3qcHy+gmHLiegj+RnSV5nqAJDbZ7u81lXLdCcwyZm",
    	"vqt/X5pEvZcxFn5P7VtLBxiRfMskepeqHH9MgE7Q5Yps1c5navC5dwzMiWP1XpcwSe1Zb/2Kp/xE4H5ObBfO1tCSrmDm94DBM/rb",
    	"YJ1b6Fj7jJFy7meGpa6XBrRaAnO9ic4pOSJGtxMDHJCD47R/Fuj7WaD//0R/v93gw91c3y4h6d31/akJ5xzXKRnRIOa/Y7kJOeY/",
    	"tfd8h4fPpsG4j3Xrcz36RRq6lR3zug6MJfmId29ujt3RjrHnkTacbZ7Jz20arCNfa9DLd7LnOjtt+dkN40y3u6vkuLm5NZ/kKpk+",
    	"f41BeqIK/T6z+NfanLBYSY9/vsrLf173WSnArV5rc/d0YpYGgE1iCSTCLfAZRwJsMO/Tvv2hcrafpH/v4Piw/YRqzwBYEFpkanHM",
    	"ZyD8T0tI/plFcg1n+CQIsALJqYHjI00CH9sMe04bDIBtPeFEkpd18L72N0LDGdHHtXPRNQvl5iRfZ/Zt0CgWhTaM8/EBebKjZ4j1",
    	"q/zpb9CQ6zPHNrr12xoPqpC+4c2paW1SAJyz4rLA+1pXWcLmeHLiDcMUIglj6qOB812WJFvaKAfqVv6bJQHIlf+ukfmTzLpbDrzz",
    	"R1QJ769Vm6FVhkUvCd9X/G3tEacjTGrXGmr1D2WuuSlglAxWcQ5ZI8FXgm8yZAeFoaL8e/PpcG9sRQFiicvTfp+NTk4XSh9s4BiX",
    	"GPsKgPEkT0WM9doaCxPh5gD4O2Js2IBXabfeNqidU8k44TfSRfc8LMr1XEaM3boXwESdDBUDpygoXu0FAC8AuKUa57WGFN0AKACY",
    	"CGBPxBAge81xisX7ruUYR7YctkXEiT1jEFeCtaG6UQCuIvklEXnOVsbEolCivRFDmjYzx7tE8YuVc/y7IvKG5QFHZxN2HgXwJuJQ",
    	"qwsJf53kfxAn87QjIamg1/0QgNMMjMqFfqe3ExJiIC33apn2IwDsgpjbeJgHa1mAhUm7TOC5XwrAEl6Y9F3EfMkPADhDYXHtggX2",
    	"Be61rNdu9fqVFGVT6F7bpSQ7gobDVA5/AcCLAE4TkZmaUD7Cw///E8CsECzGjKlHSX4FMbxhNQB/Qgw1LLY7T8hAXuqB/XQsNyGH",
    	"/aTOd38k4oTWbbykfTeW11eI26EkTxWRK/3aFWk4WEyNoDEAjgKwk0eUAgOPKwK4C8CR7eLH1zHucv3uAbAzyX00L+BzOv/rXd+A",
    	"uNrwdQBuEpHfeLCnodTc81yOhXBQeutmweyTamvUAFhKBWAzxbicEjyAuKjXQwEv0pKa6Bo1ocC4e1oqC6y08fovD+BaFQhWES8B",
    	"mATgEJ9xRD8rgaI2n9Df70xisQgws5wDYKxvBAD4iFLqvZGlEaD3QxGZR3IvVcpGGeEfqVEwg+RFInKoKXzhFGRRxX4PADNUWSwb",
    	"tqgKYiaRj5M8RERu6KQAMEnMb5C8DosmMRdVQTmuw4wCAuBpANPbXRTFKGxPqkG6FOJCdkcZRa0E4EwAZyXID/fdYQCO9Y77BYCT",
    	"RORtg8Fu1zh4NoDPP109dhWvqFUnckBcrsaBaphGZkw82448FSPfXgfwbZJHAJjrEoYBfMIU/3PtdkMuEFUpincVyT8AGCkiszvI",
    	"9FYmuTriAjy58j/EE34Nvv11RRBsC+BruvYWvXnmDIErNHr9MxGZ6inwUROKv3iK/xGGPKXizWvnFb5CDZI7tKhqW1n1VK9xzs7f",
    	"APiNIht2BrAjgN3UMTQ84MCdg5jx62ZV/F+wpABDUPl346ygBCl3AdjdzCUYB99LWFhMNWo35zkN/nwWydn62cg222xzFc9kt7ne",
    	"Ps2cf5bB4dt7/0SroZOEkGAS3lPq4Hc/3yvoU6xR50CqcHB3IuRnC7e95cFi7JiZ7vMBY2E9g4Jyqc8NHGfDgH9XT2DHIEEu9Ejy",
    	"Q/q8lv+9Xg73NLeyubYbB3t2QR+5nJUTAtCZneo4x06B8PgJdsy0Gdr0oYSwdDc312+fbud4sDkBJvdJvBoObvzu0AhuupOYf32G",
    	"8bpO+XIqCfYjOexnSDy7BOTTFE/HqHiFmqj7jPHGbl8dEKA+b8yvT/IK73rlQF7CItfrBpy8gzp6340k+ZkA9/3tJEfWOn4oNjO/",
    	"vp5Q7JIkz2zL3PISHisBYddLzQmq/VMwAJxCMN3g7JziPbEevKfp230DxR32qXWPXlGdiUb5d/jE6e1MODMDd9+EIma+Er+3K6Li",
    	"nWddkvd7CS8MjL9xnUyo897foCfEO7GVA31T7LQwq5KLs70pmveeXCH93L5K7lGpQ+/7l2auRd4i3A2bLazlEuvvJrlkJzCzHh54",
    	"lDpnInO/80iuUK+S4sZIB+f7dwNOpVz5H+LKf6CSvVXMx3iGQNmTC1Yx38JTandKkHElT/GfZHSMJMX/Js/QKHTbGDTyvd/k0vkG",
    	"wDRjAJWG0hxqAF2yDMmXPD3I5UZu0Zb13Qi97cyC0iiLR6c3d78uGnBqq8LJ9Mte3gIw3VSxkzqF6Yme4lip9x7ttfTatu3VbiXQ",
    	"PNNYki8Eqjj7AnEWybtInqJJrGNIbkPy8yRv85JfGKgculeHvdxFk+g0vQuM3Bmd7pM02Liyqm6chiJLcrhXGblbZaFrL5Jcs8PG",
    	"sjPsliT5pGFKcwwqw7p9kdf7H0byGU8G+c6Ooar8Fxd35b+OZNwxhsElyRAYUGV+Q6+CuJVxjrxhZZK/MIo/vWjvIsnHIedglzDb",
    	"FI2eYp08Bc8Acs90izVezFYYaon0NebaxMC6OUNJH6QdOQCuwtsDiAsRbNnD/VoEMBvAb1vFRTtsm2JSCeA7AJ5BjHO2WNh6eF/v",
    	"wKI1EFxuRCMc7QDwaQBnIE4I/bWIXN1mfDQUF1oQkUkkr0Zc+OxAU7WugIVc/wXE+QJb64ZAwrgkvMey9tXBAK7qFO7aFLq7R5Ne",
    	"t0SMbSy1qS4ATV9NV6zn4BBNkEIX4DOhOT1jAJyCuODfEujehLIpAL4tIv/tJO+8wba+Q/LriBN4V0OcHPwNEXnXYYW7VfnXZ1ga",
    	"cY5SIdDXRQCXDlHMf1Fl3eEq0xeHIl91yX+jsFFEppK8FXFe2KGIcwEsRt8VNN0fwDfVWPyHV/sIAJbTvj5Sx5s9B02uzwwAZwP4",
    	"ncP4eyQbXVEcFVUIYUiGSGSihONY57l7fmjp50tmfrnnf0PfderyslRl0XtTMaRnAFjTK9zVCwUWiDiT/GQtutPy4DHJjlcjTgZb",
    	"hB0IDTIjNZuobBLkZmFhZeCOTRC9n6JWjz1IqfrOwcKiZWXv3URGqIl5/lIVxaaMOHloXqcLcBljMDLVYDu+WOcqe6bJgPMA/IDk",
    	"rxAXaFm9CwrB2QVyDoApIvJ4tyyWRk7dR3IjABsAeEREXmtCZnbEgAEwF3HF4k3x3iqn7wA4TJUwDiHl3xViWxdxkbsoV/6TDQER",
    	"GQQwieTvAHzDMwTselcC8F2PTch57X9oZEnF6FrOgfYqgHMB/NQxJRq5X+kioznScbMagCcBvIVF2WwixMVh/dan8GCfIW5pxCxM",
    	"LyqjmAyVeVbFOSyIGSVdm9b2tWaIhTIlizBgoyHfGgWlJqDBMKrBJha6BP5hsb8jSR5isP1+ElPZhDYrBuvmcwNbONDrJDduV82D",
    	"Bvq/1KGt6yAHNSBAO9YBAdqxWyBA1RJcuxy2It1YVAk9VhTLjMkxCfC78b0yLpp87t0C3OSLHeynieT3fg8Sa+XgYI2cRR/j/7KO",
    	"s5U6mQzfQI7kOANfessjaHGf8xOIC0L7vmXyr8YNtaJ6VQrnPq/P//OO6TuegtmLW1dhx7yCUl2n5KT9nPr3CDUEfFxjI+0qksep",
    	"ZwGLU4JQDycNhgpofbIOA+CTgbkxvlvmhivO16VboQcSKaVHF+VdNXfpdZKPkjy4WxwRGeZvrEzyNS+5PFf+6zcEVlRHyMsBPH+o",
    	"2qtV/BfomrliNyv+3hxZ18v9S5PMxa0J6w5xI8AlBC9Fctmsr1eqk985b+m20dWwbhgC4VEdyEWFTpyjg/o8AKsg5lTeTkNaH0Mc",
    	"Zn8TC8OGbyPOr7hK+cTvXUxwgEOplTyubCCGhN2REMoUs0/kHVvqorEdtbPGwlCCUvXiWmJgn5MBTFaYwlwjgziEuclfJvk1AJcC",
    	"WBVxntqxiyvsp94xbnD5rwKYQPLXAA5CnDe4EhbN/bPysah9fDmAn4vIDGNoVboY5ulk9xr6TD5UDnVCnlmlONgg4lyKNRBD8mQI",
    	"Q06LWvPm7RzeOzS9o2eoxb/AUAueNhS9Kib7P6k8+ijHCBKiCPW8roV8FPXMGD/M1A5xbFxHJY1xc9xRgeMOyz2OeesC9hcJRTmH",
    	"8DM7z+7yCs1bZ3F59jTXPi8iYCPhAx4k6AqS63e7x79GxOiVDBnvXtFryFBHASwOz7hYLiJesSPbdh7qwtXAsv4HK6tCvVhcXAqB",
    	"DEHBVSA52qPOvEeNvSBdrjluVOC40Z3gs89b3hb3hTmQv5HL49YNgfU9GfdAoGhYoUeNxc1JPkzyDd1mtbi58zxMcvOhDP9BB0M3",
    	"eWszTZZy+J6sXx+vNJqLHbzFX0yHaIb/YrfgaShzOGLaTAC4UOk0E1kcmj0ub3nLW+YyuqBMRzn8rbV+LCp1dkjGFXu5j438LiBm",
    	"+mEKOqY7x1zDKpavA3kbEokeSyvPdJ7Ymrchbdg1UvUVQ5iRLG95y1vuBKxGnDHUnq0Xzo08ApC3TnG354keeRvKHi/9t1Kv56bZ",
    	"4/KWt7zlbSjLxsWRdj1HB+Qtx5PmLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre8",
    	"5S1vectb3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3pDTgOYtb2ieGsxuSUU/iLgYSk75lbe85S1vectb3vKWGwB5",
    	"68GiIK6CZKXROgk6PqO8+mTe8pa3vOUtb3nLW24A9FwJ9Ua82p63POolb3hS2XiSSwJYA8BKAFYH8EHtFzcOnwXwHIBXAPxbRN7x",
    	"DIme64u85S1vectb3vKWt9wAWEwq/Oqf71FWjSJL36td4zenVKObKwb7FY1JrgdgKwB7ANgUwGpYWP0wqVUAvAjgfgB/BTBdRJ5I",
    	"ukYPGkZuzvlRjYKBQeWGTt66Va6xC9asfH70jrxLo+Xvu87qu3k/Ldbw6oKBUUs9epJkBPtwN0RvwVjk+6EE7dDnXsTLT3JZAOsB",
    	"eBPA8yIy11tQ3fMXPMV5JID3A1gGwBMiMsd/2d3Ud/bZSfYD2B3AWAC7Aej3hXlgXNix4S8aAwBuBDAJwA0iMtCNfVALBiUi5QaP",
    	"K3U7/MkrZ89eNMzyVt8Y7rZxSFJyZad75ULa7yZ/3/U53pxekffVYpNLmagj1CO3JUvYRwPGQk8PWNvRJHcBcCCA9wFYG8AoVXZf",
    	"B/AYgCcB/EJEZlirneT6AH4AYB0AHwGwvPbNbABPAXgBwAUiMqWbFmVP+IwFcCiA9bGoR9+ONSLsSZSE/WzEYAaAs0VkUrdHA9yc",
    	"MH2zIoCPA9hM3+2G3iEP6xi5D8A/ROTVXhPoOp+R52wMPeWf5F4Avm2iWO2OHkd6zX8BOErlouRjrTuVf3VgbF1HxBd1RIT/LiLl",
    	"3AioOj8LAEaKyOwuiPbkBkg2yIGgk43kUogh1ZsD2Fb//rWIXJ25nmhCw+7/1Uh+keR4kpNI3kxyqn5O0u+/SHK1aufptdA4yQ/r",
    	"c/otCny3QPuiqNsk/a6eY6eS/HCn+4ykOIWP5BYkbzL3WNYtIlkhOZjwLEkt0mMq+rc7n2s3kdzCCUBnSHWbIqx/r0/yZyRfbuD5",
    	"X9Zj1g+ds1vCzST7SO6jc3pLG73otneSt5Zk21fYXW26kz/5OOsuZUW35UnemeL7vlPPKfn7fk+UGCT3IvkwyTdIXkRyuXb0lV6j",
    	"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",
    	"JolN/7PcVAAAAABJRU5ErkJggg==",
    })
    -- [[VLTH_ATLAS_END]]

    local ICON_RECTS: { [string]: Vector2 } = {
    	-- Row 0 (Y = 0)
    	crystal = Vector2.new(0, 0),
    	sliders = Vector2.new(64, 0),
    	eye = Vector2.new(128, 0),
    	settings = Vector2.new(192, 0),
    	home = Vector2.new(256, 0),
    	refresh = Vector2.new(320, 0),
    	sword = Vector2.new(384, 0),
    	crosshair = Vector2.new(448, 0),
    	skull = Vector2.new(512, 0),
    	flame = Vector2.new(576, 0),
    	music = Vector2.new(640, 0),
    	headphones = Vector2.new(704, 0),
    	-- Row 1 (Y = 64)
    	search = Vector2.new(0, 64),
    	check = Vector2.new(64, 64),
    	cross = Vector2.new(128, 64),
    	minus = Vector2.new(192, 64),
    	copy = Vector2.new(256, 64),
    	crown = Vector2.new(320, 64),
    	sparkles = Vector2.new(384, 64),
    	magnet = Vector2.new(448, 64),
    	radar = Vector2.new(512, 64),
    	compass = Vector2.new(576, 64),
    	volume = Vector2.new(640, 64),
    	volume_x = Vector2.new(704, 64),
    	-- Row 2 (Y = 128)
    	chevron_right = Vector2.new(0, 128),
    	chevron_down = Vector2.new(64, 128),
    	shield = Vector2.new(128, 128),
    	bolt = Vector2.new(192, 128),
    	user = Vector2.new(256, 128),
    	ghost = Vector2.new(320, 128),
    	rocket = Vector2.new(384, 128),
    	heart = Vector2.new(448, 128),
    	star = Vector2.new(512, 128),
    	wand = Vector2.new(576, 128),
    	skip_back = Vector2.new(640, 128),
    	skip_forward = Vector2.new(704, 128),
    	-- Row 3 (Y = 192)
    	grid = Vector2.new(0, 192),
    	info = Vector2.new(64, 192),
    	alert = Vector2.new(128, 192),
    	lock = Vector2.new(192, 192),
    	server = Vector2.new(256, 192),
    	map = Vector2.new(320, 192),
    	pin = Vector2.new(384, 192),
    	globe = Vector2.new(448, 192),
    	box = Vector2.new(512, 192),
    	layers = Vector2.new(576, 192),
    	["repeat"] = Vector2.new(640, 192),
    	shuffle = Vector2.new(704, 192),
    	-- Row 4 (Y = 256)
    	camera = Vector2.new(0, 256),
    	sun = Vector2.new(64, 256),
    	moon = Vector2.new(128, 256),
    	bot = Vector2.new(192, 256),
    	cpu = Vector2.new(256, 256),
    	terminal = Vector2.new(320, 256),
    	code = Vector2.new(384, 256),
    	wrench = Vector2.new(448, 256),
    	hammer = Vector2.new(512, 256),
    	package = Vector2.new(576, 256),
    	mic = Vector2.new(640, 256),
    	activity = Vector2.new(704, 256),
    	-- Row 5 (Y = 320)
    	coins = Vector2.new(0, 320),
    	gift = Vector2.new(64, 320),
    	clock = Vector2.new(128, 320),
    	bell = Vector2.new(192, 320),
    	play = Vector2.new(256, 320),
    	pause = Vector2.new(320, 320),
    	save = Vector2.new(384, 320),
    	folder = Vector2.new(448, 320),
    	trash = Vector2.new(512, 320),
    	key = Vector2.new(576, 320),
    	footprints = Vector2.new(640, 320),
    	feather = Vector2.new(704, 320),
    	-- Row 6 (Y = 384)
    	anchor = Vector2.new(0, 384),
    	hand = Vector2.new(64, 384),
    	bomb = Vector2.new(128, 384),
    	trophy = Vector2.new(192, 384),
    	flag = Vector2.new(256, 384),
    	gamepad = Vector2.new(320, 384),
    	users = Vector2.new(384, 384),
    	message = Vector2.new(448, 384),
    	link = Vector2.new(512, 384),
    	share = Vector2.new(576, 384),
    	ban = Vector2.new(640, 384),
    	tag = Vector2.new(704, 384),
    	-- Row 7 (Y = 448)
    	plus = Vector2.new(0, 448),
    	edit = Vector2.new(64, 448),
    	filter = Vector2.new(128, 448),
    	download = Vector2.new(192, 448),
    	upload = Vector2.new(256, 448),
    	database = Vector2.new(320, 448),
    	bug = Vector2.new(384, 448),
    	wifi = Vector2.new(448, 448),
    	keyboard = Vector2.new(512, 448),
    	mouse = Vector2.new(576, 448),
    	panel_left = Vector2.new(640, 448),
    	maximize = Vector2.new(704, 448),
    }

    local ICON_ALIASES: { [string]: string } = {
    	ruby = "crystal",
    	diamond = "crystal",
    	gem = "crystal",
    	main = "home",
    	dashboard = "home",
    	controls = "sliders",
    	combat = "sword",
    	weapon = "sword",
    	fight = "sword",
    	aim = "crosshair",
    	aimbot = "crosshair",
    	target = "crosshair",
    	kill = "skull",
    	death = "skull",
    	fire = "flame",
    	burn = "flame",
    	vip = "crown",
    	king = "crown",
    	premium = "crown",
    	magic = "wand",
    	effects = "sparkles",
    	palette = "sparkles",
    	theme = "sparkles",
    	visuals = "eye",
    	esp = "eye",
    	pull = "magnet",
    	bring = "magnet",
    	scan = "radar",
    	navigate = "compass",
    	stealth = "ghost",
    	invisible = "ghost",
    	noclip = "ghost",
    	speed = "rocket",
    	fly = "rocket",
    	boost = "rocket",
    	health = "heart",
    	hp = "heart",
    	favorite = "star",
    	cog = "settings",
    	gear = "settings",
    	config = "settings",
    	close = "cross",
    	minimize = "minus",
    	clipboard = "copy",
    	reload = "refresh",
    	sync = "refresh",
    	warnings = "shield",
    	security = "shield",
    	defense = "shield",
    	misc = "bolt",
    	movement = "bolt",
    	zap = "bolt",
    	player = "user",
    	profile = "user",
    	players = "users",
    	session = "server",
    	list = "grid",
    	warning = "alert",
    	error = "alert",
    	danger = "alert",
    	success = "check",
    	minimap = "map",
    	teleport = "pin",
    	tp = "pin",
    	waypoint = "pin",
    	location = "pin",
    	world = "globe",
    	network = "globe",
    	cube = "box",
    	esp3d = "box",
    	stack = "layers",
    	cam = "camera",
    	light = "sun",
    	day = "sun",
    	dark = "moon",
    	night = "moon",
    	auto = "bot",
    	autofarm = "bot",
    	macro = "bot",
    	perf = "cpu",
    	performance = "cpu",
    	system = "cpu",
    	console = "terminal",
    	logs = "terminal",
    	script = "code",
    	dev = "code",
    	tools = "wrench",
    	fix = "wrench",
    	build = "hammer",
    	craft = "hammer",
    	inventory = "package",
    	backpack = "package",
    	items = "package",
    	farm = "coins",
    	money = "coins",
    	shop = "coins",
    	reward = "gift",
    	loot = "gift",
    	timer = "clock",
    	time = "clock",
    	notify = "bell",
    	notifications = "bell",
    	start = "play",
    	run = "play",
    	stop = "pause",
    	files = "folder",
    	configs = "folder",
    	delete = "trash",
    	remove = "trash",
    	license = "key",
    	auth = "key",
    	-- Audio & Media aliases
    	audio = "music",
    	song = "music",
    	track = "music",
    	ost = "music",
    	playlist = "music",
    	headset = "headphones",
    	listen = "headphones",
    	sound = "volume",
    	unmute = "volume",
    	speaker = "volume",
    	mute = "volume_x",
    	muted = "volume_x",
    	silent = "volume_x",
    	prev = "skip_back",
    	previous = "skip_back",
    	back = "skip_back",
    	next = "skip_forward",
    	skip = "skip_forward",
    	forward = "skip_forward",
    	loop = "repeat",
    	cycle = "repeat",
    	random = "shuffle",
    	voice = "mic",
    	microphone = "mic",
    	-- Gameplay & Action aliases
    	pulse = "activity",
    	stats = "activity",
    	monitor = "activity",
    	walk = "footprints",
    	steps = "footprints",
    	esp_steps = "footprints",
    	gravity = "feather",
    	glide = "feather",
    	freeze = "anchor",
    	hold = "anchor",
    	grab = "hand",
    	interact = "hand",
    	explode = "bomb",
    	tnt = "bomb",
    	win = "trophy",
    	rank = "trophy",
    	leaderboard = "trophy",
    	checkpoint = "flag",
    	capture = "flag",
    	controller = "gamepad",
    	game = "gamepad",
    	-- Social & Moderation aliases
    	team = "users",
    	party = "users",
    	friends = "users",
    	chat = "message",
    	comment = "message",
    	url = "link",
    	webhook = "link",
    	invite = "share",
    	export = "share",
    	block = "ban",
    	blacklist = "ban",
    	kick = "ban",
    	label = "tag",
    	badge = "tag",
    	-- UI, Dev & Hardware aliases
    	add = "plus",
    	create = "plus",
    	new = "plus",
    	pencil = "edit",
    	rename = "edit",
    	write = "edit",
    	sort = "filter",
    	funnel = "filter",
    	save_cloud = "download",
    	import = "download",
    	cloud_up = "upload",
    	send = "upload",
    	db = "database",
    	storage = "database",
    	data = "database",
    	debug = "bug",
    	exploit = "bug",
    	ping = "wifi",
    	internet = "wifi",
    	signal = "wifi",
    	keys = "keyboard",
    	keybinds = "keyboard",
    	binds = "keyboard",
    	cursor = "mouse",
    	pointer = "mouse",
    	sidebar = "panel_left",
    	dock = "panel_left",
    	layout = "panel_left",
    	fullscreen = "maximize",
    	expand = "maximize",
    }

    local DiscoveryCache: { [string]: { { Title: string, Artist: string, Source: string, FileName: string? } } } = {}

    local MemoryCache: { [string]: string } = {}
    local WarnedIcons: { [string]: boolean } = {}
    local AtlasUri: string? = nil
    local AtlasAttempted = false
    local AssetBaseUrl: string? = nil

    ----------------------------------------------------------------------------------------------------
    -- Reliable Executor Function Lookup
    -- Captures the loaded chunk's own environment directly (avoids `pcall(getfenv, 1)` stack-frame bug!)
    ----------------------------------------------------------------------------------------------------

    local SCRIPT_ENV = getfenv()

    local function GetEnvFn(name: string): any
    	if type(SCRIPT_ENV) == "table" then
    		local v = (SCRIPT_ENV :: any)[name]
    		if v ~= nil then
    			return v
    		end
    	end
    	local ok0, env0 = pcall(function()
    		return getfenv(0)
    	end)
    	if ok0 and type(env0) == "table" then
    		local v = (env0 :: any)[name]
    		if v ~= nil then
    			return v
    		end
    	end
    	return nil
    end

    local function GetRequestFn(): ((any) -> any)?
    	local req = GetEnvFn("request") or GetEnvFn("http_request")
    	if type(req) == "function" then
    		return req
    	end
    	local syn = GetEnvFn("syn")
    	if type(syn) == "table" and type(syn.request) == "function" then
    		return syn.request
    	end
    	local http = GetEnvFn("http")
    	if type(http) == "table" and type(http.request) == "function" then
    		return http.request
    	end
    	local fluxus = GetEnvFn("fluxus")
    	if type(fluxus) == "table" and type(fluxus.request) == "function" then
    		return fluxus.request
    	end
    	return nil
    end

    local function GetCustomAssetFn(): ((string) -> string)?
    	local fn = GetEnvFn("getcustomasset") or GetEnvFn("getsynasset")
    	return if type(fn) == "function" then fn else nil
    end

    ----------------------------------------------------------------------------------------------------
    -- Pure-Luau Fast Base64 Decoder
    ----------------------------------------------------------------------------------------------------

    local B64_ALPHA = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local B64_MAP: { [number]: number } = {}
    for i = 1, #B64_ALPHA do
    	B64_MAP[string.byte(B64_ALPHA, i)] = i - 1
    end

    local function DecodeBase64(encoded: string): string
    	local len = #encoded
    	local out = table.create(math.ceil(len * 0.75))
    	local outIdx = 0
    	local acc = 0
    	local bits = 0
    	for i = 1, len do
    		local b = string.byte(encoded, i)
    		if b == 61 then
    			break
    		end
    		local val = B64_MAP[b]
    		if val ~= nil then
    			acc = bit32.bor(bit32.lshift(acc, 6), val)
    			bits += 6
    			if bits >= 8 then
    				bits -= 8
    				outIdx += 1
    				out[outIdx] = string.char(bit32.band(bit32.rshift(acc, bits), 255))
    			end
    		end
    	end
    	return table.concat(out)
    end

    ----------------------------------------------------------------------------------------------------
    -- Hashing & Disk Cache Helpers
    ----------------------------------------------------------------------------------------------------

    local function HashString(str: string): string
    	local hash = 2166136261
    	for i = 1, #str do
    		hash = bit32.bxor(hash, string.byte(str, i))
    		hash = (hash * 16777619) % 4294967296
    	end
    	return string.format("%08x", hash)
    end

    local function ExtractExtension(url: string): string
    	local clean = url:match("^([^?#]+)") or url
    	local ext = clean:match("%.([%w]+)$")
    	if ext then
    		ext = ext:lower()
    		if ext == "png" or ext == "webp" or ext == "jpg" or ext == "jpeg" then
    			return ext
    		end
    	end
    	return "png"
    end

    local function ExtractAudioExtension(url: string): string
    	local clean = url:match("^([^?#]+)") or url
    	local ext = clean:match("%.([%w]+)$")
    	if ext then
    		ext = ext:lower()
    		if ext == "mp3" or ext == "ogg" or ext == "wav" or ext == "flac" then
    			return ext
    		end
    	end
    	return "mp3"
    end

    local function IsSupportedAudioFile(filename: string): boolean
    	local ext = filename:match("%.([%w]+)$")
    	if not ext then
    		return false
    	end
    	local lower = ext:lower()
    	return lower == "mp3" or lower == "ogg" or lower == "wav" or lower == "flac"
    end

    local function FormatTrackTitle(filename: string): string
    	local stripped = tostring(filename):gsub("%.[^%.]+$", "")
    	local noNum = stripped:gsub("^%d+[%s_%-%.]+", "")
    	if #noNum >= 2 then
    		stripped = noNum
    	end
    	stripped = stripped:gsub("[_%-]+", " ")
    	stripped = stripped:gsub("%s+", " ")
    	stripped = stripped:gsub("^%s+", ""):gsub("%s+$", "")
    	return if stripped ~= "" then stripped else tostring(filename)
    end

    local function SanitizeName(name: string): string
    	local safe = tostring(name):gsub("[^%w_%-]", "_")
    	return if safe ~= "" then safe else "asset"
    end

    local function EnsureFolders(): boolean
    	local isfolder = GetEnvFn("isfolder")
    	local makefolder = GetEnvFn("makefolder")
    	if type(makefolder) ~= "function" then
    		return false
    	end
    	local ok = pcall(function()
    		if type(isfolder) == "function" then
    			if not isfolder(CACHE_ROOT) then
    				makefolder(CACHE_ROOT)
    			end
    			if not isfolder(ASSETS_DIR) then
    				makefolder(ASSETS_DIR)
    			end
    			if not isfolder(AUDIO_DIR) then
    				makefolder(AUDIO_DIR)
    			end
    		else
    			pcall(makefolder, CACHE_ROOT)
    			pcall(makefolder, ASSETS_DIR)
    			pcall(makefolder, AUDIO_DIR)
    		end
    	end)
    	return ok
    end

    local function DownloadBinary(url: string, acceptHeader: string?): (boolean, string?)
    	local req = GetRequestFn()
    	if req then
    		local ok, res = pcall(req, {
    			Url = url,
    			Method = "GET",
    			Headers = {
    				["Accept"] = acceptHeader or "*/*",
    				["User-Agent"] = "Veylith-Hub/1.4tH",
    			},
    		})
    		if ok and type(res) == "table" then
    			local code = res.StatusCode or res.status_code or res.Status or 200
    			local body = res.Body or res.body
    			if type(code) == "number" and code >= 200 and code < 300 and type(body) == "string" and #body > 16 then
    				return true, body
    			end
    		end
    		-- Fall through to game:HttpGet fallback if request() failed or returned non-2xx
    	end

    	local httpGet = (game :: any).HttpGet
    	if type(httpGet) == "function" then
    		local ok, body = pcall(httpGet, game, url)
    		if ok and type(body) == "string" and #body > 16 then
    			return true, body
    		end
    	end
    	return false, nil
    end

    local function DownloadText(url: string): (boolean, string?)
    	local req = GetRequestFn()
    	if req then
    		local ok, res = pcall(req, {
    			Url = url,
    			Method = "GET",
    			Headers = {
    				["Accept"] = "application/vnd.github+json, application/json, text/plain, */*",
    				["User-Agent"] = "Veylith-Hub/1.4tH",
    			},
    		})
    		if ok and type(res) == "table" then
    			local code = res.StatusCode or res.status_code or res.Status or 200
    			local body = res.Body or res.body
    			if type(code) == "number" and code >= 200 and code < 300 and type(body) == "string" and #body > 1 then
    				return true, body
    			end
    		end
    		-- Fall through to game:HttpGet fallback if request() failed
    	end

    	local httpGet = (game :: any).HttpGet
    	if type(httpGet) == "function" then
    		local ok, body = pcall(httpGet, game, url)
    		if ok and type(body) == "string" and #body > 1 then
    			return true, body
    		end
    	end
    	return false, nil
    end

    local function UrlEncodePath(path: string): string
    	local segments = string.split(path, "/")
    	for i, seg in segments do
    		segments[i] = seg:gsub("([^%w%-%_%.%~])", function(c)
    			return string.format("%%%02X", string.byte(c))
    		end)
    	end
    	return table.concat(segments, "/")
    end

    ----------------------------------------------------------------------------------------------------
    -- Public API
    ----------------------------------------------------------------------------------------------------

    function Assets:IsSupported(): boolean
    	return GetCustomAssetFn() ~= nil and type(GetEnvFn("writefile")) == "function"
    end

    function Assets:SetBaseUrl(baseUrl: string?)
    	if type(baseUrl) == "string" and baseUrl ~= "" then
    		AssetBaseUrl = if baseUrl:sub(-1) == "/" then baseUrl else (baseUrl .. "/")
    	else
    		AssetBaseUrl = nil
    	end
    	AtlasAttempted = false
    	AtlasUri = nil
    end

    function Assets:GetBaseUrl(): string?
    	return AssetBaseUrl
    end

    function Assets:GetDefaultHubBaseUrl(): string
    	return DEFAULT_HUB_REPO_URL
    end

    function Assets:GetIconCellSize(): number
    	return ATLAS_CELL_SIZE
    end

    function Assets:ResolveIconName(iconName: string?): string
    	if iconName == nil or iconName == "" then
    		return "grid"
    	end
    	local raw = string.lower((tostring(iconName):gsub("^%s+", ""):gsub("%s+$", "")))
    	if ICON_RECTS[raw] then
    		return raw
    	end
    	local aliased = ICON_ALIASES[raw]
    	if aliased and ICON_RECTS[aliased] then
    		return aliased
    	end
    	if not WarnedIcons[raw] then
    		WarnedIcons[raw] = true
    		warn("[Veylith] Unknown icon name '" .. tostring(iconName) .. "', falling back to 'grid'")
    	end
    	return "grid"
    end

    function Assets:ResolveIconRect(iconName: string?): Vector2
    	local key = self:ResolveIconName(iconName)
    	return ICON_RECTS[key] or ICON_RECTS.grid
    end

    function Assets:ListIcons(): { string }
    	local out: { string } = {}
    	for name in ICON_RECTS do
    		table.insert(out, name)
    	end
    	table.sort(out)
    	return out
    end

    -- Decodes embedded PNG atlas, writes to disk (subfolder with flat-root fallback), and loads via getcustomasset.
    function Assets:GetIconAtlas(): string?
    	if AtlasUri then
    		return AtlasUri
    	end
    	if AtlasAttempted then
    		return nil
    	end
    	AtlasAttempted = true

    	local customAsset = GetCustomAssetFn()
    	local writefile = GetEnvFn("writefile")
    	local isfile = GetEnvFn("isfile")
    	if not (customAsset and type(writefile) == "function") then
    		return nil
    	end

    	-- Optional remote override if AssetBaseUrl was explicitly configured
    	if AssetBaseUrl then
    		local remoteUri = self:Load("icons_atlas", AssetBaseUrl .. "icons_atlas.png")
    		if remoteUri then
    			AtlasUri = remoteUri
    			return AtlasUri
    		end
    	end

    	if type(ATLAS_BASE64) ~= "string" or #ATLAS_BASE64 < 64 then
    		warn("[Veylith] Embedded icon atlas Base64 is empty; run build.py")
    		return nil
    	end

    	local hasFolders = EnsureFolders()
    	local candidates = if hasFolders
    		then {
    			string.format("%s/icons_atlas_%s.png", ASSETS_DIR, ATLAS_HASH),
    			string.format("veylith_icons_%s.png", ATLAS_HASH),
    		}
    		else { string.format("veylith_icons_%s.png", ATLAS_HASH) }

    	local decodedBytes: string? = nil

    	for _, filePath in candidates do
    		local exists = false
    		if type(isfile) == "function" then
    			local okEx, res = pcall(isfile, filePath)
    			exists = okEx and res == true
    		end

    		local ready = exists
    		if not ready then
    			if not decodedBytes then
    				local decodeOk, bytes = pcall(DecodeBase64, ATLAS_BASE64)
    				if decodeOk and type(bytes) == "string" and #bytes > 64 then
    					decodedBytes = bytes
    				end
    			end
    			if decodedBytes then
    				local wrote = pcall(writefile, filePath, decodedBytes)
    				ready = wrote == true
    			end
    		end

    		if ready then
    			local assetOk, uri = pcall(customAsset, filePath)
    			if assetOk and type(uri) == "string" and uri ~= "" then
    				AtlasUri = uri
    				return AtlasUri
    			end
    		end
    	end

    	warn("[Veylith] Could not load icon atlas via getcustomasset; using geometric fallback.")
    	return nil
    end

    local GlowUri: string? = nil
    local GlowAttempted = false

    -- Decodes embedded soft radial glow PNG -> writefile -> getcustomasset (returns nil cleanly in Studio).
    function Assets:GetRadialGlow(): string?
    	if GlowUri then
    		return GlowUri
    	end
    	if GlowAttempted then
    		return nil
    	end
    	GlowAttempted = true

    	local customAsset = GetCustomAssetFn()
    	local writefile = GetEnvFn("writefile")
    	local isfile = GetEnvFn("isfile")
    	if not (customAsset and type(writefile) == "function") then
    		return nil
    	end
    	if type(GLOW_BASE64) ~= "string" or #GLOW_BASE64 < 32 then
    		return nil
    	end

    	local hasFolders = EnsureFolders()
    	local candidates = if hasFolders
    		then {
    			string.format("%s/glow_radial_%s.png", ASSETS_DIR, GLOW_HASH),
    			string.format("veylith_glow_%s.png", GLOW_HASH),
    		}
    		else { string.format("veylith_glow_%s.png", GLOW_HASH) }

    	local decodedBytes: string? = nil
    	for _, filePath in candidates do
    		local exists = false
    		if type(isfile) == "function" then
    			local okEx, res = pcall(isfile, filePath)
    			exists = okEx and res == true
    		end
    		local ready = exists
    		if not ready then
    			if not decodedBytes then
    				local decodeOk, bytes = pcall(DecodeBase64, GLOW_BASE64)
    				if decodeOk and type(bytes) == "string" and #bytes > 32 then
    					decodedBytes = bytes
    				end
    			end
    			if decodedBytes then
    				local wrote = pcall(writefile, filePath, decodedBytes)
    				ready = wrote == true
    			end
    		end
    		if ready then
    			local assetOk, uri = pcall(customAsset, filePath)
    			if assetOk and type(uri) == "string" and uri ~= "" then
    				GlowUri = uri
    				return GlowUri
    			end
    		end
    	end
    	return nil
    end

    -- 3x2 grid (768x512, 256x256 cells -> strictly <= 1024px so Roblox never clamps/scales!)
    local MOTIF_MAP: { [string]: Vector2 } = {
    	crystal = Vector2.new(0, 0),
    	frost = Vector2.new(1, 0),
    	amethyst = Vector2.new(2, 0),
    	prism = Vector2.new(0, 1),
    	filigree = Vector2.new(1, 1),
    }

    function Assets:GetMotifRect(name: string?): (Vector2, Vector2)
    	local key = string.lower(tostring(name or "crystal"))
    	local cell = MOTIF_MAP[key] or MOTIF_MAP.crystal
    	return Vector2.new(cell.X * MOTIFS_CELL_SIZE, cell.Y * MOTIFS_CELL_SIZE),
    		Vector2.new(MOTIFS_CELL_SIZE, MOTIFS_CELL_SIZE)
    end

    local MotifsUri: string? = nil
    local MotifsAttempted = false

    -- Decodes embedded 5x1 Theme Motifs PNG atlas (1280x256, 256x256 cells) -> writefile -> getcustomasset
    function Assets:GetMotifsAtlas(): string?
    	if MotifsUri then
    		return MotifsUri
    	end
    	if MotifsAttempted then
    		return nil
    	end
    	MotifsAttempted = true

    	local customAsset = GetCustomAssetFn()
    	local writefile = GetEnvFn("writefile")
    	local isfile = GetEnvFn("isfile")
    	if not (customAsset and type(writefile) == "function") then
    		return nil
    	end
    	if type(MOTIFS_BASE64) ~= "string" or #MOTIFS_BASE64 < 64 then
    		return nil
    	end

    	local hasFolders = EnsureFolders()
    	local candidates = if hasFolders
    		then {
    			string.format("%s/motifs_atlas_%s.png", ASSETS_DIR, MOTIFS_HASH),
    			string.format("veylith_motifs_%s.png", MOTIFS_HASH),
    		}
    		else { string.format("veylith_motifs_%s.png", MOTIFS_HASH) }

    	local decodedBytes: string? = nil
    	for _, filePath in candidates do
    		local exists = false
    		if type(isfile) == "function" then
    			local okEx, res = pcall(isfile, filePath)
    			exists = okEx and res == true
    		end
    		local ready = exists
    		if not ready then
    			if not decodedBytes then
    				local decodeOk, bytes = pcall(DecodeBase64, MOTIFS_BASE64)
    				if decodeOk and type(bytes) == "string" and #bytes > 64 then
    					decodedBytes = bytes
    				end
    			end
    			if decodedBytes then
    				local wrote = pcall(writefile, filePath, decodedBytes)
    				ready = wrote == true
    			end
    		end
    		if ready then
    			local assetOk, uri = pcall(customAsset, filePath)
    			if assetOk and type(uri) == "string" and uri ~= "" then
    				MotifsUri = uri
    				return MotifsUri
    			end
    		end
    	end
    	return nil
    end

    function Assets:Load(name: string, url: string, forceRefresh: boolean?): string?
    	if type(name) ~= "string" or type(url) ~= "string" or url == "" then
    		return nil
    	end

    	local resolvedUrl = url
    	if AssetBaseUrl and not url:match("^https?://") then
    		resolvedUrl = AssetBaseUrl .. url
    	end

    	local cacheKey = name .. "::" .. resolvedUrl
    	if not forceRefresh and MemoryCache[cacheKey] then
    		return MemoryCache[cacheKey]
    	end

    	local customAsset = GetCustomAssetFn()
    	local writefile = GetEnvFn("writefile")
    	local isfile = GetEnvFn("isfile")
    	if not (customAsset and type(writefile) == "function") then
    		return nil
    	end

    	local hasFolders = EnsureFolders()
    	local ext = ExtractExtension(resolvedUrl)
    	local filename = string.format("%s_%s.%s", SanitizeName(name), HashString(resolvedUrl), ext)
    	local filePath = if hasFolders then (ASSETS_DIR .. "/" .. filename) else ("veylith_" .. filename)

    	local exists = false
    	if not forceRefresh and type(isfile) == "function" then
    		local okEx, res = pcall(isfile, filePath)
    		exists = okEx and res == true
    	end

    	if not exists then
    		local downloaded, bytes = DownloadBinary(resolvedUrl)
    		if not downloaded or not bytes then
    			return nil
    		end
    		local wrote = pcall(writefile, filePath, bytes)
    		if not wrote then
    			return nil
    		end
    	end

    	local assetOk, assetUri = pcall(customAsset, filePath)
    	if assetOk and type(assetUri) == "string" and assetUri ~= "" then
    		MemoryCache[cacheKey] = assetUri
    		return assetUri
    	end
    	return nil
    end

    function Assets:Preload(assetMap: { [string]: string }, onEach: ((string, string?) -> ())?)
    	if type(assetMap) ~= "table" then
    		return
    	end
    	for name, url in assetMap do
    		task.spawn(function()
    			local uri = self:Load(name, url)
    			if onEach then
    				pcall(onEach, name, uri)
    			end
    		end)
    	end
    end

    function Assets:ApplyAsync(imageObj: ImageLabel | ImageButton, name: string, url: string, onLoaded: ((boolean) -> ())?)
    	task.spawn(function()
    		local uri = self:Load(name, url)
    		if not imageObj.Parent then
    			return
    		end
    		if uri then
    			imageObj.Image = uri
    			imageObj.Visible = true
    			if onLoaded then
    				pcall(onLoaded, true)
    			end
    		else
    			if onLoaded then
    				pcall(onLoaded, false)
    			end
    		end
    	end)
    end

    function Assets:LoadAudio(name: string, source: any, forceRefresh: boolean?, baseUrlOverride: string?): string?
    	if type(source) == "number" then
    		return "rbxassetid://" .. tostring(math.floor(source))
    	end
    	if type(source) ~= "string" then
    		return nil
    	end
    	local trimmed = source:gsub("^%s+", ""):gsub("%s+$", "")
    	if trimmed == "" then
    		return nil
    	end
    	if trimmed:match("^rbxassetid://") then
    		return trimmed
    	end
    	if trimmed:match("^%d+$") then
    		return "rbxassetid://" .. trimmed
    	end

    	local customAsset = GetCustomAssetFn()
    	local isfile = GetEnvFn("isfile")
    	local writefile = GetEnvFn("writefile")

    	-- Direct local file in executor workspace (e.g. "music/track.mp3")
    	if customAsset and type(isfile) == "function" then
    		local okEx, existsLocal = pcall(isfile, trimmed)
    		if okEx and existsLocal == true then
    			local okUri, localUri = pcall(customAsset, trimmed)
    			if okUri and type(localUri) == "string" and localUri ~= "" then
    				return localUri
    			end
    		end
    	end

    	local resolvedUrl = trimmed
    	if not resolvedUrl:match("^https?://") then
    		local base = baseUrlOverride or AssetBaseUrl or DEFAULT_HUB_REPO_URL
    		if type(base) == "string" and base ~= "" then
    			local normBase = if base:sub(-1) == "/" then base else (base .. "/")
    			local rel = resolvedUrl:gsub("^/+", "")
    			resolvedUrl = normBase .. UrlEncodePath(rel)
    		else
    			return nil
    		end
    	end

    	local cacheKey = "audio::" .. resolvedUrl
    	if not forceRefresh and MemoryCache[cacheKey] then
    		return MemoryCache[cacheKey]
    	end

    	if not (customAsset and type(writefile) == "function") then
    		warn("[Veylith Audio] Executor lacks getcustomasset/writefile for external audio: " .. tostring(name))
    		return nil
    	end

    	local hasFolders = EnsureFolders()
    	local ext = ExtractAudioExtension(resolvedUrl)
    	local shortHash = HashString(resolvedUrl)
    	local filename = string.format("vlth_%s.%s", shortHash, ext)
    	local candidates = if hasFolders
    		then {
    			AUDIO_DIR .. "/" .. filename,
    			"vlth_audio_" .. filename,
    		}
    		else { "vlth_audio_" .. filename }

    	local downloadedBytes: string? = nil
    	local diagParts: { string } = {}

    	for _, filePath in candidates do
    		local exists = false
    		if not forceRefresh and type(isfile) == "function" then
    			local okEx, res = pcall(isfile, filePath)
    			exists = okEx and res == true
    		end

    		local ready = exists
    		if not ready then
    			if not downloadedBytes then
    				local downloaded, bytes = DownloadBinary(resolvedUrl, "audio/mpeg,audio/ogg,audio/wav,audio/*,*/*;q=0.8")
    				if not downloaded or not bytes or #bytes < 128 then
    					warn("[Veylith Audio] Failed to download audio (" .. tostring(name) .. "): " .. resolvedUrl)
    					return nil
    				end
    				-- Guard against saving HTML 404/error pages as audio cache
    				if bytes:match("^%s*<") or bytes:sub(1, 20):find("404: Not Found", 1, true) then
    					warn("[Veylith Audio] Remote URL returned HTML/404 (" .. tostring(name) .. "): " .. resolvedUrl)
    					return nil
    				end
    				downloadedBytes = bytes
    			end
    			if downloadedBytes then
    				local wrote, writeErr = pcall(writefile, filePath, downloadedBytes)
    				if wrote then
    					ready = true
    					if type(isfile) == "function" then
    						local okChk, exChk = pcall(isfile, filePath)
    						if not (okChk and exChk == true) then
    							task.wait(0.05)
    						end
    					end
    				else
    					table.insert(diagParts, filePath .. " writefile=" .. tostring(writeErr))
    				end
    			end
    		end

    		if ready then
    			local assetOk, assetUri = pcall(customAsset, filePath)
    			if assetOk and type(assetUri) == "string" and assetUri ~= "" then
    				MemoryCache[cacheKey] = assetUri
    				return assetUri
    			else
    				table.insert(diagParts, filePath .. " getcustomasset=" .. tostring(assetUri))
    			end
    		end
    	end

    	local byteLen = if downloadedBytes then #downloadedBytes else -1
    	warn(string.format(
    		"[Veylith Audio] Failed to write/mount '%s' (bytes=%d, ext=%s): %s",
    		tostring(name),
    		byteLen,
    		ext,
    		table.concat(diagParts, " | ")
    	))
    	return nil
    end

    function Assets:DiscoverGitHubAudio(spec: any?): { { Title: string, Artist: string, Source: string, FileName: string? } }
    	local opts: { [string]: any } = {}
    	if type(spec) == "string" then
    		if spec:match("^https?://") then
    			opts.BaseUrl = spec
    		else
    			local ownerRepo, branchPart = spec:match("^([^@]+)@(.+)$")
    			local repoSpec = ownerRepo or spec
    			local own, rep = repoSpec:match("^([^/]+)/([^/]+)$")
    			if own and rep then
    				opts.Owner = own
    				opts.Repo = rep
    				if branchPart then
    					opts.Branch = branchPart
    				end
    			else
    				opts.Path = spec
    			end
    		end
    	elseif type(spec) == "table" then
    		opts = spec
    	end

    	local rawPath = tostring(opts.Path or "assets/sts"):gsub("^/+", ""):gsub("/+$", "")
    	if rawPath == "" then
    		rawPath = "assets/sts"
    	end

    	local baseUrl: string? = opts.BaseUrl or AssetBaseUrl or DEFAULT_HUB_REPO_URL
    	local owner: string? = opts.Owner
    	local repo: string? = opts.Repo
    	local branch: string = tostring(opts.Branch or "main")

    	if type(opts.GitHub) == "string" and opts.GitHub ~= "" then
    		local gh = opts.GitHub
    		local o1, r1, b1 = gh:match("^([^/]+)/([^/@]+)@(.+)$")
    		if o1 and r1 then
    			owner = o1
    			repo = r1
    			branch = b1
    		else
    			local o2, r2 = gh:match("^([^/]+)/([^/]+)$")
    			if o2 and r2 then
    				owner = o2
    				repo = r2
    			end
    		end
    	elseif type(repo) == "string" and repo:find("/", 1, true) and not owner then
    		local o3, r3 = repo:match("^([^/]+)/([^/]+)$")
    		if o3 and r3 then
    			owner = o3
    			repo = r3
    		end
    	end

    	if (not owner or not repo) and type(baseUrl) == "string" then
    		local o1, r1, b1 = baseUrl:match("raw%.githubusercontent%.com/([^/]+)/([^/]+)/([^/]+)")
    		if o1 and r1 then
    			owner = o1
    			repo = r1
    			branch = b1 or branch
    		else
    			local o2, r2, b2 = baseUrl:match("github%.com/([^/]+)/([^/]+)/tree/([^/]+)")
    			if o2 and r2 then
    				owner = o2
    				repo = r2
    				branch = b2 or branch
    			else
    				local o3, r3 = baseUrl:match("github%.com/([^/]+)/([^/]+)")
    				if o3 and r3 then
    					owner = o3
    					repo = r3:gsub("%.git$", "")
    				end
    			end
    		end
    	end

    	local rawBase: string? = nil
    	if owner and repo then
    		rawBase = string.format("https://raw.githubusercontent.com/%s/%s/%s/", owner, repo, branch)
    	elseif type(baseUrl) == "string" and baseUrl ~= "" then
    		rawBase = if baseUrl:sub(-1) == "/" then baseUrl else (baseUrl .. "/")
    	end

    	local cacheKey = string.format("%s|%s|%s|%s|%s", tostring(owner), tostring(repo), branch, rawPath, tostring(rawBase))
    	if not opts.ForceRefresh and DiscoveryCache[cacheKey] then
    		return table.clone(DiscoveryCache[cacheKey])
    	end

    	local tracks: { { Title: string, Artist: string, Source: string, FileName: string? } } = {}
    	local defaultArtist = tostring(opts.Artist or "Veylith OST")

    	-- 1. Try manifest.json first (raw.githubusercontent.com: fast, no GitHub API rate limit, preserves custom Titles)
    	if rawBase then
    		local manifestUrl = rawBase .. UrlEncodePath(rawPath .. "/manifest.json") .. "?t=" .. tostring(os.time())
    		local okMan, body = DownloadText(manifestUrl)
    		if okMan and body then
    			local okJson, decoded = pcall(HttpService.JSONDecode, HttpService, body)
    			if okJson and type(decoded) == "table" then
    				local rawList = decoded.Tracks or decoded.tracks or decoded
    				if type(rawList) == "table" then
    					for _, entry in rawList do
    						if type(entry) == "string" and entry ~= "" then
    							local src = if entry:match("^https?://") or entry:match("^rbxassetid://")
    								then entry
    								else (rawBase .. UrlEncodePath(rawPath .. "/" .. entry))
    							table.insert(tracks, {
    								Title = FormatTrackTitle(entry),
    								Artist = defaultArtist,
    								Source = src,
    								FileName = entry,
    							})
    						elseif type(entry) == "table" then
    							local rawSrc = entry.Source or entry.source or entry.Url or entry.url or entry.File or entry.file
    							if type(rawSrc) == "string" and rawSrc ~= "" then
    								local src = if rawSrc:match("^https?://") or rawSrc:match("^rbxassetid://") or rawSrc:match("^%d+$")
    									then rawSrc
    									else (rawBase .. UrlEncodePath(rawPath .. "/" .. rawSrc))
    								table.insert(tracks, {
    									Title = tostring(entry.Title or entry.title or entry.Name or entry.name or FormatTrackTitle(rawSrc)),
    									Artist = tostring(entry.Artist or entry.artist or defaultArtist),
    									Source = src,
    									FileName = tostring(entry.File or entry.file or rawSrc),
    								})
    							elseif type(rawSrc) == "number" then
    								table.insert(tracks, {
    									Title = tostring(entry.Title or entry.title or entry.Name or entry.name or ("Track " .. tostring(rawSrc))),
    									Artist = tostring(entry.Artist or entry.artist or defaultArtist),
    									Source = "rbxassetid://" .. tostring(math.floor(rawSrc)),
    									FileName = tostring(rawSrc),
    								})
    							end
    						end
    					end
    				end
    			end
    		end
    	end

    	-- 2. Fallback: GitHub Contents API (auto-discovers every .mp3/.ogg/.wav/.flac dropped into assets/sts/)
    	if #tracks == 0 and owner and repo then
    		local apiUrl = string.format(
    			"https://api.github.com/repos/%s/%s/contents/%s?ref=%s",
    			owner,
    			repo,
    			UrlEncodePath(rawPath),
    			branch
    		)
    		local okApi, body = DownloadText(apiUrl)
    		if okApi and body then
    			local okJson, decoded = pcall(HttpService.JSONDecode, HttpService, body)
    			if okJson and type(decoded) == "table" then
    				local items: { any } = {}
    				for _, entry in decoded do
    					if type(entry) == "table" and entry.type == "file" and type(entry.name) == "string" then
    						if IsSupportedAudioFile(entry.name) then
    							table.insert(items, entry)
    						end
    					end
    				end
    				table.sort(items, function(a, b)
    					return string.lower(tostring(a.name)) < string.lower(tostring(b.name))
    				end)
    				for _, entry in items do
    					local fname = tostring(entry.name)
    					local encodedUrl = (rawBase or "") .. UrlEncodePath(rawPath .. "/" .. fname)
    					local dlUrl = if rawBase
    						then encodedUrl
    						elseif type(entry.download_url) == "string" and entry.download_url ~= "" then entry.download_url
    						else encodedUrl
    					table.insert(tracks, {
    						Title = FormatTrackTitle(fname),
    						Artist = defaultArtist,
    						Source = dlUrl,
    						FileName = fname,
    					})
    				end
    			end
    		end
    	end

    	if #tracks > 0 then
    		DiscoveryCache[cacheKey] = tracks
    	end
    	return table.clone(tracks)
    end

    function Assets:ClearMemoryCache()
    	table.clear(MemoryCache)
    	table.clear(DiscoveryCache)
    	table.clear(WarnedIcons)
    	AtlasUri = nil
    	AtlasAttempted = false
    	GlowUri = nil
    	GlowAttempted = false
    	MotifsUri = nil
    	MotifsAttempted = false
    end

    return Assets
  end

  -- ============================================================================
  -- Module: src/Core
  -- ============================================================================
  __vlth_modules["src/Core"] = function(...)
    -- Veylith (VLTH) :: Core Primitives, Maid, Safe ScreenGui Parenting, Living Gradients & PNG Atlas Icons
    -- Zero Unicode emoji anywhere: uses crisp PNG sprite atlas (ScaleType = Stretch) with clean geometric Studio fallback.

    local Import = ...
    local Theme = Import("src/Theme")
    local Animations = Import("src/Animations")
    local Assets = Import("src/Assets")

    local Players = game:GetService("Players")
    local CoreGui = game:GetService("CoreGui")
    local GuiService = game:GetService("GuiService")
    local UserInputService = game:GetService("UserInputService")
    local RunService = game:GetService("RunService")

    local Core: { [string]: any } = {
    	Theme = Theme,
    	Animations = Animations,
    	Assets = Assets,
    	UIS = UserInputService,
    	GuiService = GuiService,
    	RunService = RunService,
    	Players = Players,
    	Version = "1.4tH",
    	IsUnloading = false,
    }

    ----------------------------------------------------------------------------------------------------
    -- Maid (Resource & Connection Janitor)
    ----------------------------------------------------------------------------------------------------

    local Maid = {}
    Maid.__index = Maid
    Core.Maid = Maid

    export type MaidObject = {
    	_tasks: { any },
    	Give: (self: MaidObject, item: any) -> any,
    	Remove: (self: MaidObject, item: any) -> (),
    	Clean: (self: MaidObject) -> (),
    }

    function Maid.new(): MaidObject
    	return setmetatable({ _tasks = {} }, Maid) :: any
    end

    function Maid:Give(item: any): any
    	if item ~= nil then
    		table.insert(self._tasks, item)
    	end
    	return item
    end

    function Maid:Remove(item: any)
    	local idx = table.find(self._tasks, item)
    	if idx then
    		table.remove(self._tasks, idx)
    	end
    end

    function Maid:Clean()
    	local tasks = self._tasks
    	self._tasks = {}
    	for i = #tasks, 1, -1 do
    		local t = tasks[i]
    		local kind = typeof(t)
    		if kind == "RBXScriptConnection" then
    			pcall(t.Disconnect, t)
    		elseif kind == "Instance" then
    			if t:IsA("Tween") then
    				pcall(t.Cancel, t)
    			else
    				pcall(t.Destroy, t)
    			end
    		elseif kind == "function" then
    			pcall(t)
    		elseif kind == "thread" then
    			pcall(task.cancel, t)
    		elseif kind == "table" then
    			if type(t.Clean) == "function" then
    				pcall(t.Clean, t)
    			elseif type(t.Destroy) == "function" then
    				pcall(t.Destroy, t)
    			elseif type(t.Disconnect) == "function" then
    				pcall(t.Disconnect, t)
    			end
    		end
    	end
    end

    Core.RootMaid = Maid.new()

    ----------------------------------------------------------------------------------------------------
    -- Security Helpers (Random GUI Names, Safe Parenting, Frozen Proxies)
    ----------------------------------------------------------------------------------------------------

    local SCRIPT_ENV = getfenv()

    local function GetEnvFn(name: string): any
    	if type(SCRIPT_ENV) == "table" then
    		local v = (SCRIPT_ENV :: any)[name]
    		if v ~= nil then
    			return v
    		end
    	end
    	local ok0, env0 = pcall(function()
    		return getfenv(0)
    	end)
    	if ok0 and type(env0) == "table" then
    		local v = (env0 :: any)[name]
    		if v ~= nil then
    			return v
    		end
    	end
    	return nil
    end
    Core.GetEnvFn = GetEnvFn

    local CHARSET = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local rng = Random.new(os.clock() * 100000 % 2147483647)

    function Core.RandomId(len: number?): string
    	local length = len or 14
    	local buf = table.create(length)
    	for i = 1, length do
    		local idx = rng:NextInteger(1, #CHARSET)
    		buf[i] = string.sub(CHARSET, idx, idx)
    	end
    	return table.concat(buf)
    end

    local function GetGuiParent(): Instance
    	local gethui = GetEnvFn("gethui")
    	if type(gethui) == "function" then
    		local ok, hui = pcall(gethui)
    		if ok and typeof(hui) == "Instance" then
    			return hui
    		end
    	end

    	local coreOk, coreTarget = pcall(function()
    		local probe = Instance.new("Folder")
    		probe.Name = Core.RandomId(8)
    		probe.Parent = CoreGui
    		probe:Destroy()
    		return CoreGui
    	end)
    	if coreOk and typeof(coreTarget) == "Instance" then
    		return coreTarget
    	end

    	local lp = Players.LocalPlayer
    	if lp then
    		return lp:WaitForChild("PlayerGui")
    	end
    	return CoreGui
    end

    -- Every ScreenGui created anywhere in Veylith is automatically tracked in Core.RootMaid
    -- so Unload destroys EVERY single GUI layer synchronously with zero leftovers.
    function Core.CreateScreenGui(displayOrder: number?): ScreenGui
    	local gui = Instance.new("ScreenGui")
    	gui.Name = Core.RandomId(16)
    	gui.DisplayOrder = displayOrder or 120
    	gui.ResetOnSpawn = false
    	gui.IgnoreGuiInset = true
    	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    	local syn = GetEnvFn("syn")
    	if type(syn) == "table" and type(syn.protect_gui) == "function" then
    		pcall(syn.protect_gui, gui)
    	end

    	gui.Parent = GetGuiParent()
    	Core.RootMaid:Give(gui)
    	return gui
    end

    function Core.FreezeApi<T>(tbl: T): T
    	return table.freeze(tbl :: any) :: any
    end

    ----------------------------------------------------------------------------------------------------
    -- Utilities (Fire, Await, LayoutOrder, Key/Color Parsing)
    ----------------------------------------------------------------------------------------------------

    local layoutOrder = 0
    function Core.NextOrder(): number
    	layoutOrder += 1
    	return layoutOrder
    end

    function Core.Fire(fn: ((...any) -> ...any)?, ...: any)
    	if type(fn) ~= "function" then
    		return
    	end
    	local args = table.pack(...)
    	task.spawn(function()
    		local ok, err = pcall(fn, table.unpack(args, 1, args.n))
    		if not ok then
    			warn("[Veylith] Callback error: " .. tostring(err))
    		end
    	end)
    end

    function Core.Await(setup: ((...any) -> ()) -> ()): ...any
    	local thread = coroutine.running()
    	local done = false
    	local immediate: { [number]: any, n: number }? = nil
    	local yielded = false

    	local function resolve(...: any)
    		if done then
    			return
    		end
    		done = true
    		if yielded then
    			task.spawn(thread, ...)
    		else
    			immediate = table.pack(...)
    		end
    	end

    	setup(resolve)
    	if immediate then
    		return table.unpack(immediate, 1, immediate.n)
    	end
    	yielded = true
    	return coroutine.yield()
    end

    function Core.IsPointer(input: InputObject): boolean
    	return input.UserInputType == Enum.UserInputType.MouseButton1
    		or input.UserInputType == Enum.UserInputType.Touch
    end

    function Core.ToKey(value: any): (Enum.KeyCode | Enum.UserInputType)?
    	if value == nil or value == false or value == "" or value == "None" then
    		return nil
    	end
    	if typeof(value) == "EnumItem" then
    		if value.EnumType == Enum.KeyCode or value.EnumType == Enum.UserInputType then
    			return value :: any
    		end
    		return nil
    	end
    	if type(value) == "string" then
    		local clean = value:gsub("^Enum%.KeyCode%.", ""):gsub("^Enum%.UserInputType%.", "")
    		local okKey, keyItem = pcall(function()
    			return (Enum.KeyCode :: any)[clean]
    		end)
    		if okKey and keyItem then
    			return keyItem
    		end
    		local okMouse, mouseItem = pcall(function()
    			return (Enum.UserInputType :: any)[clean]
    		end)
    		if okMouse and mouseItem then
    			return mouseItem
    		end
    	end
    	return nil
    end

    function Core.KeyLabel(key: (Enum.KeyCode | Enum.UserInputType)?): string
    	if not key then
    		return "None"
    	end
    	local name = key.Name
    	local aliases: { [string]: string } = {
    		RightShift = "RShift",
    		LeftShift = "LShift",
    		RightControl = "RCtrl",
    		LeftControl = "LCtrl",
    		RightAlt = "RAlt",
    		LeftAlt = "LAlt",
    		MouseButton1 = "LMB",
    		MouseButton2 = "RMB",
    		MouseButton3 = "MMB",
    		Backquote = "`",
    	}
    	return aliases[name] or name
    end

    function Core.ToColor(value: any, fallback: Color3?): Color3
    	if typeof(value) == "Color3" then
    		return value
    	end
    	if type(value) == "string" then
    		local hex = value:gsub("^#", "")
    		if #hex == 6 then
    			local r = tonumber(hex:sub(1, 2), 16)
    			local g = tonumber(hex:sub(3, 4), 16)
    			local b = tonumber(hex:sub(5, 6), 16)
    			if r and g and b then
    				return Color3.fromRGB(r, g, b)
    			end
    		end
    	elseif type(value) == "table" then
    		if type(value.R) == "number" and type(value.G) == "number" and type(value.B) == "number" then
    			return Color3.new(value.R, value.G, value.B)
    		elseif type(value[1]) == "number" and type(value[2]) == "number" and type(value[3]) == "number" then
    			return Color3.fromRGB(value[1], value[2], value[3])
    		end
    	end
    	return fallback or Theme.Current.Accent
    end

    function Core.ColorToHex(c: Color3): string
    	return string.format(
    		"#%02X%02X%02X",
    		math.clamp(math.round(c.R * 255), 0, 255),
    		math.clamp(math.round(c.G * 255), 0, 255),
    		math.clamp(math.round(c.B * 255), 0, 255)
    	)
    end

    ----------------------------------------------------------------------------------------------------
    -- Living Gradients & Subtle Shimmer Loop (Single shared Heartbeat connection in Core.RootMaid)
    ----------------------------------------------------------------------------------------------------

    type LivingEntry = {
    	Target: Instance,
    	Mode: string, -- "rotate" | "frame_rotate" | "organic_shimmer" | "wander" | "breathe"
    	Speed: number,
    	Base: number,
    	Amp: number,
    	Phase: number,
    	FreqA: number,
    	FreqB: number,
    	FreqC: number,
    	Paused: boolean,
    }

    type ParticleEntry = {
    	Dot: Frame,
    	Layer: Frame,
    	XBase: number,
    	YBase: number,
    	YPos: number,
    	SpeedY: number,
    	SwayAmp: number,
    	SwayFreq: number,
    	TwinkleFreq: number,
    	Phase: number,
    	PeakTrans: number,
    	IsActive: (() -> boolean)?,
    }

    local livingEntries: { LivingEntry } = {}
    local livingByTarget: { [Instance]: LivingEntry } = setmetatable({}, { __mode = "k" }) :: any
    local particleEntries: { ParticleEntry } = {}
    local livingConn: RBXScriptConnection? = nil
    local livingClock = 0

    local function EnsureLivingLoop()
    	if livingConn then
    		return
    	end
    	livingConn = RunService.Heartbeat:Connect(function(dt: number)
    		if #livingEntries == 0 and #particleEntries == 0 then
    			return
    		end
    		livingClock += dt
    		local t = livingClock

    		for i = #livingEntries, 1, -1 do
    			local e = livingEntries[i]
    			local inst = e.Target
    			if not inst.Parent then
    				livingByTarget[inst] = nil
    				table.remove(livingEntries, i)
    			elseif not e.Paused then
    				if e.Mode == "rotate" then
    					-- Organic wandering rotation instead of uniform mechanical spinning
    					local grad = inst :: UIGradient
    					local drift = e.Base + t * e.Speed + 18 * math.sin(t * e.FreqA + e.Phase)
    					grad.Rotation = drift % 360
    				elseif e.Mode == "frame_rotate" then
    					local frameTarget = inst :: GuiObject
    					frameTarget.Rotation = (e.Base + t * e.Speed) % 360
    				elseif e.Mode == "organic_shimmer" then
    					local grad = inst :: UIGradient
    					local rot = e.Base
    						+ 42 * math.sin(t * e.FreqA + e.Phase)
    						+ 24 * math.cos(t * e.FreqB + e.Phase * 1.7)
    						+ 13 * math.sin(t * e.FreqC - e.Phase * 0.6)
    					local ox = 0.28 * math.sin(t * (e.FreqA * 1.15) + e.Phase) + 0.16 * math.cos(t * e.FreqB)
    					local oy = 0.24 * math.cos(t * (e.FreqC * 0.65) - e.Phase) + 0.14 * math.sin(t * e.FreqB * 1.1)
    					grad.Rotation = rot
    					grad.Offset = Vector2.new(ox, oy)
    				elseif e.Mode == "wander" then
    					-- Independent non-repeating multi-sine shimmer for buttons & highlights
    					local grad = inst :: UIGradient
    					local ox = (0.58 * math.sin(t * e.FreqA + e.Phase) + 0.42 * math.cos(t * e.FreqB + e.Phase * 1.37)) * e.Amp
    					local oy = (0.35 * math.sin(t * e.FreqC - e.Phase * 0.8)) * e.Amp
    					local rot = e.Base + 14 * math.sin(t * e.FreqB * 0.7 + e.Phase)
    					grad.Offset = Vector2.new(ox, oy)
    					grad.Rotation = rot
    				elseif e.Mode == "breathe" then
    					local wave = 0.5 + 0.5 * math.sin(t * e.Speed + e.Phase)
    					local val = e.Base + wave * e.Amp
    					if inst:IsA("ImageLabel") or inst:IsA("ImageButton") then
    						inst.ImageTransparency = val
    					else
    						local guiTarget = inst :: GuiObject
    						guiTarget.BackgroundTransparency = val
    					end
    				end
    			end
    		end

    		local activeMotif = string.lower(tostring(Theme.Current.Motif or "crystal"))
    		for i = #particleEntries, 1, -1 do
    			local p = particleEntries[i]
    			if not p.Dot.Parent or not p.Layer.Parent then
    				table.remove(particleEntries, i)
    			elseif activeMotif == "none" then
    				p.Dot.BackgroundTransparency = 1
    			elseif p.IsActive == nil or p.IsActive() then
    				if activeMotif == "frost" then
    					-- SapphireFrost: gently falling snow/frost flakes with graceful horizontal sway
    					p.YPos += p.SpeedY * 0.78 * dt
    					if p.YPos > 1.06 then
    						p.YPos = -0.06
    						p.XBase = rng:NextNumber(0.06, 0.94)
    					end
    					local x = math.clamp(p.XBase + math.sin(t * p.SwayFreq * 0.9 + p.Phase) * (p.SwayAmp * 1.85), 0.02, 0.98)
    					p.Dot.Position = UDim2.fromScale(x, p.YPos)
    					p.Dot.Rotation = (t * 28 + p.Phase * 15) % 360
    					local edgeAlpha = math.clamp(math.min(p.YPos / 0.20, (1 - p.YPos) / 0.20), 0, 1)
    					local shimmer = 0.78 + 0.22 * math.sin(t * 2.4 + p.Phase)
    					p.Dot.BackgroundTransparency = 1 - (1 - p.PeakTrans) * edgeAlpha * shimmer
    				elseif activeMotif == "filigree" then
    					-- ObsidianGold: weightless golden dust slowly drifting in mid-air
    					local x = math.clamp(
    						p.XBase + math.sin(t * p.SwayFreq * 0.45 + p.Phase) * (p.SwayAmp * 2.1),
    						0.04,
    						0.96
    					)
    					local y = math.clamp(
    						p.YBase + math.cos(t * p.SwayFreq * 0.36 + p.Phase * 1.37) * 0.085,
    						0.06,
    						0.94
    					)
    					p.Dot.Position = UDim2.fromScale(x, y)
    					p.Dot.Rotation = 45
    					local gleam = 0.35 + 0.65 * (0.5 + 0.5 * math.sin(t * p.TwinkleFreq * 0.85 + p.Phase))
    					p.Dot.BackgroundTransparency = 1 - (1 - p.PeakTrans) * gleam
    				elseif activeMotif == "amethyst" or activeMotif == "prism" then
    					-- AmethystShard / EmeraldPrism: stationary crystal glints flaring & fading in place
    					local x = math.clamp(p.XBase + math.sin(t * 0.42 + p.Phase) * 0.008, 0.04, 0.96)
    					local y = math.clamp(p.YBase + math.cos(t * 0.38 + p.Phase) * 0.010, 0.06, 0.94)
    					p.Dot.Position = UDim2.fromScale(x, y)
    					p.Dot.Rotation = (45 + math.sin(t * 0.7 + p.Phase) * 20) % 360
    					local wave = math.max(0, math.sin(t * p.TwinkleFreq + p.Phase))
    					local flare = wave * wave * (0.65 + 0.35 * wave)
    					p.Dot.BackgroundTransparency = 1 - (1 - math.max(0.28, p.PeakTrans - 0.14)) * flare
    				else
    					-- CrimsonCrystal (default): gently rising ruby embers
    					p.YPos -= p.SpeedY * dt
    					if p.YPos < -0.06 then
    						p.YPos = 1.06
    						p.XBase = rng:NextNumber(0.06, 0.94)
    					end
    					local x = math.clamp(p.XBase + math.sin(t * p.SwayFreq + p.Phase) * p.SwayAmp, 0.02, 0.98)
    					p.Dot.Position = UDim2.fromScale(x, p.YPos)
    					p.Dot.Rotation = 0
    					local edgeAlpha = math.clamp(math.min(p.YPos / 0.22, (1 - p.YPos) / 0.22), 0, 1)
    					local twinkle = 0.75 + 0.25 * math.sin(t * 2.1 + p.Phase)
    					p.Dot.BackgroundTransparency = 1 - (1 - p.PeakTrans) * edgeAlpha * twinkle
    				end
    			end
    		end
    	end)
    	Core.RootMaid:Give(function()
    		if livingConn then
    			livingConn:Disconnect()
    			livingConn = nil
    		end
    		table.clear(livingEntries)
    		table.clear(livingByTarget)
    		table.clear(particleEntries)
    	end)
    end

    function Core.AddLivingGradient(grad: UIGradient, mode: string, speed: number?, base: number?, amp: number?, phase: number?)
    	EnsureLivingLoop()
    	local actualMode = if mode == "sweep" then "wander" else mode
    	local seed = if phase ~= nil then phase else rng:NextNumber(0, 62.83)
    	local jitter = rng:NextNumber(0.84, 1.18)
    	local baseSpeed = speed or 16
    	local entry: LivingEntry = {
    		Target = grad,
    		Mode = actualMode,
    		Speed = baseSpeed * jitter,
    		Base = base or grad.Rotation,
    		Amp = amp or 0.45,
    		Phase = seed,
    		FreqA = 0.53 * jitter,
    		FreqB = 0.97 * jitter,
    		FreqC = 1.43 * jitter,
    		Paused = false,
    	}
    	table.insert(livingEntries, entry)
    	livingByTarget[grad] = entry
    end

    function Core.SetLivingPaused(target: Instance, paused: boolean)
    	local entry = livingByTarget[target]
    	if entry then
    		entry.Paused = paused == true
    	end
    end

    function Core.AddBreathingGlow(guiObj: GuiObject, minTrans: number, maxTrans: number, speed: number?, phase: number?)
    	EnsureLivingLoop()
    	local entry: LivingEntry = {
    		Target = guiObj,
    		Mode = "breathe",
    		Speed = speed or 2.0,
    		Base = minTrans,
    		Amp = maxTrans - minTrans,
    		Phase = if phase ~= nil then phase else rng:NextNumber(0, 62.83),
    		FreqA = 1,
    		FreqB = 1,
    		FreqC = 1,
    		Paused = false,
    	}
    	table.insert(livingEntries, entry)
    	livingByTarget[guiObj] = entry
    end

    function Core.AddLivingRotation(guiObj: GuiObject, speed: number?, baseRot: number?)
    	EnsureLivingLoop()
    	local entry: LivingEntry = {
    		Target = guiObj,
    		Mode = "frame_rotate",
    		Speed = speed or 14,
    		Base = baseRot or guiObj.Rotation,
    		Amp = 0,
    		Phase = 0,
    		FreqA = 1,
    		FreqB = 1,
    		FreqC = 1,
    		Paused = false,
    	}
    	table.insert(livingEntries, entry)
    	livingByTarget[guiObj] = entry
    end

    function Core.AddOrganicShimmer(grad: UIGradient, baseRot: number?, phase: number?)
    	EnsureLivingLoop()
    	local seed = if phase ~= nil then phase else rng:NextNumber(0, 62.83)
    	local jitter = rng:NextNumber(0.88, 1.14)
    	local entry: LivingEntry = {
    		Target = grad,
    		Mode = "organic_shimmer",
    		Speed = 1,
    		Base = baseRot or grad.Rotation,
    		Amp = 1,
    		Phase = seed,
    		FreqA = 0.73 * jitter,
    		FreqB = 1.19 * jitter,
    		FreqC = 1.87 * jitter,
    		Paused = false,
    	}
    	table.insert(livingEntries, entry)
    	livingByTarget[grad] = entry
    end

    ----------------------------------------------------------------------------------------------------
    -- Instance Builders & Crystal Decorators
    ----------------------------------------------------------------------------------------------------

    function Core.New(className: string, props: { [string]: any }?, children: { Instance }?): any
    	local inst = Instance.new(className)
    	if inst:IsA("GuiObject") then
    		inst.BorderSizePixel = 0
    	end
    	local parent: Instance? = nil
    	local themeBind: { [string]: any }? = nil
    	if props then
    		local target: any = inst
    		for k, v in props do
    			if k == "Parent" then
    				parent = v
    			elseif k == "Theme" then
    				themeBind = v
    			else
    				target[k] = v
    			end
    		end
    	end
    	if themeBind then
    		Theme:Bind(inst, themeBind)
    	end
    	if children then
    		for _, child in children do
    			child.Parent = inst
    		end
    	end
    	if parent then
    		inst.Parent = parent
    	end
    	return inst
    end

    function Core.Text(props: { [string]: any }): TextLabel
    	local base: { [string]: any } = {
    		BackgroundTransparency = 1,
    		Font = Enum.Font.Gotham,
    		TextSize = 14,
    		TextXAlignment = Enum.TextXAlignment.Left,
    		TextYAlignment = Enum.TextYAlignment.Center,
    		Theme = { TextColor3 = "Text" },
    	}
    	for k, v in props do
    		base[k] = v
    	end
    	return Core.New("TextLabel", base)
    end

    function Core.Corner(parent: Instance, radius: number?): UICorner
    	return Core.New("UICorner", {
    		CornerRadius = UDim.new(0, radius or 8),
    		Parent = parent,
    	})
    end

    function Core.Padding(parent: Instance, top: number, right: number?, bottom: number?, left: number?): UIPadding
    	local r = right or top
    	local b = bottom or top
    	local l = left or r
    	return Core.New("UIPadding", {
    		PaddingTop = UDim.new(0, top),
    		PaddingRight = UDim.new(0, r),
    		PaddingBottom = UDim.new(0, b),
    		PaddingLeft = UDim.new(0, l),
    		Parent = parent,
    	})
    end

    function Core.List(parent: Instance, padding: number?, direction: Enum.FillDirection?, hAlign: Enum.HorizontalAlignment?, vAlign: Enum.VerticalAlignment?): UIListLayout
    	return Core.New("UIListLayout", {
    		SortOrder = Enum.SortOrder.LayoutOrder,
    		Padding = UDim.new(0, padding or 8),
    		FillDirection = direction or Enum.FillDirection.Vertical,
    		HorizontalAlignment = hAlign or Enum.HorizontalAlignment.Left,
    		VerticalAlignment = vAlign or Enum.VerticalAlignment.Top,
    		Parent = parent,
    	})
    end

    function Core.Stroke(parent: Instance, colorKey: any?, thickness: number?, transparency: number?): UIStroke
    	return Core.New("UIStroke", {
    		Thickness = thickness or 1,
    		Transparency = transparency or 0,
    		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    		Theme = { Color = colorKey or "Stroke" },
    		Parent = parent,
    	})
    end

    function Core.CrystalStroke(parent: Instance, thickness: number?, rotation: number?, transparency: number?, livingSpeed: number?): (UIStroke, UIGradient)
    	local stroke = Core.New("UIStroke", {
    		Thickness = thickness or 1,
    		Transparency = transparency or 0.1,
    		Color = Color3.fromRGB(255, 255, 255),
    		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    		Parent = parent,
    	})
    	local grad = Core.New("UIGradient", {
    		Rotation = rotation or 135,
    		Parent = stroke,
    	})
    	Theme:BindGradient(grad, function(p)
    		return Theme:CrystalSequence(p)
    	end)
    	if livingSpeed and livingSpeed ~= 0 then
    		Core.AddLivingGradient(grad, "rotate", livingSpeed, rotation or 135)
    	end
    	return stroke, grad
    end

    -- Soft Crystal Facet Glass Reflection:
    -- * Zero rotated child Frames -> NEVER inflates AutomaticSize bounding boxes on Modals/Banners/Toasts!
    -- * Both layers are full-area (1,1) UICorner-matched Frames using angled UIGradient transparency bands,
    --   so 4 corners clip cleanly, rectangular beam edges never appear, and ZIndex stays strictly at 1 behind content.
    function Core.AddCrystalFacets(parent: GuiObject, cornerRadius: number?, subtleOnly: boolean?): Frame
    	local radius = cornerRadius or 12
    	local layer = Core.New("Frame", {
    		Name = "CrystalFacets",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ClipsDescendants = true,
    		ZIndex = 1,
    		Parent = parent,
    	})
    	Core.Corner(layer, radius)

    	-- 1) Delicate full-area rounded glass ambient tint (strictly obeys parent UICorner)
    	local ambientSheen = Core.New("Frame", {
    		Name = "AmbientGlass",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		BackgroundTransparency = 0,
    		ZIndex = 1,
    		Parent = layer,
    	})
    	Core.Corner(ambientSheen, radius)
    	local ambientGrad = Core.New("UIGradient", {
    		Rotation = 135,
    		Transparency = NumberSequence.new({
    			NumberSequenceKeypoint.new(0.00, if subtleOnly then 0.945 else 0.93),
    			NumberSequenceKeypoint.new(0.35, 0.982),
    			NumberSequenceKeypoint.new(0.72, 0.992),
    			NumberSequenceKeypoint.new(1.00, if subtleOnly then 0.955 else 0.94),
    		}),
    		Parent = ambientSheen,
    	})
    	Theme:BindGradient(ambientGrad, function(p)
    		return ColorSequence.new({
    			ColorSequenceKeypoint.new(0.0, p.AccentGlow),
    			ColorSequenceKeypoint.new(0.42, p.Accent),
    			ColorSequenceKeypoint.new(1.0, p.AccentDark),
    		})
    	end)

    	-- 2) Soft diagonal crystal reflex via pure UIGradient band (Rotation = 0 Frame -> zero geometry overflow!)
    	local reflex = Core.New("Frame", {
    		Name = "GlassReflex",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		BackgroundTransparency = 0,
    		ZIndex = 1,
    		Parent = layer,
    	})
    	Core.Corner(reflex, radius)
    	local peakTrans = if subtleOnly then 0.964 else 0.948
    	local reflexGrad = Core.New("UIGradient", {
    		Rotation = 148,
    		Transparency = NumberSequence.new({
    			NumberSequenceKeypoint.new(0.00, 1.00),
    			NumberSequenceKeypoint.new(0.35, 1.00),
    			NumberSequenceKeypoint.new(0.50, peakTrans),
    			NumberSequenceKeypoint.new(0.65, 1.00),
    			NumberSequenceKeypoint.new(1.00, 1.00),
    		}),
    		Parent = reflex,
    	})
    	Theme:BindGradient(reflexGrad, function(p)
    		return ColorSequence.new({
    			ColorSequenceKeypoint.new(0.0, p.Accent),
    			ColorSequenceKeypoint.new(0.5, p.AccentGlow),
    			ColorSequenceKeypoint.new(1.0, p.Accent),
    		})
    	end)
    	Core.AddLivingGradient(reflexGrad, "wander", 0.45, 148, if subtleOnly then 0.22 else 0.28)

    	return layer
    end

    -- Soft radial circular glow (uses embedded glow_radial.png via getcustomasset, with clean Studio Frame fallback)
    function Core.Glow(
    	parent: Instance,
    	size: number | UDim2,
    	colorKey: any?,
    	transparency: number?,
    	zIndex: number?,
    	props: { [string]: any }?
    ): GuiObject
    	local dim = if typeof(size) == "UDim2" then size else UDim2.fromOffset(size :: number, size :: number)
    	local trans = transparency or 0.62
    	local glowUri = Assets:GetRadialGlow()
    	local targetObj: GuiObject

    	if glowUri then
    		local imgProps: { [string]: any } = {
    			Name = "RadialGlow",
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Position = UDim2.fromScale(0.5, 0.5),
    			Size = dim,
    			BackgroundTransparency = 1,
    			Image = glowUri,
    			ImageTransparency = trans,
    			ScaleType = Enum.ScaleType.Stretch,
    			Active = false,
    			ZIndex = zIndex or 1,
    			Theme = { ImageColor3 = colorKey or "Accent" },
    			Parent = parent,
    		}
    		if props then
    			for k, v in props do
    				imgProps[k] = v
    			end
    		end
    		targetObj = Core.New("ImageLabel", imgProps)
    	else
    		local fallbackTrans = if trans >= 0.99 then 1 else math.clamp(trans + 0.18, 0.72, 0.95)
    		local frameProps: { [string]: any } = {
    			Name = "RadialGlowFallback",
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Position = UDim2.fromScale(0.5, 0.5),
    			Size = dim,
    			BackgroundTransparency = fallbackTrans,
    			Active = false,
    			ZIndex = zIndex or 1,
    			Theme = { BackgroundColor3 = colorKey or "Accent" },
    			Parent = parent,
    		}
    		if props then
    			for k, v in props do
    				frameProps[k] = v
    			end
    		end
    		targetObj = Core.New("Frame", frameProps)
    		Core.Corner(targetObj, 999)
    	end
    	return targetObj
    end

    function Core.SetGlowTransparency(glowObj: GuiObject, trans: number, animate: boolean?)
    	local isImg = glowObj:IsA("ImageLabel") or glowObj:IsA("ImageButton")
    	local prop = if isImg then "ImageTransparency" else "BackgroundTransparency"
    	local finalVal = if isImg or trans >= 0.99 then trans else math.clamp(trans + 0.18, 0.72, 0.95)
    	Animations:SetRestTransparency(glowObj, prop, finalVal)
    	if animate then
    		Animations:Tween(glowObj, { [prop] = finalVal }, "Fast", Theme.Motion.ColorStyle)
    	else
    		local target: any = glowObj
    		target[prop] = finalVal
    	end
    end

    -- Crisp 1px top inner Glass Rim Light (Transparency: 1 -> 0.52 -> 1 in AccentGlow)
    function Core.AddGlassRimLight(parent: GuiObject, zIndexOffset: number?): Frame
    	local rim = Core.New("Frame", {
    		Name = "GlassRimLight",
    		AnchorPoint = Vector2.new(0.5, 0),
    		Position = UDim2.new(0.5, 0, 0, 1),
    		Size = UDim2.new(0.88, 0, 0, 1),
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		BackgroundTransparency = 0,
    		ZIndex = parent.ZIndex + (zIndexOffset or 4),
    		Parent = parent,
    	})
    	local grad = Core.New("UIGradient", {
    		Rotation = 0,
    		Transparency = NumberSequence.new({
    			NumberSequenceKeypoint.new(0.00, 1.00),
    			NumberSequenceKeypoint.new(0.22, 0.72),
    			NumberSequenceKeypoint.new(0.50, 0.52),
    			NumberSequenceKeypoint.new(0.78, 0.72),
    			NumberSequenceKeypoint.new(1.00, 1.00),
    		}),
    		Parent = rim,
    	})
    	Theme:BindGradient(grad, function(p)
    		return ColorSequence.new({
    			ColorSequenceKeypoint.new(0, p.Accent),
    			ColorSequenceKeypoint.new(0.5, p.AccentGlow),
    			ColorSequenceKeypoint.new(1, p.Accent),
    		})
    	end)
    	return rim
    end

    -- Subtle floating 2-3px theme-reactive micro-particles (adapts live to Theme.Current.Motif!)
    function Core.AddCrystalParticles(
    	parent: GuiObject,
    	count: number?,
    	maid: MaidObject?,
    	cornerRadius: number?,
    	isActiveFn: (() -> boolean)?
    ): Frame
    	EnsureLivingLoop()
    	local n = math.clamp(count or 10, 4, 16)
    	local layer = Core.New("Frame", {
    		Name = "CrystalParticles",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ClipsDescendants = true,
    		ZIndex = 1,
    		Parent = parent,
    	})
    	if cornerRadius then
    		Core.Corner(layer, cornerRadius)
    	end

    	local createdEntries: { ParticleEntry } = {}
    	for i = 1, n do
    		local sz = if (i % 3 == 0) then 3 else 2
    		local dot = Core.New("Frame", {
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Size = UDim2.fromOffset(sz, sz),
    			BackgroundTransparency = 1,
    			ZIndex = layer.ZIndex,
    			Theme = {
    				BackgroundColor3 = if (i % 2 == 0) then "AccentGlow" else "AccentBright",
    			},
    			Parent = layer,
    		})
    		Core.Corner(dot, sz)

    		local startY = rng:NextNumber(0.08, 0.92)
    		local pEntry: ParticleEntry = {
    			Dot = dot,
    			Layer = layer,
    			XBase = rng:NextNumber(0.06, 0.94),
    			YBase = startY,
    			YPos = startY,
    			SpeedY = rng:NextNumber(0.045, 0.105),
    			SwayAmp = rng:NextNumber(0.012, 0.032),
    			SwayFreq = rng:NextNumber(0.7, 1.5),
    			TwinkleFreq = rng:NextNumber(1.15, 2.35),
    			Phase = rng:NextNumber(0, 62.83),
    			PeakTrans = rng:NextNumber(0.44, 0.72),
    			IsActive = isActiveFn,
    		}
    		table.insert(particleEntries, pEntry)
    		table.insert(createdEntries, pEntry)
    	end

    	if maid then
    		maid:Give(function()
    			for _, pe in createdEntries do
    				local idx = table.find(particleEntries, pe)
    				if idx then
    					table.remove(particleEntries, idx)
    				end
    			end
    			if layer.Parent then
    				layer:Destroy()
    			end
    		end)
    	end

    	return layer
    end

    ----------------------------------------------------------------------------------------------------
    -- Crisp Monochrome PNG Atlas Icons + Clean Non-Emoji Geometric Studio Fallback
    ----------------------------------------------------------------------------------------------------

    local function MakeLine(parent: Instance, x: number, y: number, len: number, thick: number, rot: number, colorKey: any): Frame
    	local f = Core.New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromOffset(x, y),
    		Size = UDim2.fromOffset(len, thick),
    		Rotation = rot,
    		Theme = { BackgroundColor3 = colorKey },
    		Parent = parent,
    	})
    	Core.Corner(f, math.ceil(thick / 2))
    	return f
    end

    local function BuildGeometricFallback(parent: Instance, key: string, size: number, colorKey: any, props: { [string]: any }?): Frame
    	local box = Core.New("Frame", {
    		Name = "IconFallback_" .. key,
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.5),
    		Size = UDim2.fromOffset(size, size),
    		BackgroundTransparency = 1,
    		Parent = parent,
    	})
    	if props then
    		local boxTarget: any = box
    		for k, v in props do
    			boxTarget[k] = v
    		end
    	end

    	local thick = math.max(1.5, size * 0.12)
    	local mid = size * 0.5
    	if key == "cross" then
    		MakeLine(box, mid, mid, size * 0.78, thick, 45, colorKey)
    		MakeLine(box, mid, mid, size * 0.78, thick, -45, colorKey)
    	elseif key == "minus" then
    		MakeLine(box, mid, mid, size * 0.72, thick, 0, colorKey)
    	elseif key == "check" then
    		MakeLine(box, size * 0.34, size * 0.58, size * 0.32, thick, 45, colorKey)
    		MakeLine(box, size * 0.62, size * 0.48, size * 0.56, thick, -48, colorKey)
    	elseif key == "chevron_right" then
    		MakeLine(box, size * 0.52, size * 0.36, size * 0.44, thick, 45, colorKey)
    		MakeLine(box, size * 0.52, size * 0.64, size * 0.44, thick, -45, colorKey)
    	elseif key == "chevron_down" then
    		MakeLine(box, size * 0.36, size * 0.52, size * 0.44, thick, 45, colorKey)
    		MakeLine(box, size * 0.64, size * 0.52, size * 0.44, thick, -45, colorKey)
    	elseif key == "search" then
    		local r = math.floor(size * 0.56)
    		local ring = Core.New("Frame", {
    			Position = UDim2.fromOffset(1, 1),
    			Size = UDim2.fromOffset(r, r),
    			BackgroundTransparency = 1,
    			Parent = box,
    		})
    		Core.Corner(ring, r)
    		Core.Stroke(ring, colorKey, thick)
    		MakeLine(box, size * 0.75, size * 0.75, size * 0.36, thick, 45, colorKey)
    	elseif key == "crystal" then
    		local side = size * 0.62
    		local d = Core.New("Frame", {
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Position = UDim2.fromScale(0.5, 0.5),
    			Size = UDim2.fromOffset(side, side),
    			Rotation = 45,
    			BackgroundTransparency = 1,
    			Parent = box,
    		})
    		Core.Corner(d, 2)
    		Core.Stroke(d, colorKey, thick)
    	elseif key == "home" then
    		MakeLine(box, size * 0.32, size * 0.34, size * 0.48, thick, -40, colorKey)
    		MakeLine(box, size * 0.68, size * 0.34, size * 0.48, thick, 40, colorKey)
    		local body = Core.New("Frame", {
    			AnchorPoint = Vector2.new(0.5, 1),
    			Position = UDim2.new(0.5, 0, 0.88, 0),
    			Size = UDim2.fromOffset(size * 0.62, size * 0.46),
    			BackgroundTransparency = 1,
    			Parent = box,
    		})
    		Core.Corner(body, 2)
    		Core.Stroke(body, colorKey, thick)
    	elseif key == "sliders" then
    		MakeLine(box, mid, size * 0.26, size * 0.78, thick, 0, colorKey)
    		MakeLine(box, mid, size * 0.50, size * 0.78, thick, 0, colorKey)
    		MakeLine(box, mid, size * 0.74, size * 0.78, thick, 0, colorKey)
    		for _, spec in { { 0.32, 0.26 }, { 0.68, 0.50 }, { 0.42, 0.74 } } do
    			local dot = Core.New("Frame", {
    				AnchorPoint = Vector2.new(0.5, 0.5),
    				Position = UDim2.fromScale(spec[1], spec[2]),
    				Size = UDim2.fromOffset(size * 0.22, size * 0.22),
    				Theme = { BackgroundColor3 = colorKey },
    				Parent = box,
    			})
    			Core.Corner(dot, size)
    		end
    	elseif key == "eye" then
    		local almond = Core.New("Frame", {
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Position = UDim2.fromScale(0.5, 0.5),
    			Size = UDim2.fromOffset(size * 0.86, size * 0.52),
    			BackgroundTransparency = 1,
    			Parent = box,
    		})
    		Core.Corner(almond, size)
    		Core.Stroke(almond, colorKey, thick)
    		local pupil = Core.New("Frame", {
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Position = UDim2.fromScale(0.5, 0.5),
    			Size = UDim2.fromOffset(size * 0.26, size * 0.26),
    			Theme = { BackgroundColor3 = colorKey },
    			Parent = box,
    		})
    		Core.Corner(pupil, size)
    	elseif key == "settings" then
    		local ring = Core.New("Frame", {
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Position = UDim2.fromScale(0.5, 0.5),
    			Size = UDim2.fromOffset(size * 0.62, size * 0.62),
    			BackgroundTransparency = 1,
    			Parent = box,
    		})
    		Core.Corner(ring, size)
    		Core.Stroke(ring, colorKey, thick)
    		local center = Core.New("Frame", {
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Position = UDim2.fromScale(0.5, 0.5),
    			Size = UDim2.fromOffset(size * 0.24, size * 0.24),
    			Theme = { BackgroundColor3 = colorKey },
    			Parent = box,
    		})
    		Core.Corner(center, size)
    	elseif key == "lock" then
    		local shackle = Core.New("Frame", {
    			AnchorPoint = Vector2.new(0.5, 0),
    			Position = UDim2.new(0.5, 0, 0.14, 0),
    			Size = UDim2.fromOffset(size * 0.42, size * 0.40),
    			BackgroundTransparency = 1,
    			Parent = box,
    		})
    		Core.Corner(shackle, size)
    		Core.Stroke(shackle, colorKey, thick)
    		local body = Core.New("Frame", {
    			AnchorPoint = Vector2.new(0.5, 1),
    			Position = UDim2.new(0.5, 0, 0.88, 0),
    			Size = UDim2.fromOffset(size * 0.68, size * 0.46),
    			BackgroundTransparency = 1,
    			Parent = box,
    		})
    		Core.Corner(body, 3)
    		Core.Stroke(body, colorKey, thick)
    	elseif key == "copy" then
    		local back = Core.New("Frame", {
    			Position = UDim2.fromScale(0.14, 0.14),
    			Size = UDim2.fromScale(0.52, 0.52),
    			BackgroundTransparency = 1,
    			Parent = box,
    		})
    		Core.Corner(back, 2)
    		Core.Stroke(back, colorKey, thick)
    		local front = Core.New("Frame", {
    			Position = UDim2.fromScale(0.34, 0.34),
    			Size = UDim2.fromScale(0.52, 0.52),
    			BackgroundTransparency = 1,
    			Parent = box,
    		})
    		Core.Corner(front, 2)
    		Core.Stroke(front, colorKey, thick)
    	elseif key == "info" or key == "alert" then
    		local ring = Core.New("Frame", {
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Position = UDim2.fromScale(0.5, 0.5),
    			Size = UDim2.fromOffset(size * 0.82, size * 0.82),
    			BackgroundTransparency = 1,
    			Parent = box,
    		})
    		Core.Corner(ring, size)
    		Core.Stroke(ring, colorKey, thick)
    		local barY = if key == "info" then size * 0.58 else size * 0.40
    		local dotY = if key == "info" then size * 0.30 else size * 0.68
    		MakeLine(box, mid, barY, size * 0.28, thick, 90, colorKey)
    		MakeLine(box, mid, dotY, thick, thick, 0, colorKey)
    	else
    		local cell = math.floor(size * 0.34)
    		for _, pos in { { 0.28, 0.28 }, { 0.72, 0.28 }, { 0.28, 0.72 }, { 0.72, 0.72 } } do
    			local sq = Core.New("Frame", {
    				AnchorPoint = Vector2.new(0.5, 0.5),
    				Position = UDim2.fromScale(pos[1], pos[2]),
    				Size = UDim2.fromOffset(cell, cell),
    				BackgroundTransparency = 1,
    				Parent = box,
    			})
    			Core.Corner(sq, 2)
    			Core.Stroke(sq, colorKey, thick)
    		end
    	end

    	return box
    end

    function Core.Icon(parent: Instance, iconName: string?, size: number?, colorKey: any?, props: { [string]: any }?): GuiObject
    	local iconSize = size or 18
    	local resolvedKey = Assets:ResolveIconName(iconName)
    	local atlasUri = Assets:GetIconAtlas()

    	if atlasUri then
    		local cell = Assets:GetIconCellSize()
    		local rectOffset = Assets:ResolveIconRect(resolvedKey)
    		local base: { [string]: any } = {
    			Name = "Icon_" .. resolvedKey,
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Position = UDim2.fromScale(0.5, 0.5),
    			Size = UDim2.fromOffset(iconSize, iconSize),
    			BackgroundTransparency = 1,
    			Image = atlasUri,
    			ImageRectSize = Vector2.new(cell, cell),
    			ImageRectOffset = rectOffset,
    			ScaleType = Enum.ScaleType.Stretch,
    			Theme = { ImageColor3 = colorKey or "SubText" },
    			Parent = parent,
    		}
    		if props then
    			for k, v in props do
    				base[k] = v
    			end
    		end
    		return Core.New("ImageLabel", base)
    	end

    	-- Studio / no-getcustomasset clean non-emoji geometric fallback
    	return BuildGeometricFallback(parent, resolvedKey, iconSize, colorKey or "SubText", props)
    end

    function Core.RefreshIcon(iconInst: GuiObject, animate: boolean?)
    	if iconInst:IsA("ImageLabel") then
    		Theme:Refresh(iconInst, animate)
    	else
    		for _, desc in iconInst:GetDescendants() do
    			Theme:Refresh(desc, animate)
    		end
    	end
    end

    function Core.SetIcon(iconInst: GuiObject, iconName: string)
    	local key = Assets:ResolveIconName(iconName)
    	if iconInst:IsA("ImageLabel") then
    		iconInst.ImageRectOffset = Assets:ResolveIconRect(key)
    	elseif iconInst:IsA("Frame") then
    		-- Rotate geometric chevron fallback cleanly
    		if key == "chevron_right" then
    			iconInst.Rotation = -90
    		elseif key == "chevron_down" then
    			iconInst.Rotation = 0
    		end
    	end
    end

    ----------------------------------------------------------------------------------------------------
    -- Animated Geometric Ruby Rhombus Emblem (Slow Rotation + Organic Multi-Frequency Shimmer)
    ----------------------------------------------------------------------------------------------------

    function Core.CreateRubyEmblem(parent: Instance, size: number?): Frame
    	local boxSize = size or 44
    	local crest = Core.New("Frame", {
    		Name = "RubyCrest",
    		AnchorPoint = Vector2.new(0.5, 0),
    		Position = UDim2.new(0.5, 0, 0, 0),
    		Size = UDim2.fromOffset(boxSize, boxSize),
    		Theme = { BackgroundColor3 = "Elevated" },
    		Parent = parent,
    	})
    	Core.Corner(crest, 11)
    	Core.CrystalStroke(crest, 1.2, 135, 0.08, 20)

    	-- Soft breathing radial ruby halo behind the geometric rhombus
    	local aura = Core.Glow(crest, boxSize + 14, "Accent", 0.56, crest.ZIndex + 1)
    	local auraMin = if aura:IsA("ImageLabel") then 0.50 else 0.72
    	local auraMax = if aura:IsA("ImageLabel") then 0.70 else 0.88
    	Core.AddBreathingGlow(aura, auraMin, auraMax, 1.9, 0.2)

    	-- Primary geometric ruby rhombus (slow continuous rotation + organic multi-sine gradient shimmer)
    	local side = math.round(boxSize * 0.46)
    	local rhombus = Core.New("Frame", {
    		Name = "RubyRhombus",
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.5),
    		Size = UDim2.fromOffset(side, side),
    		Rotation = 45,
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		ZIndex = crest.ZIndex + 2,
    		Parent = crest,
    	})
    	Core.Corner(rhombus, 4)
    	Core.Stroke(rhombus, "AccentGlow", 1.1, 0.28)

    	local gemGrad = Core.New("UIGradient", {
    		Rotation = 45,
    		Parent = rhombus,
    	})
    	Theme:BindGradient(gemGrad, function(p)
    		return ColorSequence.new({
    			ColorSequenceKeypoint.new(0.00, p.AccentDark),
    			ColorSequenceKeypoint.new(0.28, p.Accent),
    			ColorSequenceKeypoint.new(0.54, p.AccentGlow),
    			ColorSequenceKeypoint.new(0.76, p.AccentBright),
    			ColorSequenceKeypoint.new(1.00, p.AccentDark),
    		})
    	end)
    	Core.AddLivingRotation(rhombus, 14, 45)
    	Core.AddOrganicShimmer(gemGrad, 45)

    	-- Subtle inner facet glint core inside the rhombus
    	local innerSide = math.max(8, math.round(side * 0.48))
    	local coreFacet = Core.New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.5),
    		Size = UDim2.fromOffset(innerSide, innerSide),
    		BackgroundTransparency = 0.58,
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		ZIndex = crest.ZIndex + 3,
    		Parent = rhombus,
    	})
    	Core.Corner(coreFacet, 2)
    	local coreGrad = Core.New("UIGradient", {
    		Rotation = 135,
    		Parent = coreFacet,
    	})
    	Theme:BindGradient(coreGrad, function(p)
    		return ColorSequence.new({
    			ColorSequenceKeypoint.new(0, p.AccentText),
    			ColorSequenceKeypoint.new(0.5, p.AccentGlow),
    			ColorSequenceKeypoint.new(1, p.AccentBright),
    		})
    	end)
    	Core.AddOrganicShimmer(coreGrad, 135)

    	return crest
    end

    ----------------------------------------------------------------------------------------------------
    -- Theme-Aware Background Motif Layer (Live-Synced with Theme.Current.Motif & Palette Colors)
    -- * Always place inside a DecorLayer (AutomaticSize = None, ClipsDescendants = true, matching UICorner)
    -- * Uses embedded assets/motifs_atlas.png (1280x256, 5x1 @ 256x256) with clean geometric Studio fallback
    ----------------------------------------------------------------------------------------------------

    function Core.AddThemeMotif(
    	parent: GuiObject,
    	opts: {
    		Size: UDim2?,
    		Position: UDim2?,
    		AnchorPoint: Vector2?,
    		Transparency: number?,
    		Rotation: number?,
    		ColorKey: string?,
    		ZIndex: number?,
    		Maid: MaidObject?,
    	}?
    ): GuiObject
    	local o = opts or {}
    	local size = o.Size or UDim2.fromOffset(210, 210)
    	local pos = o.Position or UDim2.new(1, 24, 1, 24)
    	local anchor = o.AnchorPoint or Vector2.new(1, 1)
    	local trans = o.Transparency or 0.90
    	local rot = o.Rotation or 0
    	local colorKey = o.ColorKey or "AccentGlow"
    	local zIdx = o.ZIndex or 1

    	local atlasUri = Assets:GetMotifsAtlas()
    	if atlasUri then
    		local isNone = string.lower(tostring(Theme.Current.Motif or "crystal")) == "none"
    		local rectOffset, rectSize = Assets:GetMotifRect(Theme.Current.Motif)
    		local img = Core.New("ImageLabel", {
    			Name = "ThemeMotif",
    			AnchorPoint = anchor,
    			Position = pos,
    			Size = size,
    			Rotation = rot,
    			Visible = not isNone,
    			BackgroundTransparency = 1,
    			Image = atlasUri,
    			ImageRectOffset = rectOffset,
    			ImageRectSize = rectSize,
    			ImageTransparency = trans,
    			ScaleType = Enum.ScaleType.Fit,
    			Active = false,
    			ZIndex = zIdx,
    			Theme = { ImageColor3 = colorKey },
    			Parent = parent,
    		})
    		Animations:SetRestTransparency(img, "ImageTransparency", trans)

    		local conn = Theme:OnChanged(function(kind: string)
    			if kind ~= "Palette" then
    				return
    			end
    			if not img.Parent then
    				return
    			end
    			local hideMotif = string.lower(tostring(Theme.Current.Motif or "crystal")) == "none"
    			img.Visible = not hideMotif
    			if not hideMotif then
    				local nextOffset, nextSize = Assets:GetMotifRect(Theme.Current.Motif)
    				img.ImageRectOffset = nextOffset
    				img.ImageRectSize = nextSize
    			end
    		end)
    		if o.Maid then
    			o.Maid:Give(conn)
    		else
    			Core.RootMaid:Give(conn)
    		end
    		img.Destroying:Once(function()
    			conn.Disconnect()
    		end)
    		return img
    	end

    	-- Minimal geometric fallback when getcustomasset is unavailable (e.g. Roblox Studio)
    	local fallbackTrans = math.clamp(trans, 0.88, 0.94)
    	local holder = Core.New("Frame", {
    		Name = "ThemeMotifFallback",
    		AnchorPoint = anchor,
    		Position = pos,
    		Size = size,
    		Rotation = rot,
    		BackgroundTransparency = 1,
    		Active = false,
    		ZIndex = zIdx,
    		Parent = parent,
    	})

    	local outerGeo = Core.New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.5),
    		Size = UDim2.fromScale(0.62, 0.62),
    		Rotation = 45,
    		BackgroundTransparency = 1,
    		Active = false,
    		ZIndex = zIdx,
    		Parent = holder,
    	})
    	Core.Corner(outerGeo, 6)
    	local outerStroke = Core.Stroke(outerGeo, colorKey, 1.2, fallbackTrans)
    	Animations:SetRestTransparency(outerStroke, "Transparency", fallbackTrans)

    	local innerGeo = Core.New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.5),
    		Size = UDim2.fromScale(0.38, 0.38),
    		Rotation = 0,
    		BackgroundTransparency = 1,
    		Active = false,
    		ZIndex = zIdx,
    		Parent = holder,
    	})
    	Core.Corner(innerGeo, 4)
    	local innerStroke = Core.Stroke(innerGeo, colorKey, 1, math.min(0.96, fallbackTrans + 0.03))
    	Animations:SetRestTransparency(innerStroke, "Transparency", math.min(0.96, fallbackTrans + 0.03))

    	local function SyncFallbackShape()
    		local m = string.lower(tostring(Theme.Current.Motif or "crystal"))
    		holder.Visible = m ~= "none"
    		if m == "frost" then
    			outerGeo.Rotation = 30
    			innerGeo.Rotation = 60
    		elseif m == "amethyst" then
    			outerGeo.Rotation = 15
    			innerGeo.Rotation = 45
    		elseif m == "prism" then
    			outerGeo.Rotation = 0
    			innerGeo.Rotation = 45
    		elseif m == "filigree" then
    			outerGeo.Rotation = 0
    			innerGeo.Rotation = 0
    		else
    			outerGeo.Rotation = 45
    			innerGeo.Rotation = 45
    		end
    	end
    	SyncFallbackShape()

    	local conn = Theme:OnChanged(function(kind: string)
    		if kind == "Palette" and holder.Parent then
    			SyncFallbackShape()
    		end
    	end)
    	if o.Maid then
    		o.Maid:Give(conn)
    	else
    		Core.RootMaid:Give(conn)
    	end
    	holder.Destroying:Once(function()
    		conn.Disconnect()
    	end)
    	return holder
    end

    ----------------------------------------------------------------------------------------------------
    -- Crystal Reveal Light (CRL) :: Live Cursor-Reactive Border & Glass Surface Spotlight Manager
    -- * Single RenderStepped loop per Window owned by Maid; skips inactive tabs & far elements in O(1)
    -- * Strictly respects Window UIScale and GuiService:GetGuiInset()
    -- * Surface spotlights live strictly inside ClipsDescendants DecorLayers (zero AutomaticSize bloat!)
    ----------------------------------------------------------------------------------------------------

    type RevealEntry = {
    	Target: GuiObject,
    	Radius: number,
    	IsVisible: (() -> boolean)?,
    	BorderStroke: UIStroke?,
    	BorderGrad: UIGradient?,
    	BorderPeakTrans: number,
    	Spotlight: GuiObject?,
    	SpotlightProp: string,
    	SurfacePeakTrans: number,
    	BorderAlpha: number,
    	SurfaceAlpha: number,
    	Lit: boolean,
    }

    function Core.CreateRevealManager(config: {
    	IsActive: () -> boolean,
    	GetScale: () -> number,
    	Radius: number?,
    	Enabled: boolean?,
    	Maid: MaidObject,
    })
    	local enabled = config.Enabled ~= false
    	local defaultRadius = config.Radius or 110
    	local entries: { RevealEntry } = {}
    	local listeners: { (boolean) -> () } = {}
    	local anyLit = false

    	local function ApplyEntryVisuals(entry: RevealEntry)
    		if entry.BorderStroke then
    			local bt = 1 - (1 - entry.BorderPeakTrans) * entry.BorderAlpha
    			entry.BorderStroke.Transparency = math.clamp(bt, 0, 1)
    		end
    		if entry.Spotlight then
    			local st = 1 - (1 - entry.SurfacePeakTrans) * entry.SurfaceAlpha
    			local clamped = math.clamp(st, 0, 1)
    			if entry.SpotlightProp == "ImageTransparency" then
    				local sp = entry.Spotlight :: ImageLabel
    				sp.ImageTransparency = clamped
    			else
    				entry.Spotlight.BackgroundTransparency = clamped
    			end
    		end
    	end

    	local function ClearEntryImmediate(entry: RevealEntry)
    		entry.BorderAlpha = 0
    		entry.SurfaceAlpha = 0
    		entry.Lit = false
    		ApplyEntryVisuals(entry)
    	end

    	local function Register(target: GuiObject, opts: {
    		DecorLayer: Frame?,
    		CornerRadius: number?,
    		BorderEnabled: boolean?,
    		SurfaceEnabled: boolean?,
    		SpotlightSize: number?,
    		SurfaceTransparency: number?,
    		BorderTransparency: number?,
    		BorderThickness: number?,
    		Radius: number?,
    		IsVisible: (() -> boolean)?,
    		Maid: MaidObject?,
    	}?)
    		local o = opts or {}
    		local radius = o.Radius or defaultRadius
    		local cornerR = o.CornerRadius or 10

    		local borderFrame: Frame? = nil
    		local borderStroke: UIStroke? = nil
    		local borderGrad: UIGradient? = nil
    		if o.BorderEnabled ~= false then
    			local clipped = target.ClipsDescendants == true
    			local bf = Core.New("Frame", {
    				Name = "RevealBorder",
    				Position = if clipped then UDim2.fromOffset(1, 1) else UDim2.fromOffset(0, 0),
    				Size = if clipped then UDim2.new(1, -2, 1, -2) else UDim2.fromScale(1, 1),
    				BackgroundTransparency = 1,
    				Active = false,
    				ZIndex = 2,
    				Parent = target,
    			})
    			Core.Corner(bf, if clipped then math.max(0, cornerR - 1) else cornerR)
    			local bs = Core.New("UIStroke", {
    				Color = Color3.fromRGB(255, 255, 255),
    				Thickness = o.BorderThickness or 1,
    				Transparency = 1,
    				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    				Parent = bf,
    			})
    			Animations:SetRestTransparency(bs, "Transparency", 1)

    			local bg = Core.New("UIGradient", {
    				Rotation = 0,
    				Transparency = NumberSequence.new({
    					NumberSequenceKeypoint.new(0.00, 1.00),
    					NumberSequenceKeypoint.new(0.22, 0.78),
    					NumberSequenceKeypoint.new(0.50, 0.00),
    					NumberSequenceKeypoint.new(0.78, 0.78),
    					NumberSequenceKeypoint.new(1.00, 1.00),
    				}),
    				Parent = bs,
    			})
    			Theme:BindGradient(bg, function(p)
    				return ColorSequence.new({
    					ColorSequenceKeypoint.new(0.00, p.AccentBright),
    					ColorSequenceKeypoint.new(0.50, p.AccentGlow),
    					ColorSequenceKeypoint.new(1.00, p.AccentBright),
    				})
    			end)
    			borderFrame = bf
    			borderStroke = bs
    			borderGrad = bg
    		end

    		local spotlight: GuiObject? = nil
    		local spotProp = "ImageTransparency"
    		local surfPeak = o.SurfaceTransparency or 0.89
    		if o.SurfaceEnabled ~= false and o.DecorLayer then
    			local spotSize = o.SpotlightSize or 176
    			local sp = Core.Glow(o.DecorLayer, spotSize, "AccentGlow", 1, 1, {
    				Name = "RevealSpotlight",
    				Position = UDim2.fromScale(0.5, 0.5),
    			})
    			local isImg = sp:IsA("ImageLabel") or sp:IsA("ImageButton")
    			spotProp = if isImg then "ImageTransparency" else "BackgroundTransparency"
    			if not isImg then
    				surfPeak = math.clamp(surfPeak + 0.04, 0.91, 0.96)
    			end
    			Animations:SetRestTransparency(sp, spotProp, 1)
    			spotlight = sp
    		end

    		local entry: RevealEntry = {
    			Target = target,
    			Radius = radius,
    			IsVisible = o.IsVisible,
    			BorderStroke = borderStroke,
    			BorderGrad = borderGrad,
    			BorderPeakTrans = o.BorderTransparency or 0.24,
    			Spotlight = spotlight,
    			SpotlightProp = spotProp,
    			SurfacePeakTrans = surfPeak,
    			BorderAlpha = 0,
    			SurfaceAlpha = 0,
    			Lit = false,
    		}
    		table.insert(entries, entry)

    		local function Unregister()
    			local idx = table.find(entries, entry)
    			if idx then
    				table.remove(entries, idx)
    			end
    			if borderFrame and borderFrame.Parent then
    				borderFrame:Destroy()
    			end
    			if spotlight and spotlight.Parent then
    				spotlight:Destroy()
    			end
    		end

    		if o.Maid then
    			o.Maid:Give(Unregister)
    		end
    		target.Destroying:Once(Unregister)
    		return Unregister
    	end

    	config.Maid:Give(RunService.RenderStepped:Connect(function(dt: number)
    		local active = enabled and config.IsActive()
    		if not active then
    			if not anyLit then
    				return
    			end
    			local decay = math.min(1, dt * 16)
    			local stillLit = false
    			for i = #entries, 1, -1 do
    				local entry = entries[i]
    				if not entry.Target.Parent then
    					table.remove(entries, i)
    				elseif entry.Lit then
    					entry.BorderAlpha = entry.BorderAlpha * (1 - decay)
    					entry.SurfaceAlpha = entry.SurfaceAlpha * (1 - decay)
    					if entry.BorderAlpha < 0.01 and entry.SurfaceAlpha < 0.01 then
    						ClearEntryImmediate(entry)
    					else
    						ApplyEntryVisuals(entry)
    						stillLit = true
    					end
    				end
    			end
    			anyLit = stillLit
    			return
    		end

    		local inset = GuiService:GetGuiInset()
    		local rawMouse = UserInputService:GetMouseLocation()
    		local mx = rawMouse.X - inset.X
    		local my = rawMouse.Y - inset.Y
    		local scale = math.max(0.5, config.GetScale())
    		local lerpK = math.min(1, dt * 15)
    		local stillLit = false

    		for i = #entries, 1, -1 do
    			local entry = entries[i]
    			local target = entry.Target
    			if not target.Parent then
    				table.remove(entries, i)
    				continue
    			end

    			local vis = target.Visible and (entry.IsVisible == nil or entry.IsVisible())
    			if not vis then
    				if entry.Lit then
    					ClearEntryImmediate(entry)
    				end
    				continue
    			end

    			local ap = target.AbsolutePosition
    			local as = target.AbsoluteSize
    			local aw = as.X
    			local ah = as.Y
    			if aw < 4 or ah < 4 then
    				if entry.Lit then
    					ClearEntryImmediate(entry)
    				end
    				continue
    			end

    			local r = entry.Radius * scale
    			-- Fast single-check AABB reject for elements outside cursor halo
    			if mx < ap.X - r or mx > ap.X + aw + r or my < ap.Y - r or my > ap.Y + ah + r then
    				if entry.Lit then
    					entry.BorderAlpha = entry.BorderAlpha * (1 - lerpK)
    					entry.SurfaceAlpha = entry.SurfaceAlpha * (1 - lerpK)
    					if entry.BorderAlpha < 0.01 and entry.SurfaceAlpha < 0.01 then
    						ClearEntryImmediate(entry)
    					else
    						ApplyEntryVisuals(entry)
    						stillLit = true
    					end
    				end
    				continue
    			end

    			-- Closest point on the element rectangle to the cursor
    			local cx = math.clamp(mx, ap.X, ap.X + aw)
    			local cy = math.clamp(my, ap.Y, ap.Y + ah)
    			local dxOut = mx - cx
    			local dyOut = my - cy
    			local distOut = math.sqrt(dxOut * dxOut + dyOut * dyOut)
    			local inside = distOut <= 0.001

    			-- Border Reveal proximity: peaks right at the edge, illuminates from outside within radius
    			local edgeDist: number
    			if inside then
    				edgeDist = math.min(mx - ap.X, (ap.X + aw) - mx, my - ap.Y, (ap.Y + ah) - my)
    			else
    				edgeDist = distOut
    			end
    			local targetBorder = math.clamp(1 - edgeDist / r, 0, 1)
    			targetBorder = targetBorder * targetBorder * (3 - 2 * targetBorder)
    			if not inside then
    				-- Slightly softer outside approach, crispest right on the crystal edge
    				targetBorder = targetBorder * 0.85
    			end

    			-- Surface Reveal Spotlight: glows softly when cursor is over (or grazing) the surface
    			local targetSurface: number
    			if inside then
    				targetSurface = 1.0
    			else
    				local graze = math.clamp(1 - distOut / (r * 0.65), 0, 1)
    				targetSurface = graze * graze * 0.55
    			end

    			entry.BorderAlpha = entry.BorderAlpha + (targetBorder - entry.BorderAlpha) * lerpK
    			entry.SurfaceAlpha = entry.SurfaceAlpha + (targetSurface - entry.SurfaceAlpha) * lerpK
    			entry.Lit = entry.BorderAlpha > 0.005 or entry.SurfaceAlpha > 0.005

    			if entry.BorderGrad and entry.BorderAlpha > 0.005 then
    				local halfW = math.max(1, aw * 0.5)
    				local halfH = math.max(1, ah * 0.5)
    				local midX = ap.X + halfW
    				local midY = ap.Y + halfH
    				local rx = math.clamp((cx - midX) / halfW, -1, 1)
    				local ry = math.clamp((cy - midY) / halfH, -1, 1)
    				if inside then
    					-- Point directly toward the nearest edge from card center
    					local dL = mx - ap.X
    					local dR = (ap.X + aw) - mx
    					local dT = my - ap.Y
    					local dB = (ap.Y + ah) - my
    					local minD = math.min(dL, dR, dT, dB)
    					if minD == dL then
    						rx = -1
    					elseif minD == dR then
    						rx = 1
    					elseif minD == dT then
    						ry = -1
    					else
    						ry = 1
    					end
    				end
    				entry.BorderGrad.Rotation = math.deg(math.atan2(ry, rx))
    				entry.BorderGrad.Offset = Vector2.new(rx * 0.44, ry * 0.44)
    			end

    			if entry.Spotlight and entry.SurfaceAlpha > 0.005 then
    				local localX = (mx - ap.X) / scale
    				local localY = (my - ap.Y) / scale
    				entry.Spotlight.Position = UDim2.fromOffset(math.round(localX), math.round(localY))
    			end

    			if entry.Lit then
    				ApplyEntryVisuals(entry)
    				stillLit = true
    			else
    				ClearEntryImmediate(entry)
    			end
    		end

    		anyLit = stillLit
    	end))

    	config.Maid:Give(function()
    		for _, entry in entries do
    			ClearEntryImmediate(entry)
    		end
    		table.clear(entries)
    		table.clear(listeners)
    	end)

    	return {
    		Register = Register,
    		SetEnabled = function(flag: boolean)
    			local nextVal = flag == true
    			if nextVal == enabled then
    				return
    			end
    			enabled = nextVal
    			if not enabled then
    				for _, entry in entries do
    					ClearEntryImmediate(entry)
    				end
    				anyLit = false
    			end
    			for _, fn in table.clone(listeners) do
    				task.spawn(fn, enabled)
    			end
    		end,
    		IsEnabled = function(): boolean
    			return enabled
    		end,
    		OnChanged = function(fn: (boolean) -> ())
    			table.insert(listeners, fn)
    			return {
    				Disconnect = function()
    					local idx = table.find(listeners, fn)
    					if idx then
    						table.remove(listeners, idx)
    					end
    				end,
    			}
    		end,
    	}
    end

    Core.Levels = {
    	Info = { color = "Info", notify = "Info", title = "Information", icon = "info" },
    	Success = { color = "Success", notify = "Success", title = "Success", icon = "check" },
    	Warning = { color = "Warning", notify = "Warning", title = "Warning", icon = "alert" },
    	Error = { color = "Error", notify = "Error", title = "Error", icon = "alert" },
    	Danger = { color = "Error", notify = "Error", title = "Confirm Action", icon = "alert" },
    }

    return Core
  end

  -- ============================================================================
  -- Module: src/Config
  -- ============================================================================
  __vlth_modules["src/Config"] = function(...)
    -- Veylith (VLTH) :: Private Flag Store & JSON Config Manager
    -- Flags live strictly inside this private closure and are NEVER exposed as a mutable public table.

    local HttpService = game:GetService("HttpService")

    type FlagEntry = {
    	Get: () -> any,
    	Set: (any) -> (),
    }

    local Config: { [string]: any } = {}

    local ROOT_DIR = "Veylith"
    local CONFIG_DIR = ROOT_DIR .. "/configs"
    local AUTOLOAD_PATH = CONFIG_DIR .. "/_autoload.json"

    -- Strictly private flag registry
    local Flags: { [string]: FlagEntry } = {}

    local SCRIPT_ENV = getfenv()

    local function GetEnvFn(name: string): any
    	if type(SCRIPT_ENV) == "table" then
    		local v = (SCRIPT_ENV :: any)[name]
    		if v ~= nil then
    			return v
    		end
    	end
    	local ok0, env0 = pcall(function()
    		return getfenv(0)
    	end)
    	if ok0 and type(env0) == "table" then
    		local v = (env0 :: any)[name]
    		if v ~= nil then
    			return v
    		end
    	end
    	return nil
    end

    local function SanitizeConfigName(name: string): string
    	local clean = tostring(name or "default"):gsub("[^%w_%-]", "_")
    	return if clean ~= "" then clean else "default"
    end

    local function ConfigPath(name: string): string
    	return CONFIG_DIR .. "/" .. SanitizeConfigName(name) .. ".json"
    end

    local function EnsureDirs(): boolean
    	local isfolder = GetEnvFn("isfolder")
    	local makefolder = GetEnvFn("makefolder")
    	if type(isfolder) ~= "function" or type(makefolder) ~= "function" then
    		return false
    	end
    	local ok = pcall(function()
    		if not isfolder(ROOT_DIR) then
    			makefolder(ROOT_DIR)
    		end
    		if not isfolder(CONFIG_DIR) then
    			makefolder(CONFIG_DIR)
    		end
    	end)
    	return ok
    end

    local function SerializeValue(val: any): any
    	local t = typeof(val)
    	if t == "Color3" then
    		return { __vlth = "Color3", r = val.R, g = val.G, b = val.B }
    	elseif t == "EnumItem" then
    		if val.EnumType == Enum.KeyCode then
    			return { __vlth = "KeyCode", name = val.Name }
    		elseif val.EnumType == Enum.UserInputType then
    			return { __vlth = "UserInputType", name = val.Name }
    		end
    		return nil
    	elseif t == "table" then
    		local out: { [any]: any } = {}
    		for k, v in val do
    			local sv = SerializeValue(v)
    			if sv ~= nil then
    				out[k] = sv
    			end
    		end
    		return out
    	elseif t == "boolean" or t == "number" or t == "string" then
    		return val
    	end
    	return nil
    end

    local function DeserializeValue(val: any): any
    	if type(val) ~= "table" then
    		return val
    	end
    	local tag = val.__vlth
    	if tag == "Color3" and type(val.r) == "number" and type(val.g) == "number" and type(val.b) == "number" then
    		return Color3.new(val.r, val.g, val.b)
    	elseif tag == "KeyCode" and type(val.name) == "string" then
    		local ok, item = pcall(function()
    			return (Enum.KeyCode :: any)[val.name]
    		end)
    		return if ok then item else nil
    	elseif tag == "UserInputType" and type(val.name) == "string" then
    		local ok, item = pcall(function()
    			return (Enum.UserInputType :: any)[val.name]
    		end)
    		return if ok then item else nil
    	end
    	local out: { [any]: any } = {}
    	for k, v in val do
    		out[k] = DeserializeValue(v)
    	end
    	return out
    end

    function Config.Register(flag: string?, getter: () -> any, setter: (any) -> ())
    	if type(flag) ~= "string" or flag == "" then
    		return
    	end
    	Flags[flag] = {
    		Get = getter,
    		Set = setter,
    	}
    end

    function Config.Unregister(flag: string?)
    	if type(flag) == "string" then
    		Flags[flag] = nil
    	end
    end

    function Config.Get(flag: string): any
    	local entry = Flags[flag]
    	if not entry then
    		return nil
    	end
    	local ok, val = pcall(entry.Get)
    	return if ok then val else nil
    end

    function Config.Set(flag: string, value: any): boolean
    	local entry = Flags[flag]
    	if not entry then
    		return false
    	end
    	local ok = pcall(entry.Set, value)
    	return ok
    end

    function Config.ExportTable(): { [string]: any }
    	local payload: { [string]: any } = {}
    	for flag, entry in Flags do
    		local ok, val = pcall(entry.Get)
    		if ok and val ~= nil then
    			local serialized = SerializeValue(val)
    			if serialized ~= nil then
    				payload[flag] = serialized
    			end
    		end
    	end
    	return payload
    end

    function Config.ImportTable(payload: { [string]: any }): number
    	if type(payload) ~= "table" then
    		return 0
    	end
    	local applied = 0
    	for flag, rawVal in payload do
    		local entry = Flags[flag]
    		if entry then
    			local value = DeserializeValue(rawVal)
    			if pcall(entry.Set, value) then
    				applied += 1
    			end
    		end
    	end
    	return applied
    end

    function Config.Save(name: string): (boolean, string?)
    	local writefile = GetEnvFn("writefile")
    	if type(writefile) ~= "function" then
    		return false, "Executor does not support writefile"
    	end
    	local clean = SanitizeConfigName(name)
    	if string.sub(clean, 1, 1) == "_" then
    		return false, "Config name cannot start with '_'"
    	end
    	if not EnsureDirs() then
    		return false, "Could not create config folder"
    	end
    	local okEncode, json = pcall(HttpService.JSONEncode, HttpService, Config.ExportTable())
    	if not okEncode then
    		return false, "JSON encode failed: " .. tostring(json)
    	end
    	local okWrite, err = pcall(writefile, ConfigPath(clean), json)
    	if not okWrite then
    		return false, tostring(err)
    	end
    	return true, nil
    end

    function Config.Load(name: string): (boolean, string?)
    	local readfile = GetEnvFn("readfile")
    	local isfile = GetEnvFn("isfile")
    	if type(readfile) ~= "function" or type(isfile) ~= "function" then
    		return false, "Executor does not support readfile"
    	end
    	local path = ConfigPath(name)
    	local okExists, exists = pcall(isfile, path)
    	if not (okExists and exists) then
    		return false, "Config '" .. SanitizeConfigName(name) .. "' not found"
    	end
    	local okRead, content = pcall(readfile, path)
    	if not okRead or type(content) ~= "string" then
    		return false, "Failed to read config file"
    	end
    	local okDecode, data = pcall(HttpService.JSONDecode, HttpService, content)
    	if not okDecode or type(data) ~= "table" then
    		return false, "Invalid JSON in config file"
    	end
    	Config.ImportTable(data)
    	return true, nil
    end

    function Config.Delete(name: string): (boolean, string?)
    	local delfile = GetEnvFn("delfile")
    	local isfile = GetEnvFn("isfile")
    	if type(delfile) ~= "function" or type(isfile) ~= "function" then
    		return false, "Executor does not support delfile"
    	end
    	local clean = SanitizeConfigName(name)
    	if string.sub(clean, 1, 1) == "_" then
    		return false, "Reserved config name"
    	end
    	local path = ConfigPath(clean)
    	local okExists, exists = pcall(isfile, path)
    	if not (okExists and exists) then
    		return false, "Config not found"
    	end
    	local okDel, err = pcall(delfile, path)
    	if not okDel then
    		return false, tostring(err)
    	end
    	return true, nil
    end

    function Config.List(): { string }
    	local listfiles = GetEnvFn("listfiles")
    	local isfolder = GetEnvFn("isfolder")
    	if type(listfiles) ~= "function" or type(isfolder) ~= "function" then
    		return {}
    	end
    	local okFolder, hasDir = pcall(isfolder, CONFIG_DIR)
    	if not (okFolder and hasDir) then
    		return {}
    	end
    	local okList, files = pcall(listfiles, CONFIG_DIR)
    	if not okList or type(files) ~= "table" then
    		return {}
    	end
    	local names = {}
    	for _, fullPath in files do
    		if type(fullPath) == "string" then
    			local base = fullPath:match("([^/\\]+)%.json$")
    			-- Hide internal service files such as _autoload.json
    			if base and string.sub(base, 1, 1) ~= "_" then
    				table.insert(names, base)
    			end
    		end
    	end
    	table.sort(names)
    	return names
    end

    ----------------------------------------------------------------------------------------------------
    -- Auto-Load Registry (Veylith/configs/_autoload.json — Global + Per-Place by game.PlaceId)
    ----------------------------------------------------------------------------------------------------

    local function ReadAutoLoadData(): { global: string?, places: { [string]: string } }
    	local data: { global: string?, places: { [string]: string } } = {
    		global = nil,
    		places = {},
    	}
    	local readfile = GetEnvFn("readfile")
    	local isfile = GetEnvFn("isfile")
    	if type(readfile) ~= "function" or type(isfile) ~= "function" then
    		return data
    	end
    	local okExists, exists = pcall(isfile, AUTOLOAD_PATH)
    	if not (okExists and exists) then
    		return data
    	end
    	local okRead, raw = pcall(readfile, AUTOLOAD_PATH)
    	if not okRead or type(raw) ~= "string" then
    		return data
    	end
    	local okDec, decoded = pcall(HttpService.JSONDecode, HttpService, raw)
    	if not okDec or type(decoded) ~= "table" then
    		return data
    	end
    	if type(decoded.global) == "string" and decoded.global ~= "" then
    		data.global = decoded.global
    	end
    	if type(decoded.places) == "table" then
    		for k, v in decoded.places do
    			if type(k) == "string" and type(v) == "string" and v ~= "" then
    				data.places[k] = v
    			end
    		end
    	end
    	return data
    end

    function Config.SetAutoLoad(name: string?, perPlace: boolean?): (boolean, string?)
    	local writefile = GetEnvFn("writefile")
    	if type(writefile) ~= "function" then
    		return false, "Executor does not support writefile"
    	end
    	if not EnsureDirs() then
    		return false, "Could not create config folder"
    	end

    	local data = ReadAutoLoadData()
    	local placeKey = tostring(game.PlaceId)

    	if name == nil or tostring(name) == "" then
    		if perPlace then
    			data.places[placeKey] = nil
    		else
    			data.global = nil
    		end
    	else
    		local clean = SanitizeConfigName(tostring(name))
    		if string.sub(clean, 1, 1) == "_" then
    			return false, "Config name cannot start with '_'"
    		end
    		if perPlace then
    			data.places[placeKey] = clean
    		else
    			data.global = clean
    		end
    	end

    	local okEnc, json = pcall(HttpService.JSONEncode, HttpService, data)
    	if not okEnc then
    		return false, "JSON encode failed: " .. tostring(json)
    	end
    	local okWrite, err = pcall(writefile, AUTOLOAD_PATH, json)
    	if not okWrite then
    		return false, tostring(err)
    	end
    	return true, nil
    end

    function Config.GetAutoLoad(perPlace: boolean?): string?
    	local data = ReadAutoLoadData()
    	local placeKey = tostring(game.PlaceId)
    	if perPlace == true then
    		return data.places[placeKey]
    	elseif perPlace == false then
    		return data.global
    	end
    	-- Default (nil): prefer Place-specific auto-load, fallback to Global
    	return data.places[placeKey] or data.global
    end

    function Config.LoadAutoConfig(perPlace: boolean?): (boolean, string?)
    	local target = Config.GetAutoLoad(perPlace)
    	if not target or target == "" then
    		return false, "No auto-load config set"
    	end
    	local ok, err = Config.Load(target)
    	if ok then
    		return true, target
    	end
    	return false, err
    end

    function Config.Clear()
    	table.clear(Flags)
    end

    return Config
  end

  -- ============================================================================
  -- Module: src/Components/Base
  -- ============================================================================
  __vlth_modules["src/Components/Base"] = function(...)
    -- Veylith (VLTH) :: Shared Control Base Factory
    -- Handles strict alignment, hover/press styling, Locked dim shield, Search registration, and Frozen APIs.

    local Import = ...
    local Core = Import("src/Core")
    local Config = Import("src/Config")
    local Theme = Core.Theme
    local Animations = Core.Animations
    local New = Core.New

    local Base: { [string]: any } = {}

    export type RowState = {
    	Hovered: boolean,
    	Pressed: boolean,
    	Active: boolean,
    }

    function Base.CreateRow(sectionCtx: any, height: number?, opts: { Interactive: boolean?, AutoY: boolean?, BackgroundKey: string? }?): (Frame, UIStroke, RowState)
    	local cfg = opts or {}
    	local state: RowState = { Hovered = false, Pressed = false, Active = false }
    	local isInteractive = cfg.Interactive ~= false
    	local bgKey = cfg.BackgroundKey or "Muted"

    	local row = New("Frame", {
    		Size = if cfg.AutoY then UDim2.new(1, 0, 0, 0) else UDim2.new(1, 0, 0, height or 36),
    		AutomaticSize = if cfg.AutoY then Enum.AutomaticSize.Y else Enum.AutomaticSize.None,
    		LayoutOrder = Core.NextOrder(),
    		ClipsDescendants = false,
    		Theme = {
    			BackgroundColor3 = function(p)
    				if not isInteractive then
    					return (p :: any)[bgKey]
    				end
    				if state.Pressed then
    					return p.SurfaceActive
    				elseif state.Hovered then
    					return p.SurfaceHover
    				end
    				return (p :: any)[bgKey]
    			end,
    		},
    		Parent = sectionCtx.Container,
    	})
    	Core.Corner(row, 8)
    	local stroke = Core.Stroke(row, function(p)
    		if state.Active then
    			return p.AccentBright
    		elseif isInteractive and state.Hovered then
    			return p.StrokeHover:Lerp(p.Accent, 0.42)
    		end
    		return p.Stroke
    	end, 1, 0.25)

    	return row, stroke, state
    end

    function Base.BindHover(maid: Core.MaidObject, target: GuiObject, row: Frame, stroke: UIStroke?, state: RowState, onChange: (() -> ())?)
    	local function UpdateStrokeRim()
    		if not stroke then
    			return
    		end
    		Theme:Refresh(stroke, true)
    		local targetTrans = if state.Active or state.Hovered then 0.08 else 0.25
    		Animations:Tween(stroke, { Transparency = targetTrans }, "Fast", Theme.Motion.ColorStyle)
    	end

    	maid:Give(target.MouseEnter:Connect(function()
    		state.Hovered = true
    		Theme:Refresh(row, true)
    		UpdateStrokeRim()
    		if onChange then
    			onChange()
    		end
    	end))
    	maid:Give(target.MouseLeave:Connect(function()
    		state.Hovered = false
    		state.Pressed = false
    		Theme:Refresh(row, true)
    		UpdateStrokeRim()
    		if onChange then
    			onChange()
    		end
    	end))
    	maid:Give(target.InputBegan:Connect(function(input)
    		if Core.IsPointer(input) then
    			state.Pressed = true
    			Theme:Refresh(row, true)
    			if onChange then
    				onChange()
    			end
    		end
    	end))
    	maid:Give(target.InputEnded:Connect(function(input)
    		if Core.IsPointer(input) and state.Pressed then
    			state.Pressed = false
    			Theme:Refresh(row, true)
    			if onChange then
    				onChange()
    			end
    		end
    	end))
    end

    -- Wraps any control in a locked shield, Maid cleanup, private Config flag registration,
    -- live Search registration, and returns a strictly frozen public control handle.
    function Base.FinalizeControl(
    	sectionCtx: any,
    	row: Frame,
    	titleLabel: TextLabel?,
    	opts: { [string]: any },
    	maid: Core.MaidObject,
    	methods: { [string]: any },
    	hooks: { Get: (() -> any)?, Set: ((any) -> ())?, OnLockChanged: ((boolean) -> ())?, SearchExtra: string? }?
    ): any
    	local h = hooks or {}
    	local locked = false
    	local userVisible = true
    	local searchMatch = true
    	local destroyed = false
    	local flagName: string? = if type(opts.Flag) == "string" and opts.Flag ~= "" then opts.Flag else nil
    	local tooltipText: string? = if type(opts.Tooltip) == "string" and opts.Tooltip ~= "" then opts.Tooltip else nil

    	if type(sectionCtx.ShowTooltip) == "function" and type(sectionCtx.HideTooltip) == "function" then
    		maid:Give(row.MouseEnter:Connect(function()
    			if tooltipText and not destroyed then
    				sectionCtx.ShowTooltip(row, tooltipText)
    			end
    		end))
    		maid:Give(row.MouseLeave:Connect(function()
    			sectionCtx.HideTooltip(row)
    		end))
    		maid:Give(function()
    			sectionCtx.HideTooltip(row)
    		end)
    	end

    	local shield = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 0.42,
    		Visible = false,
    		ZIndex = 30,
    		Theme = { BackgroundColor3 = "Disabled" },
    		Parent = row,
    	})
    	Core.Corner(shield, 8)
    	Core.Icon(shield, "lock", 17, "DisabledText", {
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, -12, 0.5, 0),
    		ZIndex = 31,
    	})

    	local function UpdateVisibility()
    		if not destroyed then
    			row.Visible = userVisible and searchMatch
    		end
    	end

    	local searchTerms = string.lower(
    		tostring(opts.Name or opts.Title or "")
    			.. " "
    			.. tostring(opts.Subtitle or opts.Content or "")
    			.. " "
    			.. tostring(flagName or "")
    			.. " "
    			.. tostring(h.SearchExtra or "")
    	)

    	local searchEntry = {
    		SetMatched = function(matched: boolean)
    			searchMatch = matched
    			UpdateVisibility()
    		end,
    		Matches = function(query: string): boolean
    			if query == "" then
    				return true
    			end
    			return string.find(searchTerms, query, 1, true) ~= nil
    		end,
    		IsUserVisible = function(): boolean
    			return userVisible and not destroyed
    		end,
    	}
    	sectionCtx.RegisterSearch(searchEntry)

    	local function SetLocked(state: boolean)
    		locked = state == true
    		shield.Visible = locked
    		if titleLabel then
    			Theme:Bind(titleLabel, { TextColor3 = if locked then "DisabledText" else "Text" })
    		end
    		if h.OnLockChanged then
    			h.OnLockChanged(locked)
    		end
    	end

    	if opts.Locked then
    		SetLocked(true)
    	end

    	if flagName and h.Get and h.Set then
    		Config.Register(flagName, h.Get, h.Set)
    	end

    	local function DestroyControl()
    		if destroyed then
    			return
    		end
    		destroyed = true
    		sectionCtx.UnregisterSearch(searchEntry)
    		if flagName then
    			Config.Unregister(flagName)
    		end
    		sectionCtx.WindowMaid:Remove(DestroyControl)
    		maid:Clean()
    		if row.Parent then
    			row:Destroy()
    		end
    	end

    	sectionCtx.WindowMaid:Give(DestroyControl)

    	local publicApi: { [string]: any } = {}
    	for k, v in methods do
    		publicApi[k] = v
    	end

    	publicApi.SetTitle = function(_, text: string)
    		if titleLabel and not destroyed then
    			titleLabel.Text = tostring(text)
    			searchTerms = string.lower(tostring(text) .. " " .. tostring(flagName or ""))
    		end
    	end
    	publicApi.SetVisible = function(_, visible: boolean)
    		userVisible = visible == true
    		UpdateVisibility()
    	end
    	publicApi.SetLocked = function(_, state: boolean)
    		SetLocked(state)
    	end
    	publicApi.IsLocked = function(_): boolean
    		return locked
    	end
    	publicApi.SetTooltip = function(_, text: string?)
    		tooltipText = if type(text) == "string" and text ~= "" then text else nil
    		if not tooltipText and type(sectionCtx.HideTooltip) == "function" then
    			sectionCtx.HideTooltip(row)
    		end
    	end
    	publicApi.Destroy = function(_)
    		DestroyControl()
    	end

    	return Core.FreezeApi(publicApi), function(): boolean
    		return locked or destroyed or Core.IsUnloading == true
    	end
    end

    return Base
  end

  -- ============================================================================
  -- Module: src/Notifications
  -- ============================================================================
  __vlth_modules["src/Notifications"] = function(...)
    -- Veylith (VLTH) :: Top-Right Stacked Toast Notification System
    -- Plain Frame + Position slide + property fade (zero CanvasGroup font snap or UIStroke clipping!)

    local Import = ...
    local Core = Import("src/Core")
    local Theme = Core.Theme
    local Animations = Core.Animations
    local New = Core.New

    local RunService = game:GetService("RunService")

    local Notifications: { [string]: any } = {}

    local MAX_VISIBLE = 4
    local activeCount = 0
    local queue: { { Options: { [string]: any }, CloseRef: { Closed: boolean, Close: (() -> ())? } } } = {}
    local activeDismissers: { [(boolean?, number?) -> ()]: boolean } = {}
    local holderGui: ScreenGui? = nil
    local holderFrame: Frame? = nil

    local TYPE_COLOR: { [string]: string } = {
    	Info = "Info",
    	Success = "Success",
    	Warning = "Warning",
    	Error = "Error",
    }

    local TYPE_ICON: { [string]: string } = {
    	Info = "info",
    	Success = "check",
    	Warning = "alert",
    	Error = "alert",
    }

    local function EnsureHolder(): Frame
    	if holderFrame and holderFrame:IsDescendantOf(game) then
    		return holderFrame
    	end
    	local gui = Core.CreateScreenGui(240)
    	holderGui = gui
    	Core.RootMaid:Give(gui)
    	Core.RootMaid:Give(function()
    		activeCount = 0
    		table.clear(queue)
    		table.clear(activeDismissers)
    		holderGui = nil
    		holderFrame = nil
    	end)

    	local container = New("Frame", {
    		Name = "ToastStack",
    		AnchorPoint = Vector2.new(1, 0),
    		Position = UDim2.new(1, -18, 0, 18),
    		Size = UDim2.new(0, 324, 1, -36),
    		BackgroundTransparency = 1,
    		ClipsDescendants = false,
    		Parent = gui,
    	})
    	Core.List(container, 10, Enum.FillDirection.Vertical, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Top)
    	holderFrame = container
    	return container
    end

    local ProcessQueue: () -> ()

    local function ReleaseSlot()
    	activeCount = math.max(0, activeCount - 1)
    	ProcessQueue()
    end

    local function RenderToast(o: { [string]: any }, closeRef: { Closed: boolean, Close: (() -> ())? })
    	activeCount += 1
    	local parent = EnsureHolder()
    	local toastMaid = Core.Maid.new()

    	local kind = tostring(o.Type or "Info")
    	local colorKey = TYPE_COLOR[kind] or "Accent"
    	local iconName = TYPE_ICON[kind] or "info"

    	-- Decouple OuterCard height from DecorLayer so facets can NEVER stretch toast height!
    	local slot = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 72),
    		AutomaticSize = Enum.AutomaticSize.None,
    		BackgroundTransparency = 1,
    		ClipsDescendants = false,
    		LayoutOrder = Core.NextOrder(),
    		Parent = parent,
    	})

    	local card = New("Frame", {
    		Position = UDim2.fromOffset(0, 0),
    		Size = UDim2.fromScale(1, 1),
    		AutomaticSize = Enum.AutomaticSize.None,
    		BackgroundTransparency = 0.02,
    		ClipsDescendants = false,
    		ZIndex = 1,
    		Theme = { BackgroundColor3 = "Surface" },
    		Parent = slot,
    	})
    	Core.Corner(card, 11)
    	Core.Stroke(card, function(p)
    		return (p :: any)[colorKey] or p.Accent
    	end, 1, 0.3)

    	local decorLayer = New("Frame", {
    		Name = "DecorLayer",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ClipsDescendants = true,
    		ZIndex = 1,
    		Parent = card,
    	})
    	Core.Corner(decorLayer, 11)
    	Core.AddCrystalFacets(decorLayer, 11, true)

    	local body = New("Frame", {
    		Name = "ContentFrame",
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		ZIndex = 3,
    		Parent = card,
    	})
    	Core.Padding(body, 12, 14, 12, 14)
    	local bodyList = Core.List(body, 8, Enum.FillDirection.Vertical)

    	local function SyncToastHeight()
    		if closeRef.Closed or not slot.Parent then
    			return
    		end
    		local contentH = math.max(body.AbsoluteSize.Y, bodyList.AbsoluteContentSize.Y + 24)
    		slot.Size = UDim2.new(1, 0, 0, math.max(58, math.ceil(contentH)))
    	end
    	toastMaid:Give(body:GetPropertyChangedSignal("AbsoluteSize"):Connect(SyncToastHeight))
    	toastMaid:Give(bodyList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(SyncToastHeight))

    	local topRow = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		LayoutOrder = 1,
    		Parent = body,
    	})

    	local badge = New("Frame", {
    		Position = UDim2.fromOffset(0, 1),
    		Size = UDim2.fromOffset(30, 30),
    		BackgroundTransparency = 0.82,
    		Theme = { BackgroundColor3 = colorKey },
    		Parent = topRow,
    	})
    	Core.Corner(badge, 15)
    	Core.Stroke(badge, colorKey, 1, 0.42)
    	Core.Icon(badge, iconName, 16, colorKey)

    	local textCol = New("Frame", {
    		Position = UDim2.fromOffset(40, 0),
    		Size = UDim2.new(1, -64, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		Parent = topRow,
    	})
    	Core.List(textCol, 2)

    	Core.Text({
    		Text = tostring(o.Title or "Veylith"),
    		Font = Enum.Font.GothamBold,
    		TextSize = 13,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(1, 0, 0, 17),
    		LayoutOrder = 1,
    		Parent = textCol,
    	})

    	if o.Content and tostring(o.Content) ~= "" then
    		Core.Text({
    			Text = tostring(o.Content),
    			Font = Enum.Font.Gotham,
    			TextSize = 12,
    			TextWrapped = true,
    			TextYAlignment = Enum.TextYAlignment.Top,
    			Size = UDim2.new(1, 0, 0, 0),
    			AutomaticSize = Enum.AutomaticSize.Y,
    			LayoutOrder = 2,
    			Theme = { TextColor3 = "SubText" },
    			Parent = textCol,
    		})
    	end

    	local closeHovered = false
    	local closeBtn = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		AnchorPoint = Vector2.new(1, 0),
    		Position = UDim2.new(1, 0, 0, 0),
    		Size = UDim2.fromOffset(22, 22),
    		BackgroundTransparency = 1,
    		Theme = { BackgroundColor3 = "Elevated" },
    		Parent = topRow,
    	})
    	Core.Corner(closeBtn, 6)
    	local closeIcon = Core.Icon(closeBtn, "cross", 12, function(p)
    		return if closeHovered then p.Text else p.SubText
    	end)

    	local function Dismiss(immediate: boolean?, customDuration: number?)
    		if closeRef.Closed then
    			return
    		end
    		closeRef.Closed = true
    		activeDismissers[Dismiss] = nil
    		Core.RootMaid:Remove(toastMaid)
    		toastMaid:Clean()
    		if immediate then
    			Animations:HideImmediate(card, UDim2.fromOffset(0, 0))
    			if slot.Parent then
    				slot:Destroy()
    			end
    		else
    			Animations:FadeSlideOut(card, UDim2.fromOffset(0, 0), -8, function()
    				if slot.Parent then
    					slot:Destroy()
    				end
    			end, customDuration)
    		end
    		ReleaseSlot()
    	end
    	activeDismissers[Dismiss] = true
    	closeRef.Close = function()
    		Dismiss(false, nil)
    	end
    	Core.RootMaid:Give(toastMaid)

    	toastMaid:Give(closeBtn.MouseEnter:Connect(function()
    		closeHovered = true
    		Animations:Tween(closeBtn, { BackgroundTransparency = 0 }, "Fast", Theme.Motion.ColorStyle)
    		Theme:Refresh(closeIcon, true)
    	end))
    	toastMaid:Give(closeBtn.MouseLeave:Connect(function()
    		closeHovered = false
    		Animations:Tween(closeBtn, { BackgroundTransparency = 1 }, "Fast", Theme.Motion.ColorStyle)
    		Theme:Refresh(closeIcon, true)
    	end))
    	toastMaid:Give(closeBtn.MouseButton1Click:Connect(function()
    		Dismiss(false, nil)
    	end))

    	if type(o.Actions) == "table" and #o.Actions > 0 then
    		local actionRow = New("Frame", {
    			Size = UDim2.new(1, 0, 0, 26),
    			BackgroundTransparency = 1,
    			LayoutOrder = 2,
    			Parent = body,
    		})
    		Core.List(actionRow, 6, Enum.FillDirection.Horizontal)
    		for idx, act in o.Actions do
    			local isPrimary = idx == 1
    			local hovered = false
    			local btn = New("TextButton", {
    				Text = tostring(act.Name or "OK"),
    				Font = Enum.Font.GothamMedium,
    				TextSize = 12,
    				AutoButtonColor = false,
    				AutomaticSize = Enum.AutomaticSize.X,
    				Size = UDim2.fromOffset(0, 24),
    				LayoutOrder = idx,
    				Theme = {
    					BackgroundColor3 = function(p)
    						if isPrimary then
    							return if hovered then p.AccentHover else p.Accent
    						end
    						return if hovered then p.SurfaceHover else p.Elevated
    					end,
    					TextColor3 = if isPrimary then "AccentText" else "Text",
    				},
    				Parent = actionRow,
    			})
    			Core.Corner(btn, 6)
    			Core.Padding(btn, 0, 10, 0, 10)
    			if not isPrimary then
    				Core.Stroke(btn, "Stroke", 1)
    			end
    			toastMaid:Give(btn.MouseEnter:Connect(function()
    				hovered = true
    				Theme:Refresh(btn, true)
    			end))
    			toastMaid:Give(btn.MouseLeave:Connect(function()
    				hovered = false
    				Theme:Refresh(btn, true)
    			end))
    			toastMaid:Give(btn.MouseButton1Click:Connect(function()
    				Core.Fire(act.Callback)
    				Dismiss()
    			end))
    		end
    	end

    	local duration: number? = tonumber(o.Duration)
    	if o.Duration == false or duration == 0 or duration == math.huge then
    		duration = nil
    	else
    		duration = if duration and duration > 0 then duration else 4.5
    	end

    	if duration then
    		local timerRow = New("Frame", {
    			Size = UDim2.new(1, 0, 0, 14),
    			BackgroundTransparency = 1,
    			LayoutOrder = 3,
    			Parent = body,
    		})
    		local track = New("Frame", {
    			AnchorPoint = Vector2.new(0, 0.5),
    			Position = UDim2.new(0, 0, 0.5, 0),
    			Size = UDim2.new(1, -38, 0, 3),
    			Theme = { BackgroundColor3 = "Muted" },
    			Parent = timerRow,
    		})
    		Core.Corner(track, 2)

    		local fill = New("Frame", {
    			Size = UDim2.fromScale(1, 1),
    			Theme = { BackgroundColor3 = colorKey },
    			Parent = track,
    		})
    		Core.Corner(fill, 2)

    		local timeLabel = Core.Text({
    			AnchorPoint = Vector2.new(1, 0.5),
    			Position = UDim2.new(1, 0, 0.5, 0),
    			Size = UDim2.fromOffset(34, 14),
    			Text = string.format("%.1fs", duration),
    			Font = Enum.Font.GothamMedium,
    			TextSize = 10,
    			TextXAlignment = Enum.TextXAlignment.Right,
    			Theme = { TextColor3 = "SubText" },
    			Parent = timerRow,
    		})

    		local startClock = os.clock()
    		local totalDuration = duration :: number
    		toastMaid:Give(RunService.Heartbeat:Connect(function()
    			if closeRef.Closed or not card.Parent then
    				return
    			end
    			local elapsed = os.clock() - startClock
    			local rem = math.max(0, totalDuration - elapsed)
    			local frac = math.clamp(rem / totalDuration, 0, 1)
    			fill.Size = UDim2.fromScale(frac, 1)
    			timeLabel.Text = string.format("%.1fs", rem)
    			if rem <= 0 then
    				Dismiss()
    			end
    		end))
    	end

    	SyncToastHeight()
    	task.defer(SyncToastHeight)
    	Animations:FadeSlideIn(card, UDim2.fromOffset(0, 0), -8)
    end

    ProcessQueue = function()
    	while activeCount < MAX_VISIBLE and #queue > 0 do
    		local entry = table.remove(queue, 1)
    		if entry and not entry.CloseRef.Closed then
    			task.spawn(RenderToast, entry.Options, entry.CloseRef)
    		end
    	end
    end

    function Notifications:Notify(options: any)
    	local o: { [string]: any }
    	if type(options) == "string" then
    		o = { Title = "Veylith", Content = options }
    	elseif type(options) == "table" then
    		o = options
    	else
    		o = {}
    	end

    	local closeRef: { Closed: boolean, Close: (() -> ())? } = {
    		Closed = false,
    		Close = nil,
    	}

    	table.insert(queue, { Options = o, CloseRef = closeRef })
    	ProcessQueue()

    	return Core.FreezeApi({
    		Close = function()
    			if closeRef.Close then
    				closeRef.Close()
    			else
    				closeRef.Closed = true
    			end
    		end,
    		IsClosed = function(): boolean
    			return closeRef.Closed
    		end,
    	})
    end

    function Notifications:DismissAll(dur: number?)
    	table.clear(queue)
    	local immediate = dur ~= nil and dur <= 0
    	for dismiss in table.clone(activeDismissers) do
    		dismiss(immediate, dur)
    	end
    end

    return Notifications
  end

  -- ============================================================================
  -- Module: src/Components/Display
  -- ============================================================================
  __vlth_modules["src/Components/Display"] = function(...)
    -- Veylith (VLTH) :: Display Components
    -- Label, Paragraph, Divider, Banner, KeyValue, ProgressBar, Console, AudioPlayer, and Interactive 3D/2D PlayerProfile Viewport

    local Import = ...
    local Core = Import("src/Core")
    local Base = Import("src/Components/Base")
    local Assets = Import("src/Assets")
    local Config = Import("src/Config")
    local Notifications = Import("src/Notifications")
    local Theme = Core.Theme
    local Animations = Core.Animations
    local New = Core.New
    local Players = Core.Players
    local RunService = Core.RunService
    local SoundService = game:GetService("SoundService")

    local Display: { [string]: any } = {}

    ----------------------------------------------------------------------------------------------------
    -- Label
    ----------------------------------------------------------------------------------------------------

    function Display.CreateLabel(sectionCtx: any, options: any)
    	local o: { [string]: any }
    	if type(options) == "string" then
    		o = { Text = options, Name = options }
    	else
    		o = options or {}
    	end
    	local maid = Core.Maid.new()
    	local destroyed = false
    	local activeColor: any = o.Color or o.ColorKey or "SubText"

    	local row = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		LayoutOrder = Core.NextOrder(),
    		Parent = sectionCtx.Container,
    	})
    	Core.Padding(row, 2, 4, 2, 4)

    	local label = Core.Text({
    		Text = tostring(o.Text or o.Content or o.Name or ""),
    		Font = if o.Mono == true then Enum.Font.Code else Enum.Font.Gotham,
    		TextSize = tonumber(o.TextSize) or 13,
    		RichText = o.RichText == true,
    		TextWrapped = true,
    		TextYAlignment = Enum.TextYAlignment.Top,
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		Theme = {
    			TextColor3 = function(p)
    				if typeof(activeColor) == "Color3" then
    					return activeColor
    				end
    				return (p :: any)[tostring(activeColor)] or p.SubText
    			end,
    		},
    		Parent = row,
    	})

    	local function ApplyTextAndColor(newText: any, colorOrKey: (string | Color3)?)
    		if destroyed or not label.Parent then
    			return
    		end
    		if newText ~= nil then
    			label.Text = tostring(newText)
    		end
    		if colorOrKey ~= nil then
    			activeColor = colorOrKey
    			Theme:Refresh(label, true)
    		end
    	end

    	local bindGen = 0
    	local bindThread: thread? = nil

    	local function StopBind()
    		bindGen += 1
    		if bindThread then
    			pcall(task.cancel, bindThread)
    			bindThread = nil
    		end
    	end

    	maid:Give(function()
    		destroyed = true
    		StopBind()
    	end)

    	local api = Base.FinalizeControl(sectionCtx, row, label, o, maid, {
    		Set = function(_, text: any, colorOrKey: (string | Color3)?)
    			ApplyTextAndColor(text, colorOrKey)
    		end,
    		Get = function(_): string
    			return label.Text
    		end,
    		Bind = function(_, intervalSec: number, callback: () -> (string, (string | Color3)?))
    			assert(type(callback) == "function", "[Veylith] Label:Bind expects a callback function")
    			StopBind()
    			if destroyed then
    				return
    			end
    			local step = math.max(0.05, tonumber(intervalSec) or 1)
    			local myGen = bindGen
    			bindThread = task.spawn(function()
    				while not destroyed and bindGen == myGen and label.Parent do
    					local ok, nextText, nextColor = pcall(callback)
    					if ok and not destroyed and bindGen == myGen and label.Parent then
    						ApplyTextAndColor(nextText, nextColor)
    					end
    					task.wait(step)
    				end
    			end)
    		end,
    		Unbind = function(_)
    			StopBind()
    		end,
    	})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- Paragraph
    ----------------------------------------------------------------------------------------------------

    function Display.CreateParagraph(sectionCtx: any, options: { [string]: any })
    	local o = options or {}
    	local maid = Core.Maid.new()
    	local isRich = o.RichText == true

    	local row, _stroke, _state = Base.CreateRow(sectionCtx, nil, { Interactive = false, AutoY = true, BackgroundKey = "Muted" })
    	local inner = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		Parent = row,
    	})
    	Core.Padding(inner, 10, 12, 11, 13)
    	Core.List(inner, 4)

    	local titleLabel = Core.Text({
    		Text = tostring(o.Title or o.Name or "Info"),
    		Font = Enum.Font.GothamBold,
    		TextSize = 14,
    		RichText = isRich,
    		TextWrapped = true,
    		TextYAlignment = Enum.TextYAlignment.Top,
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		LayoutOrder = 1,
    		Parent = inner,
    	})

    	local bodyLabel = Core.Text({
    		Text = tostring(o.Content or o.Text or ""),
    		Font = Enum.Font.Gotham,
    		TextSize = 13,
    		RichText = isRich,
    		TextWrapped = true,
    		TextYAlignment = Enum.TextYAlignment.Top,
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		LayoutOrder = 2,
    		Theme = { TextColor3 = "SubText" },
    		Parent = inner,
    	})

    	local api = Base.FinalizeControl(sectionCtx, row, titleLabel, o, maid, {
    		Set = function(_, newTitleOrSpec: any, newContent: string?)
    			if type(newTitleOrSpec) == "table" then
    				if newTitleOrSpec.Title ~= nil then
    					titleLabel.Text = tostring(newTitleOrSpec.Title)
    				end
    				if newTitleOrSpec.Content ~= nil then
    					bodyLabel.Text = tostring(newTitleOrSpec.Content)
    				end
    			else
    				if newTitleOrSpec ~= nil then
    					titleLabel.Text = tostring(newTitleOrSpec)
    				end
    				if newContent ~= nil then
    					bodyLabel.Text = tostring(newContent)
    				end
    			end
    		end,
    	})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- Divider
    ----------------------------------------------------------------------------------------------------

    function Display.CreateDivider(sectionCtx: any)
    	local maid = Core.Maid.new()

    	local row = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 10),
    		BackgroundTransparency = 1,
    		LayoutOrder = Core.NextOrder(),
    		Parent = sectionCtx.Container,
    	})

    	local line = New("Frame", {
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.new(0, 0, 0.5, 0),
    		Size = UDim2.new(1, 0, 0, 1),
    		Theme = { BackgroundColor3 = "Stroke" },
    		Parent = row,
    	})
    	New("UIGradient", {
    		Transparency = NumberSequence.new({
    			NumberSequenceKeypoint.new(0, 0.85),
    			NumberSequenceKeypoint.new(0.25, 0.15),
    			NumberSequenceKeypoint.new(0.75, 0.15),
    			NumberSequenceKeypoint.new(1, 0.85),
    		}),
    		Parent = line,
    	})

    	local api = Base.FinalizeControl(sectionCtx, row, nil, { Name = "" }, maid, {})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- Welcome / Status Banner (Ideal for FullWidth = true / Span = 2 Hero Sections)
    ----------------------------------------------------------------------------------------------------

    function Display.CreateBanner(sectionCtx: any, options: { [string]: any })
    	local o = options or {}
    	local maid = Core.Maid.new()

    	-- Decouple OuterCard height from DecorLayer so facets/particles can NEVER stretch AutomaticSize!
    	local row = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 88),
    		AutomaticSize = Enum.AutomaticSize.None,
    		LayoutOrder = Core.NextOrder(),
    		ClipsDescendants = false,
    		ZIndex = 1,
    		Theme = { BackgroundColor3 = "Muted" },
    		Parent = sectionCtx.Container,
    	})
    	Core.Corner(row, 10)
    	Core.CrystalStroke(row, 1, 135, 0.22, 16)

    	local decorLayer = New("Frame", {
    		Name = "DecorLayer",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ClipsDescendants = true,
    		ZIndex = 1,
    		Parent = row,
    	})
    	Core.Corner(decorLayer, 10)
    	Core.AddCrystalFacets(decorLayer, 10, true)
    	Core.AddCrystalParticles(decorLayer, 12, maid, 10, sectionCtx.IsPageVisible)
    	Core.AddThemeMotif(decorLayer, {
    		Size = UDim2.fromOffset(132, 132),
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, 12, 0.5, 0),
    		Transparency = 0.89,
    		ColorKey = "AccentGlow",
    		ZIndex = 1,
    		Maid = maid,
    	})
    	Core.AddGlassRimLight(row, 4)

    	if type(sectionCtx.RegisterReveal) == "function" then
    		sectionCtx.RegisterReveal(row, {
    			DecorLayer = decorLayer,
    			CornerRadius = 10,
    			SpotlightSize = 180,
    			SurfaceTransparency = 0.89,
    			BorderTransparency = 0.22,
    			Radius = 110,
    			Maid = maid,
    		})
    	end

    	local inner = New("Frame", {
    		Name = "ContentFrame",
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		ZIndex = 3,
    		Parent = row,
    	})
    	Core.Padding(inner, 12, 14, 12, 14)
    	local innerList = Core.List(inner, 8)

    	local function SyncBannerHeight()
    		if not row.Parent then
    			return
    		end
    		local scScale = if type(sectionCtx.GetScale) == "function" then math.max(0.5, sectionCtx.GetScale()) else 1
    		local listH = innerList.AbsoluteContentSize.Y
    		local contentH = if listH > 0 then (listH / scScale + 24) else (inner.AbsoluteSize.Y / scScale)
    		row.Size = UDim2.new(1, 0, 0, math.max(54, math.ceil(contentH)))
    	end
    	maid:Give(inner:GetPropertyChangedSignal("AbsoluteSize"):Connect(SyncBannerHeight))
    	maid:Give(innerList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(SyncBannerHeight))
    	task.defer(SyncBannerHeight)

    	local titleLabel = Core.Text({
    		Text = tostring(o.Title or "Welcome to Veylith"),
    		Font = Enum.Font.GothamBold,
    		TextSize = 16,
    		TextWrapped = true,
    		TextYAlignment = Enum.TextYAlignment.Top,
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		LayoutOrder = 1,
    		Parent = inner,
    	})

    	local descLabel = Core.Text({
    		Text = tostring(o.Content or o.Description or ""),
    		Font = Enum.Font.Gotham,
    		TextSize = 13,
    		TextWrapped = true,
    		TextYAlignment = Enum.TextYAlignment.Top,
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		Visible = type(o.Content or o.Description) == "string" and (o.Content or o.Description) ~= "",
    		LayoutOrder = 2,
    		Theme = { TextColor3 = "SubText" },
    		Parent = inner,
    	})

    	local badgeValueLabels: { [string]: TextLabel } = {}
    	if type(o.Badges) == "table" and #o.Badges > 0 then
    		local badgeRow = New("Frame", {
    			Size = UDim2.new(1, 0, 0, 26),
    			BackgroundTransparency = 1,
    			LayoutOrder = 3,
    			Parent = inner,
    		})
    		Core.List(badgeRow, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    		for idx, b in o.Badges do
    			local colorKey = tostring(b.Color or (if b.Accent then "AccentBright" else "Stroke"))
    			local isAccent = b.Accent == true or b.Color ~= nil
    			local pill = New("Frame", {
    				Size = UDim2.fromOffset(0, 24),
    				AutomaticSize = Enum.AutomaticSize.X,
    				LayoutOrder = idx,
    				Theme = {
    					BackgroundColor3 = if isAccent then "Elevated" else "Background",
    				},
    				Parent = badgeRow,
    			})
    			Core.Corner(pill, 7)
    			Core.Padding(pill, 0, 10, 0, 10)
    			Core.Stroke(pill, colorKey, 1, if isAccent then 0.25 else 0.35)
    			Core.List(pill, 5, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    			if b.Label and tostring(b.Label) ~= "" then
    				Core.Text({
    					Text = tostring(b.Label) .. ":",
    					Font = Enum.Font.GothamMedium,
    					TextSize = 11,
    					AutomaticSize = Enum.AutomaticSize.X,
    					Size = UDim2.fromOffset(0, 24),
    					LayoutOrder = 1,
    					Theme = { TextColor3 = "SubText" },
    					Parent = pill,
    				})
    			end
    			local valLbl = Core.Text({
    				Text = tostring(b.Value or ""),
    				Font = Enum.Font.GothamBold,
    				TextSize = 11,
    				AutomaticSize = Enum.AutomaticSize.X,
    				Size = UDim2.fromOffset(0, 24),
    				LayoutOrder = 2,
    				Theme = { TextColor3 = if isAccent then colorKey else "Text" },
    				Parent = pill,
    			})
    			if b.Label then
    				badgeValueLabels[tostring(b.Label)] = valLbl
    			end
    		end
    	end

    	local api = Base.FinalizeControl(sectionCtx, row, titleLabel, o, maid, {
    		SetTitle = function(_, txt: string)
    			titleLabel.Text = tostring(txt)
    		end,
    		SetContent = function(_, txt: string)
    			descLabel.Text = tostring(txt)
    			descLabel.Visible = txt ~= ""
    		end,
    		SetBadge = function(_, labelKey: string, newVal: string)
    			local lbl = badgeValueLabels[labelKey]
    			if lbl then
    				lbl.Text = tostring(newVal)
    			end
    		end,
    	})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- KeyValue Row (Compact 33px Dashboard Metric Row with 18x18 Copy Icon)
    ----------------------------------------------------------------------------------------------------

    function Display.CreateKeyValue(sectionCtx: any, options: { [string]: any })
    	local o = options or {}
    	local maid = Core.Maid.new()
    	local currentVal = tostring(o.Value or "-")
    	local copyable = o.Copyable == true

    	local row, _stroke, _state = Base.CreateRow(sectionCtx, 33, { Interactive = false, BackgroundKey = "Muted" })
    	local pad = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		Parent = row,
    	})
    	Core.Padding(pad, 0, 10, 0, 12)

    	local keyLabel = Core.Text({
    		Text = tostring(o.Name or o.Key or "Metric"),
    		Font = Enum.Font.GothamMedium,
    		TextSize = 13,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(0.42, 0, 1, 0),
    		Theme = { TextColor3 = "SubText" },
    		Parent = pad,
    	})

    	local rightInset = if copyable then 34 else 0
    	local valLabel = Core.Text({
    		Text = currentVal,
    		Font = if o.Mono then Enum.Font.Code else Enum.Font.GothamMedium,
    		TextSize = if o.Mono then 12 else 13,
    		TextXAlignment = Enum.TextXAlignment.Right,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, -rightInset, 0.5, 0),
    		Size = UDim2.new(0.58, -rightInset - 6, 1, 0),
    		Theme = { TextColor3 = o.ValueColor or "Text" },
    		Parent = pad,
    	})

    	if copyable then
    		local hovered = false
    		local copyBtn = New("TextButton", {
    			Text = "",
    			AutoButtonColor = false,
    			AnchorPoint = Vector2.new(1, 0.5),
    			Position = UDim2.new(1, 0, 0.5, 0),
    			Size = UDim2.fromOffset(28, 28),
    			Theme = {
    				BackgroundColor3 = function(p)
    					return if hovered then p.SurfaceHover else p.Elevated
    				end,
    			},
    			Parent = pad,
    		})
    		Core.Corner(copyBtn, 6)
    		local copyStroke = Core.Stroke(copyBtn, function(p)
    			return if hovered then p.AccentBright else p.Stroke
    		end, 1, 0.25)
    		local copyIc = Core.Icon(copyBtn, "copy", 18, function(p)
    			return if hovered then p.Text else p.SubText
    		end)

    		maid:Give(copyBtn.MouseEnter:Connect(function()
    			hovered = true
    			Theme:Refresh(copyBtn, true)
    			Theme:Refresh(copyStroke, true)
    			Core.RefreshIcon(copyIc, true)
    		end))
    		maid:Give(copyBtn.MouseLeave:Connect(function()
    			hovered = false
    			Theme:Refresh(copyBtn, true)
    			Theme:Refresh(copyStroke, true)
    			Core.RefreshIcon(copyIc, true)
    		end))
    		maid:Give(copyBtn.MouseButton1Click:Connect(function()
    			local setclipboard = Core.GetEnvFn("setclipboard")
    			local copied = type(setclipboard) == "function" and pcall(setclipboard, currentVal)
    			Notifications:Notify({
    				Title = if copied then "Copied" else "Clipboard Unavailable",
    				Content = if copied
    					then (tostring(o.Name or "Value") .. " copied to clipboard.")
    					else currentVal,
    				Type = if copied then "Success" else "Info",
    				Duration = 2.5,
    			})
    		end))
    	end

    	local api = Base.FinalizeControl(sectionCtx, row, keyLabel, o, maid, {
    		Set = function(_, newVal: any)
    			currentVal = tostring(newVal or "")
    			valLabel.Text = currentVal
    		end,
    		Get = function(_): string
    			return currentVal
    		end,
    	})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- Interactive 3D / 2D PlayerProfile Card (Clones engine-assembled player.Character directly!)
    -- * Zero manual Motor6D/Accessory math -> accessories sit exactly where Roblox's engine placed them
    -- * Auto-updates on player.CharacterAdded (+0.8s settle) + manual Refresh button next to 3D/2D toggle
    -- * Natural X-axis drag, MouseWheel + (+/-) zoom, high-contrast hint pill, automatic 2D fallback
    ----------------------------------------------------------------------------------------------------

    function Display.CreatePlayerProfile(sectionCtx: any, options: { [string]: any }?)
    	local o = options or {}
    	local maid = Core.Maid.new()

    	local player = o.Player or Players.LocalPlayer
    	local userId = tonumber(o.UserId) or (if player then player.UserId else 1)
    	local displayName = tostring(o.DisplayName or (if player then player.DisplayName else "Player"))
    	local userName = tostring(o.Username or (if player then player.Name else "player"))
    	local accountAge = tonumber(o.AccountAge) or (if player then player.AccountAge else 0)

    	local row, _stroke, _state = Base.CreateRow(sectionCtx, nil, { Interactive = false, AutoY = true, BackgroundKey = "Muted" })
    	local inner = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		Parent = row,
    	})
    	Core.Padding(inner, 10, 10, 11, 10)
    	Core.List(inner, 8)

    	local stage = New("Frame", {
    		Size = UDim2.new(1, 0, 0, tonumber(o.ViewportHeight) or 224),
    		ClipsDescendants = true,
    		LayoutOrder = 1,
    		Theme = { BackgroundColor3 = "Background" },
    		Parent = inner,
    	})
    	Core.Corner(stage, 10)
    	Core.CrystalStroke(stage, 1, 135, 0.14, 14)

    	-- Deep radial-style accent backdrop behind the 3D character (updates live with active theme!)
    	local bgGradFrame = New("Frame", {
    		Name = "BackdropGradient",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		BackgroundTransparency = 0,
    		ZIndex = 1,
    		Parent = stage,
    	})
    	Core.Corner(bgGradFrame, 10)
    	local bgGrad = New("UIGradient", {
    		Rotation = 90,
    		Transparency = NumberSequence.new({
    			NumberSequenceKeypoint.new(0.00, 0.22),
    			NumberSequenceKeypoint.new(0.55, 0.48),
    			NumberSequenceKeypoint.new(1.00, 0.26),
    		}),
    		Parent = bgGradFrame,
    	})
    	Theme:BindGradient(bgGrad, function(p)
    		return ColorSequence.new({
    			ColorSequenceKeypoint.new(0.00, p.Background),
    			ColorSequenceKeypoint.new(0.62, p.Surface),
    			ColorSequenceKeypoint.new(1.00, p.AccentDark),
    		})
    	end)

    	-- Theme-aware background motif + live motif micro-particles behind the radial glow and 3D character
    	local stageDecor = New("Frame", {
    		Name = "StageDecorLayer",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ClipsDescendants = true,
    		ZIndex = 2,
    		Parent = stage,
    	})
    	Core.Corner(stageDecor, 10)
    	Core.AddThemeMotif(stageDecor, {
    		Size = UDim2.fromOffset(176, 176),
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.50),
    		Transparency = 0.88,
    		ColorKey = "AccentGlow",
    		ZIndex = 1,
    		Maid = maid,
    	})
    	Core.AddCrystalParticles(stageDecor, 12, maid, 10, sectionCtx.IsPageVisible)

    	-- Concentric radial glow layers centered behind character torso & podium
    	local outerHalo = New("Frame", {
    		Name = "RadialOuter",
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.52),
    		Size = UDim2.fromOffset(224, 224),
    		BackgroundTransparency = 0.80,
    		ZIndex = 2,
    		Theme = { BackgroundColor3 = "AccentDark" },
    		Parent = stage,
    	})
    	Core.Corner(outerHalo, 999)
    	Core.AddBreathingGlow(outerHalo, 0.77, 0.85, 1.35)

    	local midHalo = New("Frame", {
    		Name = "RadialMid",
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.50),
    		Size = UDim2.fromOffset(152, 152),
    		BackgroundTransparency = 0.85,
    		ZIndex = 2,
    		Theme = { BackgroundColor3 = "Accent" },
    		Parent = stage,
    	})
    	Core.Corner(midHalo, 999)
    	Core.AddBreathingGlow(midHalo, 0.82, 0.90, 1.75)

    	local coreHalo = New("Frame", {
    		Name = "RadialCore",
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.47),
    		Size = UDim2.fromOffset(88, 88),
    		BackgroundTransparency = 0.91,
    		ZIndex = 2,
    		Theme = { BackgroundColor3 = "AccentGlow" },
    		Parent = stage,
    	})
    	Core.Corner(coreHalo, 999)
    	Core.AddBreathingGlow(coreHalo, 0.89, 0.95, 2.15)

    	-- Upgraded 2-Layer Glowing Crystal Podium Backdrop (soft radial aura + dark glass disc + rotating accent ring)
    	local podiumAura = Core.Glow(stage, UDim2.fromOffset(216, 62), "Accent", 0.56, 2, {
    		Name = "PodiumAura",
    		Position = UDim2.fromScale(0.5, 0.875),
    	})
    	local auraMin = if podiumAura:IsA("ImageLabel") then 0.50 else 0.74
    	local auraMax = if podiumAura:IsA("ImageLabel") then 0.68 else 0.86
    	Core.AddBreathingGlow(podiumAura, auraMin, auraMax, 1.55)

    	local podiumRing = New("Frame", {
    		Name = "PodiumRing",
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.875),
    		Size = UDim2.fromOffset(166, 32),
    		BackgroundTransparency = 0.42,
    		ZIndex = 2,
    		Theme = { BackgroundColor3 = "Background" },
    		Parent = stage,
    	})
    	Core.Corner(podiumRing, 999)
    	local podiumRingStroke = New("UIStroke", {
    		Color = Color3.fromRGB(255, 255, 255),
    		Thickness = 1.4,
    		Transparency = 0.14,
    		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    		Parent = podiumRing,
    	})
    	local podiumRingGrad = New("UIGradient", {
    		Rotation = 0,
    		Parent = podiumRingStroke,
    	})
    	Theme:BindGradient(podiumRingGrad, function(p)
    		return ColorSequence.new({
    			ColorSequenceKeypoint.new(0.00, p.AccentGlow),
    			ColorSequenceKeypoint.new(0.28, p.AccentBright),
    			ColorSequenceKeypoint.new(0.60, p.AccentDark),
    			ColorSequenceKeypoint.new(0.88, p.Accent),
    			ColorSequenceKeypoint.new(1.00, p.AccentGlow),
    		})
    	end)
    	Core.AddLivingGradient(podiumRingGrad, "rotate", 44, 0)

    	local podiumCore = New("Frame", {
    		Name = "PodiumInnerSheen",
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.5),
    		Size = UDim2.new(0.74, 0, 0.62, 0),
    		BackgroundTransparency = 0.80,
    		ZIndex = 2,
    		Theme = { BackgroundColor3 = "AccentGlow" },
    		Parent = podiumRing,
    	})
    	Core.Corner(podiumCore, 999)
    	Core.AddBreathingGlow(podiumCore, 0.76, 0.88, 2.0)

    	local viewport = New("ViewportFrame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		Ambient = Color3.fromRGB(192, 184, 194),
    		LightColor = Color3.fromRGB(255, 240, 245),
    		LightDirection = Vector3.new(-0.35, -0.55, 0.75),
    		ZIndex = 3,
    		Parent = stage,
    	})

    	local worldModel = Instance.new("WorldModel")
    	worldModel.Parent = viewport

    	local camera = Instance.new("Camera")
    	camera.FieldOfView = 36
    	camera.Parent = viewport
    	viewport.CurrentCamera = camera

    	-- 2D Portrait View (used for 2D toggle mode AND as fallback when player.Character is absent)
    	local portraitImg = New("ImageLabel", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.5),
    		Size = UDim2.fromOffset(186, 186),
    		BackgroundTransparency = 1,
    		ScaleType = Enum.ScaleType.Fit,
    		Visible = false,
    		ZIndex = 4,
    		Parent = stage,
    	})
    	Core.Corner(portraitImg, 12)

    	local portraitLoaded = false
    	local function Ensure2DPortrait()
    		if portraitLoaded then
    			return
    		end
    		portraitLoaded = true
    		task.spawn(function()
    			local ok, thumb = pcall(function()
    				return Players:GetUserThumbnailAsync(
    					userId,
    					Enum.ThumbnailType.AvatarBust,
    					Enum.ThumbnailSize.Size352x352
    				)
    			end)
    			if ok and type(thumb) == "string" and portraitImg.Parent then
    				portraitImg.Image = thumb
    			end
    		end)
    	end

    		-- Interactive Drag Overlay
    	local dragHit = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		BackgroundTransparency = 1,
    		Size = UDim2.fromScale(1, 1),
    		ZIndex = 5,
    		Parent = stage,
    	})

    	-- High-contrast obsidian pill behind hint text so it never blends into the ruby podium!
    	local dragHintPill = New("Frame", {
    		AnchorPoint = Vector2.new(1, 1),
    		Position = UDim2.new(1, -8, 1, -8),
    		Size = UDim2.fromOffset(0, 20),
    		AutomaticSize = Enum.AutomaticSize.X,
    		BackgroundTransparency = 0.2,
    		ZIndex = 6,
    		Theme = { BackgroundColor3 = "Background" },
    		Parent = stage,
    	})
    	Core.Corner(dragHintPill, 6)
    	Core.Padding(dragHintPill, 0, 8, 0, 8)
    	Core.Stroke(dragHintPill, "Stroke", 1, 0.35)

    	Core.Text({
    		Text = "Drag to rotate  |  Scroll to zoom",
    		Font = Enum.Font.GothamMedium,
    		TextSize = 10,
    		AutomaticSize = Enum.AutomaticSize.X,
    		Size = UDim2.fromOffset(0, 20),
    		TextTransparency = 0.08,
    		ZIndex = 6,
    		Theme = { TextColor3 = "Text" },
    		Parent = dragHintPill,
    	})

    	-- Top-Right Controls Cluster: Compact Refresh Button + 3D/2D Mode Toggle
    	local topRightCluster = New("Frame", {
    		AnchorPoint = Vector2.new(1, 0),
    		Position = UDim2.new(1, -8, 0, 8),
    		Size = UDim2.fromOffset(0, 24),
    		AutomaticSize = Enum.AutomaticSize.X,
    		BackgroundTransparency = 1,
    		ZIndex = 7,
    		Parent = stage,
    	})
    	Core.List(topRightCluster, 6, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)

    	local refHovered = false
    	local refreshBtn = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		Size = UDim2.fromOffset(26, 24),
    		LayoutOrder = 1,
    		ZIndex = 7,
    		Theme = {
    			BackgroundColor3 = function(p)
    				return if refHovered then p.SurfaceHover else p.Elevated
    			end,
    		},
    		Parent = topRightCluster,
    	})
    	Core.Corner(refreshBtn, 6)
    	local refStroke = Core.Stroke(refreshBtn, function(p)
    		return if refHovered then p.AccentBright else p.Stroke
    	end, 1, 0.25)
    	local refIc = Core.Icon(refreshBtn, "refresh", 15, function(p)
    		return if refHovered then p.Text else p.SubText
    	end)

    	maid:Give(refreshBtn.MouseEnter:Connect(function()
    		refHovered = true
    		Theme:Refresh(refreshBtn, true)
    		Theme:Refresh(refStroke, true)
    		Core.RefreshIcon(refIc, true)
    	end))
    	maid:Give(refreshBtn.MouseLeave:Connect(function()
    		refHovered = false
    		Theme:Refresh(refreshBtn, true)
    		Theme:Refresh(refStroke, true)
    		Core.RefreshIcon(refIc, true)
    	end))

    	local mode3D = true
    	local modeHovered = false
    	local modeBtn = New("TextButton", {
    		Text = "3D",
    		Font = Enum.Font.GothamBold,
    		TextSize = 11,
    		AutoButtonColor = false,
    		Size = UDim2.fromOffset(36, 24),
    		LayoutOrder = 2,
    		ZIndex = 7,
    		Theme = {
    			BackgroundColor3 = function(p)
    				return if modeHovered then p.SurfaceHover else p.Elevated
    			end,
    			TextColor3 = "AccentGlow",
    		},
    		Parent = topRightCluster,
    	})
    	Core.Corner(modeBtn, 6)
    	local modeStroke = Core.Stroke(modeBtn, function(p)
    		return if modeHovered then p.AccentBright else p.Stroke
    	end, 1, 0.25)

    	maid:Give(modeBtn.MouseEnter:Connect(function()
    		modeHovered = true
    		Theme:Refresh(modeBtn, true)
    		Theme:Refresh(modeStroke, true)
    	end))
    	maid:Give(modeBtn.MouseLeave:Connect(function()
    		modeHovered = false
    		Theme:Refresh(modeBtn, true)
    		Theme:Refresh(modeStroke, true)
    	end))

    	-- Compact Zoom (+) / (-) Mini-Buttons (Bottom-Left of Viewport)
    	local zoomRow = New("Frame", {
    		AnchorPoint = Vector2.new(0, 1),
    		Position = UDim2.new(0, 8, 1, -8),
    		Size = UDim2.fromOffset(54, 24),
    		BackgroundTransparency = 1,
    		ZIndex = 7,
    		Parent = stage,
    	})
    	Core.List(zoomRow, 6, Enum.FillDirection.Horizontal)

    	local function MakeZoomBtn(label: string, orderIdx: number): TextButton
    		local h = false
    		local b = New("TextButton", {
    			Text = label,
    			Font = Enum.Font.GothamBold,
    			TextSize = 14,
    			AutoButtonColor = false,
    			Size = UDim2.fromOffset(24, 24),
    			LayoutOrder = orderIdx,
    			ZIndex = 7,
    			Theme = {
    				BackgroundColor3 = function(p)
    					return if h then p.SurfaceHover else p.Elevated
    				end,
    				TextColor3 = function(p)
    					return if h then p.Text else p.SubText
    				end,
    			},
    			Parent = zoomRow,
    		})
    		Core.Corner(b, 6)
    		local st = Core.Stroke(b, function(p)
    			return if h then p.AccentBright else p.Stroke
    		end, 1, 0.25)
    		maid:Give(b.MouseEnter:Connect(function()
    			h = true
    			Theme:Refresh(b, true)
    			Theme:Refresh(st, true)
    		end))
    		maid:Give(b.MouseLeave:Connect(function()
    			h = false
    			Theme:Refresh(b, true)
    			Theme:Refresh(st, true)
    		end))
    		return b
    	end

    	local zoomInBtn = MakeZoomBtn("+", 1)
    	local zoomOutBtn = MakeZoomBtn("-", 2)

    	-- Shared camera orbit & zoom state (persists smoothly across character refreshes!)
    	local minDist = 4.5
    	local maxDist = 13.5
    	local focus = Vector3.new(0, 0.12, 0)
    	local minPitch = math.rad(-25)
    	local maxPitch = math.rad(35)

    	local targetYaw = math.rad(14)
    	local targetPitch = math.rad(7)
    	local targetDist = 9.4
    	local curYaw = targetYaw
    	local curPitch = targetPitch
    	local curDist = targetDist
    	local yawVelocity = 0
    	local isDragging = false
    	local isHovered = false
    	local lastPos: Vector3? = nil
    	local UIS = Core.UIS

    	local function ApplyCamera()
    		local cosP = math.cos(curPitch)
    		local offset = Vector3.new(
    			math.sin(curYaw) * cosP * curDist,
    			math.sin(curPitch) * curDist,
    			-math.cos(curYaw) * cosP * curDist
    		)
    		camera.CFrame = CFrame.lookAt(focus + offset, focus)
    	end
    	ApplyCamera()

    	local function ApplyViewMode(is3D: boolean)
    		mode3D = is3D
    		modeBtn.Text = if mode3D then "3D" else "2D"
    		viewport.Visible = mode3D
    		zoomRow.Visible = mode3D
    		dragHintPill.Visible = mode3D
    		dragHit.Visible = mode3D
    		refreshBtn.Visible = mode3D
    		if not mode3D then
    			Ensure2DPortrait()
    			portraitImg.ImageTransparency = 1
    			portraitImg.Visible = true
    			Animations:Tween(portraitImg, { ImageTransparency = 0 }, "Fast", Enum.EasingStyle.Quint)
    		else
    			portraitImg.Visible = false
    		end
    	end

    	maid:Give(modeBtn.MouseButton1Click:Connect(function()
    		ApplyViewMode(not mode3D)
    	end))

    	-- Live character clone state (cleaned cleanly on every refresh & on Unload)
    	local rigMaid = Core.Maid.new()
    	maid:Give(rigMaid)

    	local function SnapshotLiveCharacter(prefer3D: boolean?)
    		rigMaid:Clean()
    		local char = if player then player.Character else nil
    		if not char or not char.Parent then
    			ApplyViewMode(false)
    			return
    		end

    		local okClone, clone = pcall(function()
    			local prevArch = char.Archivable
    			char.Archivable = true
    			local copied = char:Clone()
    			char.Archivable = prevArch
    			return copied
    		end)

    		if not stage.Parent then
    			if okClone and typeof(clone) == "Instance" then
    				pcall(clone.Destroy, clone)
    			end
    			return
    		end

    		if not okClone or typeof(clone) ~= "Instance" or not clone:IsA("Model") then
    			ApplyViewMode(false)
    			return
    		end

    		-- Strip scripts, UI overlays, particles, effects, and equipped tools
    		for _, desc in clone:GetDescendants() do
    			if desc:IsA("BaseScript")
    				or desc:IsA("ModuleScript")
    				or desc:IsA("BillboardGui")
    				or desc:IsA("SurfaceGui")
    				or desc:IsA("Sound")
    				or desc:IsA("ParticleEmitter")
    				or desc:IsA("Beam")
    				or desc:IsA("Trail")
    				or desc:IsA("ForceField")
    				or desc:IsA("Highlight")
    				or desc:IsA("Tool")
    				or desc:IsA("Animator") then
    				pcall(desc.Destroy, desc)
    			elseif desc:IsA("Humanoid") then
    				desc.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    				desc.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
    				desc.NameDisplayDistance = 0
    				desc.HealthDisplayDistance = 0
    			end
    		end

    		-- Anchor all BaseParts without touching any engine-assembled Accessory / Motor6D offsets!
    		for _, desc in clone:GetDescendants() do
    			if desc:IsA("BasePart") then
    				desc.Anchored = true
    				desc.CanCollide = false
    			end
    		end

    		local primary = clone:FindFirstChild("HumanoidRootPart")
    			or clone:FindFirstChild("UpperTorso")
    			or clone:FindFirstChild("Torso")
    			or clone:FindFirstChildWhichIsA("BasePart")
    		if not primary or not primary:IsA("BasePart") then
    			clone:Destroy()
    			ApplyViewMode(false)
    			return
    		end

    		clone.PrimaryPart = primary
    		clone.Parent = worldModel
    		rigMaid:Give(clone)

    		-- Align PrimaryPart cleanly at origin facing -Z straight toward camera (preserves all engine joints!)
    		clone:PivotTo(CFrame.new(0, 0, 0))

    		-- Measure vertical span from Head (+ normal headwear) to feet for balanced framing & podium height
    		local head = clone:FindFirstChild("Head")
    		local leftFoot = clone:FindFirstChild("LeftFoot") or clone:FindFirstChild("Left Leg")
    		local rightFoot = clone:FindFirstChild("RightFoot") or clone:FindFirstChild("Right Leg")

    		local headTopY = if head and head:IsA("BasePart") then (head.Position.Y + head.Size.Y * 0.5) else 2.5
    		local topY = headTopY + 0.35
    		for _, acc in clone:GetChildren() do
    			if acc:IsA("Accessory") then
    				local h = acc:FindFirstChild("Handle")
    				if h and h:IsA("BasePart") then
    					local accTop = h.Position.Y + h.Size.Y * 0.5
    					if accTop > topY and accTop <= headTopY + 1.8 then
    						topY = accTop
    					end
    				end
    			end
    		end

    		local botY = -2.8
    		if leftFoot and leftFoot:IsA("BasePart") then
    			botY = leftFoot.Position.Y - leftFoot.Size.Y * 0.5
    		elseif rightFoot and rightFoot:IsA("BasePart") then
    			botY = rightFoot.Position.Y - rightFoot.Size.Y * 0.5
    		else
    			local hum = clone:FindFirstChildOfClass("Humanoid")
    			if hum then
    				botY = -(hum.HipHeight + primary.Size.Y * 0.5)
    			end
    		end

    		local midY = (topY + botY) * 0.5
    		clone:PivotTo(CFrame.new(0, -midY, 0))
    		local feetY = botY - midY

    		-- 2-Layer 3D Crystal Podium directly beneath feet (dark glass core + glowing neon outer rim)
    		local podium = Instance.new("Part")
    		podium.Name = "Podium"
    		podium.Shape = Enum.PartType.Cylinder
    		podium.Anchored = true
    		podium.CanCollide = false
    		podium.Material = Enum.Material.Glass
    		podium.Reflectance = 0.14
    		podium.Size = Vector3.new(0.11, 2.95, 2.95)
    		podium.CFrame = CFrame.new(0, feetY - 0.08, 0) * CFrame.Angles(0, 0, math.rad(90))
    		podium.Color = Theme.Current.Background:Lerp(Theme.Current.Surface, 0.55)
    		podium.Transparency = 0.10
    		podium.Parent = worldModel
    		rigMaid:Give(podium)

    		local podiumRim = Instance.new("Part")
    		podiumRim.Name = "PodiumRim"
    		podiumRim.Shape = Enum.PartType.Cylinder
    		podiumRim.Anchored = true
    		podiumRim.CanCollide = false
    		podiumRim.Material = Enum.Material.Neon
    		podiumRim.Size = Vector3.new(0.05, 3.30, 3.30)
    		podiumRim.CFrame = CFrame.new(0, feetY - 0.11, 0) * CFrame.Angles(0, 0, math.rad(90))
    		podiumRim.Color = Theme.Current.AccentBright
    		podiumRim.Transparency = 0.22
    		podiumRim.Parent = worldModel
    		rigMaid:Give(podiumRim)

    		-- Keep 3D podium colors synchronized when user switches Theme palettes
    		rigMaid:Give(Theme:OnChanged(function(kind)
    			if kind == "Palette" then
    				if podium.Parent then
    					podium.Color = Theme.Current.Background:Lerp(Theme.Current.Surface, 0.55)
    				end
    				if podiumRim.Parent then
    					podiumRim.Color = Theme.Current.AccentBright
    				end
    			end
    		end))

    		-- Fit full body + hats + podium cleanly inside viewport
    		local totalH = math.clamp(topY - botY, 5.0, 7.8)
    		local halfFovRad = math.rad(camera.FieldOfView * 0.5)
    		targetDist = math.clamp(((totalH * 0.5) / math.tan(halfFovRad)) * 1.24, 8.6, 11.4)
    		curDist = targetDist
    		ApplyCamera()

    		if prefer3D then
    			ApplyViewMode(true)
    		end
    	end

    	-- Interactive drag, MouseWheel zoom, +/- zoom buttons, and smooth RenderStepped orbit (all in maid)
    	maid:Give(dragHit.MouseEnter:Connect(function()
    		isHovered = true
    	end))
    	maid:Give(dragHit.MouseLeave:Connect(function()
    		isHovered = false
    	end))
    	maid:Give(dragHit.InputBegan:Connect(function(input)
    		if Core.IsPointer(input) then
    			isDragging = true
    			lastPos = input.Position
    			yawVelocity = 0
    		end
    	end))
    	maid:Give(UIS.InputChanged:Connect(function(input)
    		if not mode3D then
    			return
    		end
    		if input.UserInputType == Enum.UserInputType.MouseWheel and isHovered then
    			targetDist = math.clamp(targetDist - input.Position.Z * 0.9, minDist, maxDist)
    			return
    		end
    		if isDragging and lastPos
    			and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
    			local delta = input.Position - lastPos
    			lastPos = input.Position
    			local dYaw = delta.X * 0.012
    			local dPitch = delta.Y * 0.009
    			targetYaw += dYaw
    			targetPitch = math.clamp(targetPitch + dPitch, minPitch, maxPitch)
    			yawVelocity = dYaw * 18
    		end
    	end))
    	maid:Give(UIS.InputEnded:Connect(function(input)
    		if isDragging and Core.IsPointer(input) then
    			isDragging = false
    			lastPos = nil
    		end
    	end))
    	maid:Give(zoomInBtn.MouseButton1Click:Connect(function()
    		targetDist = math.clamp(targetDist - 1.1, minDist, maxDist)
    	end))
    	maid:Give(zoomOutBtn.MouseButton1Click:Connect(function()
    		targetDist = math.clamp(targetDist + 1.1, minDist, maxDist)
    	end))
    	maid:Give(refreshBtn.MouseButton1Click:Connect(function()
    		SnapshotLiveCharacter(true)
    	end))
    	maid:Give(RunService.RenderStepped:Connect(function(dt: number)
    		if not viewport.Parent or not mode3D then
    			return
    		end
    		local clampedDt = math.min(dt, 0.05)
    		if not isDragging then
    			if math.abs(yawVelocity) > 0.02 then
    				targetYaw += yawVelocity * clampedDt
    				yawVelocity *= math.exp(-clampedDt * 5.5)
    			else
    				yawVelocity = 0
    				targetYaw += clampedDt * 0.34
    			end
    		end
    		local smooth = 1 - math.exp(-clampedDt * 12)
    		curYaw += (targetYaw - curYaw) * smooth
    		curPitch += (targetPitch - curPitch) * smooth
    		curDist += (targetDist - curDist) * smooth
    		ApplyCamera()
    	end))

    	-- Auto-refresh on CharacterAdded (+0.8s settle for accessories) via Maid
    	if player then
    		maid:Give(player.CharacterAdded:Connect(function()
    			task.delay(0.8, function()
    				if stage.Parent then
    					SnapshotLiveCharacter(mode3D)
    				end
    			end)
    		end))
    	end

    	-- Initial snapshot (async defer so layout settles first)
    	task.defer(function()
    		if stage.Parent then
    			SnapshotLiveCharacter(true)
    		end
    	end)

    	-- Player Nameplate Banner
    	local nameBlock = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 38),
    		BackgroundTransparency = 1,
    		LayoutOrder = 2,
    		Parent = inner,
    	})
    	Core.Text({
    		Text = displayName,
    		Font = Enum.Font.GothamBold,
    		TextSize = 15,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(1, 0, 0, 20),
    		Parent = nameBlock,
    	})
    	Core.Text({
    		Text = "@" .. userName,
    		Font = Enum.Font.Gotham,
    		TextSize = 12,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Position = UDim2.fromOffset(0, 20),
    		Size = UDim2.new(1, 0, 0, 16),
    		Theme = { TextColor3 = "SubText" },
    		Parent = nameBlock,
    	})

    	-- Compact Metadata Grid (UserId & Account Age)
    	local metaRow = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 44),
    		BackgroundTransparency = 1,
    		LayoutOrder = 3,
    		Parent = inner,
    	})

    	local function MakeStatTile(label: string, valText: string, isRight: boolean)
    		local tile = New("Frame", {
    			AnchorPoint = Vector2.new(if isRight then 1 else 0, 0),
    			Position = UDim2.fromScale(if isRight then 1 else 0, 0),
    			Size = UDim2.new(0.5, -4, 1, 0),
    			Theme = { BackgroundColor3 = "Background" },
    			Parent = metaRow,
    		})
    		Core.Corner(tile, 8)
    		Core.Stroke(tile, "Stroke", 1, 0.25)
    		Core.Text({
    			Text = label,
    			Font = Enum.Font.GothamMedium,
    			TextSize = 11,
    			TextXAlignment = Enum.TextXAlignment.Center,
    			Position = UDim2.fromOffset(0, 6),
    			Size = UDim2.new(1, 0, 0, 14),
    			Theme = { TextColor3 = "SubText" },
    			Parent = tile,
    		})
    		Core.Text({
    			Text = valText,
    			Font = Enum.Font.GothamBold,
    			TextSize = 13,
    			TextXAlignment = Enum.TextXAlignment.Center,
    			TextTruncate = Enum.TextTruncate.AtEnd,
    			Position = UDim2.fromOffset(0, 21),
    			Size = UDim2.new(1, 0, 0, 18),
    			Parent = tile,
    		})
    	end

    	MakeStatTile("UserId", tostring(userId), false)
    	MakeStatTile("Account Age", tostring(accountAge) .. " days", true)

    	local api = Base.FinalizeControl(sectionCtx, row, nil, {
    		Name = displayName .. " " .. userName .. " UserId Account Age",
    	}, maid, {
    		SetMode = function(_, mode: string)
    			ApplyViewMode(string.lower(tostring(mode)) ~= "2d")
    		end,
    	})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- ProgressBar (Smooth Animated Track Fill + Theme Accent Gradient)
    ----------------------------------------------------------------------------------------------------

    function Display.CreateProgressBar(sectionCtx: any, options: { [string]: any }?)
    	local o = options or {}
    	local maid = Core.Maid.new()
    	local destroyed = false

    	local minVal = tonumber(o.Min) or 0
    	local maxVal = tonumber(o.Max) or 100
    	if maxVal <= minVal then
    		maxVal = minVal + 100
    	end
    	local value = math.clamp(tonumber(o.Default) or minVal, minVal, maxVal)
    	local suffix = if o.Suffix ~= nil then tostring(o.Suffix) else "%"
    	local showPercent = o.ShowPercent ~= false
    	local valueTextOpt = o.ValueText

    	local row, _stroke, _state = Base.CreateRow(sectionCtx, 50, { Interactive = false, BackgroundKey = "Muted" })
    	local pad = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		Parent = row,
    	})
    	Core.Padding(pad, 8, 12, 9, 13)

    	local topRow = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 18),
    		BackgroundTransparency = 1,
    		Parent = pad,
    	})

    	local titleLabel = Core.Text({
    		Text = tostring(o.Name or o.Title or "Progress"),
    		Font = Enum.Font.GothamMedium,
    		TextSize = 13,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(1, -86, 1, 0),
    		Parent = topRow,
    	})

    	local valueLabel = Core.Text({
    		Text = "",
    		Font = Enum.Font.GothamBold,
    		TextSize = 12,
    		TextXAlignment = Enum.TextXAlignment.Right,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		AnchorPoint = Vector2.new(1, 0),
    		Position = UDim2.fromScale(1, 0),
    		Size = UDim2.fromOffset(84, 18),
    		Theme = { TextColor3 = "AccentGlow" },
    		Parent = topRow,
    	})

    	local track = New("Frame", {
    		AnchorPoint = Vector2.new(0, 1),
    		Position = UDim2.fromScale(0, 1),
    		Size = UDim2.new(1, 0, 0, 8),
    		ClipsDescendants = true,
    		Theme = { BackgroundColor3 = "Background" },
    		Parent = pad,
    	})
    	Core.Corner(track, 4)
    	Core.Stroke(track, "Stroke", 1, 0.35)

    	local initFrac = math.clamp((value - minVal) / (maxVal - minVal), 0, 1)
    	local fill = New("Frame", {
    		Size = UDim2.fromScale(initFrac, 1),
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		Parent = track,
    	})
    	Core.Corner(fill, 4)
    	local fillGrad = New("UIGradient", {
    		Rotation = 0,
    		Parent = fill,
    	})
    	Theme:BindGradient(fillGrad, function(p)
    		return ColorSequence.new({
    			ColorSequenceKeypoint.new(0.00, p.AccentDark),
    			ColorSequenceKeypoint.new(0.45, p.Accent),
    			ColorSequenceKeypoint.new(0.82, p.AccentBright),
    			ColorSequenceKeypoint.new(1.00, p.AccentGlow),
    		})
    	end)
    	Core.AddLivingGradient(fillGrad, "wander", 0.55, 0, 0.25)

    	local function FormatDisplay(v: number, customText: string?): string
    		if customText ~= nil then
    			return tostring(customText)
    		end
    		if type(valueTextOpt) == "function" then
    			local ok, formatted = pcall(valueTextOpt, v, minVal, maxVal)
    			if ok and formatted ~= nil then
    				return tostring(formatted)
    			end
    		elseif type(valueTextOpt) == "string" and valueTextOpt ~= "" then
    			return valueTextOpt
    		end
    		if showPercent then
    			local pct = math.round(((v - minVal) / (maxVal - minVal)) * 100)
    			return tostring(pct) .. suffix
    		end
    		if v == math.floor(v) then
    			return tostring(math.floor(v)) .. suffix
    		end
    		return string.format("%.1f%s", v, suffix)
    	end

    	local function ApplyValue(newVal: number, customText: string?, animate: boolean?)
    		if destroyed or not fill.Parent then
    			return
    		end
    		value = math.clamp(tonumber(newVal) or minVal, minVal, maxVal)
    		local frac = math.clamp((value - minVal) / (maxVal - minVal), 0, 1)
    		valueLabel.Text = FormatDisplay(value, customText)
    		if animate == false or Theme.Motion.Duration <= 0 then
    			Animations:Cancel(fill)
    			fill.Size = UDim2.fromScale(frac, 1)
    		else
    			Animations:Tween(fill, { Size = UDim2.fromScale(frac, 1) }, "Duration", Theme.Motion.Style)
    		end
    	end

    	ApplyValue(value, nil, false)
    	maid:Give(function()
    		destroyed = true
    	end)

    	local api = Base.FinalizeControl(sectionCtx, row, titleLabel, o, maid, {
    		Set = function(_, newVal: number, customText: string?)
    			ApplyValue(newVal, customText, true)
    		end,
    		SetRange = function(_, newMin: number, newMax: number)
    			local lo = tonumber(newMin) or 0
    			local hi = tonumber(newMax) or (lo + 100)
    			if hi <= lo then
    				hi = lo + 1
    			end
    			minVal = lo
    			maxVal = hi
    			ApplyValue(value, nil, true)
    		end,
    		Get = function(_): number
    			return value
    		end,
    	})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- Console / Embedded Terminal Logger (Ring Buffer, Level Colors, AutoScroll, Copy & Clear)
    ----------------------------------------------------------------------------------------------------

    local CONSOLE_LEVEL_COLOR: { [string]: string } = {
    	info = "Info",
    	success = "Success",
    	warning = "Warning",
    	warn = "Warning",
    	error = "Error",
    	debug = "SubText",
    }

    local CONSOLE_LEVEL_TAG: { [string]: string } = {
    	info = "INFO",
    	success = "OK",
    	warning = "WARN",
    	warn = "WARN",
    	error = "ERR",
    	debug = "DBG",
    }

    function Display.CreateConsole(sectionCtx: any, options: { [string]: any }?)
    	local o = options or {}
    	local maid = Core.Maid.new()
    	local destroyed = false

    	local height = math.max(96, tonumber(o.Height) or 190)
    	local maxLines = math.max(10, math.floor(tonumber(o.MaxLines) or 150))
    	local showTimestamps = o.Timestamps ~= false
    	local autoScroll = o.AutoScroll ~= false
    	local richText = o.RichText == true
    	local monospace = o.Monospace ~= false

    	local row, _stroke, _state = Base.CreateRow(sectionCtx, nil, { Interactive = false, AutoY = true, BackgroundKey = "Muted" })
    	local inner = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		Parent = row,
    	})
    	Core.Padding(inner, 9, 10, 10, 10)
    	Core.List(inner, 7)

    	-- Compact Console Header: Title + Line Count Pill + [AutoScroll] [Copy] [Clear]
    	local header = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 24),
    		BackgroundTransparency = 1,
    		LayoutOrder = 1,
    		Parent = inner,
    	})

    	local leftGroup = New("Frame", {
    		Size = UDim2.new(1, -158, 1, 0),
    		BackgroundTransparency = 1,
    		Parent = header,
    	})
    	Core.List(leftGroup, 7, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    	local titleLabel = Core.Text({
    		Text = tostring(o.Name or o.Title or "Console"),
    		Font = Enum.Font.GothamBold,
    		TextSize = 13,
    		AutomaticSize = Enum.AutomaticSize.X,
    		Size = UDim2.fromOffset(0, 24),
    		LayoutOrder = 1,
    		Parent = leftGroup,
    	})

    	local countPill = New("Frame", {
    		Size = UDim2.fromOffset(0, 18),
    		AutomaticSize = Enum.AutomaticSize.X,
    		LayoutOrder = 2,
    		Theme = { BackgroundColor3 = "Background" },
    		Parent = leftGroup,
    	})
    	Core.Corner(countPill, 5)
    	Core.Padding(countPill, 0, 6, 0, 6)
    	Core.Stroke(countPill, "Stroke", 1, 0.35)

    	local countLabel = Core.Text({
    		Text = "0/" .. tostring(maxLines),
    		Font = Enum.Font.Code,
    		TextSize = 10,
    		AutomaticSize = Enum.AutomaticSize.X,
    		Size = UDim2.fromOffset(0, 18),
    		Theme = { TextColor3 = "SubText" },
    		Parent = countPill,
    	})

    	local actionsRow = New("Frame", {
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, 0, 0.5, 0),
    		Size = UDim2.fromOffset(0, 22),
    		AutomaticSize = Enum.AutomaticSize.X,
    		BackgroundTransparency = 1,
    		Parent = header,
    	})
    	Core.List(actionsRow, 5, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)

    	local function MakeActionChip(labelText: string, orderIdx: number, isToggleActive: (() -> boolean)?): (TextButton, UIStroke)
    		local hovered = false
    		local btn = New("TextButton", {
    			Text = labelText,
    			Font = Enum.Font.GothamMedium,
    			TextSize = 10,
    			AutoButtonColor = false,
    			AutomaticSize = Enum.AutomaticSize.X,
    			Size = UDim2.fromOffset(0, 22),
    			LayoutOrder = orderIdx,
    			Theme = {
    				BackgroundColor3 = function(p)
    					if isToggleActive and isToggleActive() then
    						return if hovered then p.AccentHover else p.AccentDark
    					end
    					return if hovered then p.SurfaceHover else p.Elevated
    				end,
    				TextColor3 = function(p)
    					if isToggleActive and isToggleActive() then
    						return p.AccentGlow
    					end
    					return if hovered then p.Text else p.SubText
    				end,
    			},
    			Parent = actionsRow,
    		})
    		Core.Corner(btn, 5)
    		Core.Padding(btn, 0, 7, 0, 7)
    		local st = Core.Stroke(btn, function(p)
    			if isToggleActive and isToggleActive() then
    				return p.AccentBright
    			end
    			return if hovered then p.StrokeHover else p.Stroke
    		end, 1, 0.3)
    		maid:Give(btn.MouseEnter:Connect(function()
    			hovered = true
    			Theme:Refresh(btn, true)
    			Theme:Refresh(st, true)
    		end))
    		maid:Give(btn.MouseLeave:Connect(function()
    			hovered = false
    			Theme:Refresh(btn, true)
    			Theme:Refresh(st, true)
    		end))
    		return btn, st
    	end

    	local autoBtn, autoStroke = MakeActionChip(if autoScroll then "Auto" else "Paused", 1, function()
    		return autoScroll
    	end)
    	local copyBtn = MakeActionChip("Copy", 2, nil)
    	local clearBtn = MakeActionChip("Clear", 3, nil)

    	-- Fixed-height dark terminal viewport
    	local viewportBox = New("Frame", {
    		Size = UDim2.new(1, 0, 0, height),
    		ClipsDescendants = true,
    		LayoutOrder = 2,
    		Theme = { BackgroundColor3 = "Background" },
    		Parent = inner,
    	})
    	Core.Corner(viewportBox, 7)
    	Core.Stroke(viewportBox, "Stroke", 1, 0.25)

    	local logScroll = New("ScrollingFrame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ScrollBarThickness = 3,
    		ScrollBarImageTransparency = 0.25,
    		CanvasSize = UDim2.new(),
    		AutomaticCanvasSize = Enum.AutomaticSize.Y,
    		BorderSizePixel = 0,
    		Theme = { ScrollBarImageColor3 = "Accent" },
    		Parent = viewportBox,
    	})
    	Core.Padding(logScroll, 7, 9, 8, 9)
    	Core.List(logScroll, 3)

    	type LogEntry = {
    		Label: TextLabel,
    		Raw: string,
    	}
    	local entries: { LogEntry } = {}
    	local scrollQueued = false

    	local function UpdateCounter()
    		if countLabel.Parent then
    			countLabel.Text = string.format("%d/%d", #entries, maxLines)
    		end
    	end

    	local function ScrollToBottom()
    		if scrollQueued or not autoScroll or destroyed then
    			return
    		end
    		scrollQueued = true
    		task.defer(function()
    			scrollQueued = false
    			if not destroyed and autoScroll and logScroll.Parent then
    				logScroll.CanvasPosition = Vector2.new(0, math.max(0, logScroll.AbsoluteCanvasSize.Y))
    			end
    		end)
    	end

    	local function RefreshAutoButton()
    		autoBtn.Text = if autoScroll then "Auto" else "Paused"
    		Theme:Refresh(autoBtn, true)
    		Theme:Refresh(autoStroke, true)
    	end

    	local function AppendLine(text: any, level: string?)
    		if destroyed or not logScroll.Parent then
    			return
    		end
    		local lvlKey = string.lower(tostring(level or "Info"))
    		local colorKey = CONSOLE_LEVEL_COLOR[lvlKey] or "Text"
    		local tag = CONSOLE_LEVEL_TAG[lvlKey]

    		local msg = tostring(text or "")
    		local prefix = ""
    		if showTimestamps then
    			local okTime, stamp = pcall(os.date, "%H:%M:%S")
    			if okTime and type(stamp) == "string" then
    				prefix = "[" .. stamp .. "] "
    			end
    		end
    		if tag then
    			prefix = prefix .. "[" .. tag .. "] "
    		end
    		local fullLine = prefix .. msg

    		-- Ring buffer: prune oldest entry when exceeding MaxLines
    		while #entries >= maxLines do
    			local oldest = table.remove(entries, 1)
    			if oldest and oldest.Label.Parent then
    				oldest.Label:Destroy()
    			end
    		end

    		local lineLbl = Core.Text({
    			Text = fullLine,
    			Font = if monospace then Enum.Font.Code else Enum.Font.Gotham,
    			TextSize = 12,
    			RichText = richText,
    			TextWrapped = true,
    			TextXAlignment = Enum.TextXAlignment.Left,
    			TextYAlignment = Enum.TextYAlignment.Top,
    			Size = UDim2.new(1, 0, 0, 0),
    			AutomaticSize = Enum.AutomaticSize.Y,
    			LayoutOrder = Core.NextOrder(),
    			Theme = { TextColor3 = colorKey },
    			Parent = logScroll,
    		})
    		table.insert(entries, {
    			Label = lineLbl,
    			Raw = fullLine,
    		})
    		UpdateCounter()
    		ScrollToBottom()
    	end

    	local function ClearLines()
    		for i = #entries, 1, -1 do
    			local item = entries[i]
    			if item.Label.Parent then
    				item.Label:Destroy()
    			end
    		end
    		table.clear(entries)
    		UpdateCounter()
    		if logScroll.Parent then
    			logScroll.CanvasPosition = Vector2.new(0, 0)
    		end
    	end

    	maid:Give(autoBtn.MouseButton1Click:Connect(function()
    		autoScroll = not autoScroll
    		RefreshAutoButton()
    		if autoScroll then
    			ScrollToBottom()
    		end
    	end))
    	maid:Give(copyBtn.MouseButton1Click:Connect(function()
    		local lines: { string } = {}
    		for _, item in entries do
    			table.insert(lines, item.Raw)
    		end
    		local joined = table.concat(lines, "\n")
    		local setclipboard = Core.GetEnvFn("setclipboard")
    		local copied = type(setclipboard) == "function" and pcall(setclipboard, joined)
    		Notifications:Notify({
    			Title = if copied then "Console Copied" else "Clipboard Unavailable",
    			Content = if copied
    				then string.format("Copied %d log lines to clipboard.", #lines)
    				else "Executor does not expose setclipboard.",
    			Type = if copied then "Success" else "Info",
    			Duration = 2.5,
    		})
    	end))
    	maid:Give(clearBtn.MouseButton1Click:Connect(ClearLines))

    	maid:Give(function()
    		destroyed = true
    		table.clear(entries)
    	end)

    	local api = Base.FinalizeControl(sectionCtx, row, titleLabel, o, maid, {
    		Log = function(_, text: any, level: string?)
    			AppendLine(text, level)
    		end,
    		Info = function(_, text: any)
    			AppendLine(text, "Info")
    		end,
    		Success = function(_, text: any)
    			AppendLine(text, "Success")
    		end,
    		Warn = function(_, text: any)
    			AppendLine(text, "Warning")
    		end,
    		Error = function(_, text: any)
    			AppendLine(text, "Error")
    		end,
    		Debug = function(_, text: any)
    			AppendLine(text, "Debug")
    		end,
    		Clear = function(_)
    			ClearLines()
    		end,
    		SetAutoScroll = function(_, state: boolean)
    			autoScroll = state == true
    			RefreshAutoButton()
    			if autoScroll then
    				ScrollToBottom()
    			end
    		end,
    		GetAutoScroll = function(_): boolean
    			return autoScroll
    		end,
    		GetLines = function(_): { string }
    			local out: { string } = {}
    			for _, item in entries do
    				table.insert(out, item.Raw)
    			end
    			return out
    		end,
    	})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- AudioPlayer (Music Player with Live Visualizer, Scrubber, Volume, Tracklist & GitHub assets/sts/)
    ----------------------------------------------------------------------------------------------------

    local function FormatClock(seconds: number): string
    	if type(seconds) ~= "number" or seconds ~= seconds or seconds < 0 then
    		return "00:00"
    	end
    	local total = math.floor(seconds)
    	local mins = math.floor(total / 60)
    	local secs = total % 60
    	return string.format("%02d:%02d", mins, secs)
    end

    local function NormalizeTrackEntry(entry: any, idx: number, defaultArtist: string): { Title: string, Artist: string, Source: any }?
    	if type(entry) == "number" then
    		return {
    			Title = "Track " .. tostring(idx),
    			Artist = defaultArtist,
    			Source = entry,
    		}
    	elseif type(entry) == "string" and entry ~= "" then
    		local cleanName = entry:match("([^/\\]+)$") or entry
    		cleanName = cleanName:gsub("%?.*$", ""):gsub("%.[^%.]+$", ""):gsub("[_%-]+", " ")
    		if cleanName == "" or cleanName:match("^rbxassetid") or cleanName:match("^%d+$") then
    			cleanName = "Track " .. tostring(idx)
    		end
    		return {
    			Title = cleanName,
    			Artist = defaultArtist,
    			Source = entry,
    		}
    	elseif type(entry) == "table" then
    		local src = entry.Source or entry.source or entry.SoundId or entry.Id or entry.Url or entry.url or entry.File or entry.file
    		if src == nil or src == "" then
    			return nil
    		end
    		local fallbackName = if type(src) == "string"
    			then (src:match("([^/\\]+)$") or ("Track " .. tostring(idx))):gsub("%?.*$", ""):gsub("%.[^%.]+$", ""):gsub("[_%-]+", " ")
    			else ("Track " .. tostring(idx))
    		if fallbackName == "" or fallbackName:match("^rbxassetid") then
    			fallbackName = "Track " .. tostring(idx)
    		end
    		return {
    			Title = tostring(entry.Title or entry.title or entry.Name or entry.name or fallbackName),
    			Artist = tostring(entry.Artist or entry.artist or defaultArtist),
    			Source = src,
    		}
    	end
    	return nil
    end

    function Display.CreateAudioPlayer(sectionCtx: any, options: { [string]: any }?)
    	local o = options or {}
    	local maid = Core.Maid.new()
    	local destroyed = false
    	local UIS = Core.UIS

    	local defaultArtist = tostring(o.Artist or "Veylith OST")
    	local tracks: { { Title: string, Artist: string, Source: any } } = {}
    	local currentIndex = 0
    	local isPlaying = false
    	local isLoading = false
    	local isLocked = o.Locked == true
    	local loadGen = 0
    	local discoverGen = 0
    	local statusText = "Idle"

    	local volume = math.clamp(tonumber(o.Volume) or 0.5, 0, 1)
    	local muted = o.Muted == true
    	local shuffle = o.Shuffle == true
    	local loopMode = tostring(o.LoopMode or "Playlist")
    	if loopMode ~= "Playlist" and loopMode ~= "Track" and loopMode ~= "Off" then
    		loopMode = "Playlist"
    	end
    	local showPlaylist = o.ShowPlaylist == true
    	local autoPlay = o.AutoPlay == true
    	local hasGitHubSource = o.AutoDiscover == true or o.GitHub ~= nil or o.Path ~= nil or (o.Tracks == nil and o.AutoDiscover ~= false)
    	local baseUrlOverride: string? = if type(o.BaseUrl) == "string" and o.BaseUrl ~= "" then o.BaseUrl else nil
    	local githubPath = tostring(o.Path or "assets/sts")

    	local sound = Instance.new("Sound")
    	sound.Name = Core.RandomId(10)
    	sound.Volume = if muted then 0 else volume
    	sound.Looped = false
    	sound.Parent = SoundService

    	maid:Give(function()
    		destroyed = true
    		loadGen += 1
    		discoverGen += 1
    		pcall(function()
    			sound:Stop()
    			sound.SoundId = ""
    			sound:Destroy()
    		end)
    	end)

    	local row, _rowStroke, _rowState = Base.CreateRow(sectionCtx, nil, {
    		Interactive = false,
    		AutoY = true,
    		BackgroundKey = "Muted",
    	})

    	local inner = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		Parent = row,
    	})
    	Core.Padding(inner, 10, 11, 11, 11)
    	Core.List(inner, 9)

    	-- 1. Header: Music Emblem + Title/Meta + Live 7-Bar Equalizer Visualizer
    	local header = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 38),
    		BackgroundTransparency = 1,
    		LayoutOrder = 1,
    		Parent = inner,
    	})

    	local artBadge = New("Frame", {
    		Size = UDim2.fromOffset(36, 36),
    		Position = UDim2.fromOffset(0, 1),
    		Theme = {
    			BackgroundColor3 = function(p)
    				return if isPlaying then p.AccentDark else p.Elevated
    			end,
    		},
    		Parent = header,
    	})
    	Core.Corner(artBadge, 9)
    	local artStroke = Core.Stroke(artBadge, function(p)
    		return if isPlaying then p.AccentBright else p.Stroke
    	end, 1, 0.25)
    	local artGlow = Core.Glow(artBadge, 46, "Accent", if isPlaying then 0.52 else 1, artBadge.ZIndex)
    	local artIcon = Core.Icon(artBadge, "music", 18, function(p)
    		return if isPlaying then p.AccentGlow else p.SubText
    	end, { ZIndex = artBadge.ZIndex + 1 })

    	local titleCol = New("Frame", {
    		Position = UDim2.fromOffset(46, 0),
    		Size = UDim2.new(1, -104, 1, 0),
    		BackgroundTransparency = 1,
    		Parent = header,
    	})

    	local trackTitleLabel = Core.Text({
    		Text = tostring(o.Name or o.Title or "Music Player"),
    		Font = Enum.Font.GothamBold,
    		TextSize = 13,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(1, 0, 0, 18),
    		Position = UDim2.fromOffset(0, 2),
    		Parent = titleCol,
    	})

    	local trackMetaLabel = Core.Text({
    		Text = "Ready",
    		Font = Enum.Font.Gotham,
    		TextSize = 11,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(1, 0, 0, 15),
    		Position = UDim2.fromOffset(0, 20),
    		Theme = { TextColor3 = "SubText" },
    		Parent = titleCol,
    	})

    	local eqBox = New("Frame", {
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, 0, 0.5, 0),
    		Size = UDim2.fromOffset(48, 28),
    		BackgroundTransparency = 1,
    		Parent = header,
    	})

    	local eqBars: { Frame } = {}
    	local eqHeights: { number } = {}
    	local EQ_COUNT = 7
    	for i = 1, EQ_COUNT do
    		local bar = New("Frame", {
    			AnchorPoint = Vector2.new(0, 1),
    			Position = UDim2.new(0, (i - 1) * 7, 1, 0),
    			Size = UDim2.fromOffset(4, 4),
    			Theme = {
    				BackgroundColor3 = function(p)
    					if not isPlaying then
    						return p.StrokeHover
    					end
    					return if i % 2 == 0 then p.AccentGlow else p.AccentBright
    				end,
    			},
    			Parent = eqBox,
    		})
    		Core.Corner(bar, 2)
    		eqBars[i] = bar
    		eqHeights[i] = 4
    	end

    	-- 2. Timeline Scrubber + Clock Row
    	local timeBlock = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 30),
    		BackgroundTransparency = 1,
    		LayoutOrder = 2,
    		Parent = inner,
    	})

    	local scrubHit = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		BackgroundTransparency = 1,
    		Size = UDim2.new(1, 0, 0, 16),
    		Position = UDim2.fromOffset(0, 0),
    		Parent = timeBlock,
    	})

    	local scrubTrack = New("Frame", {
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.new(0, 0, 0.5, 0),
    		Size = UDim2.new(1, 0, 0, 4),
    		Theme = { BackgroundColor3 = "Background" },
    		Parent = scrubHit,
    	})
    	Core.Corner(scrubTrack, 2)
    	Core.Stroke(scrubTrack, "Stroke", 1, 0.45)

    	local scrubFill = New("Frame", {
    		Size = UDim2.new(0, 0, 1, 0),
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		Parent = scrubTrack,
    	})
    	Core.Corner(scrubFill, 2)
    	local scrubGrad = New("UIGradient", { Parent = scrubFill })
    	Theme:BindGradient(scrubGrad, function(p)
    		return ColorSequence.new({
    			ColorSequenceKeypoint.new(0, p.AccentDark),
    			ColorSequenceKeypoint.new(0.6, p.Accent),
    			ColorSequenceKeypoint.new(1, p.AccentGlow),
    		})
    	end)

    	local scrubKnob = New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.new(0, 0, 0.5, 0),
    		Size = UDim2.fromOffset(10, 10),
    		Theme = { BackgroundColor3 = "AccentGlow" },
    		ZIndex = scrubFill.ZIndex + 2,
    		Parent = scrubTrack,
    	})
    	Core.Corner(scrubKnob, 5)
    	Core.Stroke(scrubKnob, "Background", 1.5, 0.1)

    	local clockRow = New("Frame", {
    		Position = UDim2.fromOffset(0, 16),
    		Size = UDim2.new(1, 0, 0, 14),
    		BackgroundTransparency = 1,
    		Parent = timeBlock,
    	})

    	local elapsedLabel = Core.Text({
    		Text = "00:00",
    		Font = Enum.Font.Code,
    		TextSize = 10,
    		Size = UDim2.fromOffset(44, 14),
    		Theme = { TextColor3 = "SubText" },
    		Parent = clockRow,
    	})

    	local indexLabel = Core.Text({
    		Text = "0 / 0",
    		Font = Enum.Font.Code,
    		TextSize = 10,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		AnchorPoint = Vector2.new(0.5, 0),
    		Position = UDim2.new(0.5, 0, 0, 0),
    		Size = UDim2.fromOffset(80, 14),
    		Theme = { TextColor3 = "SubText" },
    		Parent = clockRow,
    	})

    	local durationLabel = Core.Text({
    		Text = "00:00",
    		Font = Enum.Font.Code,
    		TextSize = 10,
    		TextXAlignment = Enum.TextXAlignment.Right,
    		AnchorPoint = Vector2.new(1, 0),
    		Position = UDim2.new(1, 0, 0, 0),
    		Size = UDim2.fromOffset(44, 14),
    		Theme = { TextColor3 = "SubText" },
    		Parent = clockRow,
    	})

    	-- 3. Transport Controls Row
    	local transportRow = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 34),
    		BackgroundTransparency = 1,
    		LayoutOrder = 3,
    		Parent = inner,
    	})
    	Core.List(transportRow, 6, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center)

    	local function MakeIconButton(iconName: string, w: number, h: number, iconSz: number, orderIdx: number, isActiveFn: (() -> boolean)?, isPrimary: boolean?): (TextButton, GuiObject, UIStroke)
    		local hovered = false
    		local btn = New("TextButton", {
    			Text = "",
    			AutoButtonColor = false,
    			Size = UDim2.fromOffset(w, h),
    			LayoutOrder = orderIdx,
    			BackgroundColor3 = if isPrimary then Color3.fromRGB(255, 255, 255) else nil,
    			Theme = if isPrimary
    				then nil
    				else {
    					BackgroundColor3 = function(p)
    						if isActiveFn and isActiveFn() then
    							return if hovered then p.AccentHover else p.AccentDark
    						end
    						return if hovered then p.SurfaceHover else p.Elevated
    					end,
    				},
    			Parent = transportRow,
    		})
    		Core.Corner(btn, if isPrimary then 9 else 7)

    		if isPrimary then
    			local grad = New("UIGradient", { Rotation = 25, Parent = btn })
    			Theme:BindGradient(grad, function(p)
    				return ColorSequence.new({
    					ColorSequenceKeypoint.new(0, p.AccentDark),
    					ColorSequenceKeypoint.new(0.5, p.Accent),
    					ColorSequenceKeypoint.new(1, p.AccentBright),
    				})
    			end)
    			Core.AddLivingGradient(grad, "wander", 1, 25, 0.35)
    		end

    		local st = Core.Stroke(btn, function(p)
    			if isPrimary then
    				return if hovered then p.AccentGlow else p.AccentBright
    			end
    			if isActiveFn and isActiveFn() then
    				return p.AccentBright
    			end
    			return if hovered then p.StrokeHover else p.Stroke
    		end, 1, if isPrimary then 0.2 else 0.35)

    		local ic = Core.Icon(btn, iconName, iconSz, function(p)
    			if isPrimary then
    				return Color3.fromRGB(255, 255, 255)
    			end
    			if isActiveFn and isActiveFn() then
    				return p.AccentGlow
    			end
    			return if hovered then p.Text else p.SubText
    		end, { ZIndex = btn.ZIndex + 2 })

    		maid:Give(btn.MouseEnter:Connect(function()
    			if isLocked then
    				return
    			end
    			hovered = true
    			if not isPrimary then
    				Theme:Refresh(btn, true)
    			end
    			Theme:Refresh(st, true)
    			Core.RefreshIcon(ic, true)
    		end))
    		maid:Give(btn.MouseLeave:Connect(function()
    			hovered = false
    			if not isPrimary then
    				Theme:Refresh(btn, true)
    			end
    			Theme:Refresh(st, true)
    			Core.RefreshIcon(ic, true)
    		end))

    		return btn, ic, st
    	end

    	local shuffleBtn, shuffleIcon, shuffleStroke = MakeIconButton("shuffle", 28, 28, 14, 1, function()
    		return shuffle
    	end, false)
    	local prevBtn = MakeIconButton("skip_back", 30, 28, 15, 2, nil, false)
    	local playBtn, playIcon = MakeIconButton("play", 44, 32, 16, 3, nil, true)
    	local nextBtn = MakeIconButton("skip_forward", 30, 28, 15, 4, nil, false)
    	local loopBtn, loopIcon, loopStroke = MakeIconButton("repeat", 28, 28, 14, 5, function()
    		return loopMode ~= "Off"
    	end, false)

    	local loopOneBadge = Core.Text({
    		Text = "1",
    		Font = Enum.Font.GothamBold,
    		TextSize = 8,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		AnchorPoint = Vector2.new(1, 0),
    		Position = UDim2.new(1, -2, 0, 1),
    		Size = UDim2.fromOffset(10, 10),
    		Visible = loopMode == "Track",
    		ZIndex = loopBtn.ZIndex + 3,
    		Theme = { TextColor3 = "AccentGlow" },
    		Parent = loopBtn,
    	})

    	local queueBtn, queueIcon, queueStroke = MakeIconButton("grid", 28, 28, 14, 6, function()
    		return showPlaylist
    	end, false)

    	local refreshBtn: TextButton? = nil
    	if hasGitHubSource then
    		local rBtn = MakeIconButton("refresh", 28, 28, 14, 7, nil, false)
    		refreshBtn = rBtn
    	end

    	-- 4. Volume Row
    	local volRow = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 22),
    		BackgroundTransparency = 1,
    		LayoutOrder = 4,
    		Parent = inner,
    	})

    	local muteBtn = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		Size = UDim2.fromOffset(22, 22),
    		BackgroundTransparency = 1,
    		Parent = volRow,
    	})
    	local muteIcon = Core.Icon(muteBtn, if muted or volume <= 0 then "volume_x" else "volume", 15, function(p)
    		return if muted or volume <= 0 then p.Error else p.SubText
    	end)

    	local volHit = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		BackgroundTransparency = 1,
    		Position = UDim2.fromOffset(28, 0),
    		Size = UDim2.new(1, -68, 1, 0),
    		Parent = volRow,
    	})

    	local volTrack = New("Frame", {
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.new(0, 0, 0.5, 0),
    		Size = UDim2.new(1, 0, 0, 4),
    		Theme = { BackgroundColor3 = "Background" },
    		Parent = volHit,
    	})
    	Core.Corner(volTrack, 2)
    	Core.Stroke(volTrack, "Stroke", 1, 0.45)

    	local volFill = New("Frame", {
    		Size = UDim2.new(volume, 0, 1, 0),
    		Theme = { BackgroundColor3 = "Accent" },
    		Parent = volTrack,
    	})
    	Core.Corner(volFill, 2)

    	local volKnob = New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.new(volume, 0, 0.5, 0),
    		Size = UDim2.fromOffset(9, 9),
    		Theme = { BackgroundColor3 = "AccentGlow" },
    		ZIndex = volFill.ZIndex + 2,
    		Parent = volTrack,
    	})
    	Core.Corner(volKnob, 5)

    	local volLabel = Core.Text({
    		Text = tostring(math.round(volume * 100)) .. "%",
    		Font = Enum.Font.Code,
    		TextSize = 10,
    		TextXAlignment = Enum.TextXAlignment.Right,
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, 0, 0.5, 0),
    		Size = UDim2.fromOffset(34, 16),
    		Theme = { TextColor3 = "SubText" },
    		Parent = volRow,
    	})

    	-- 5. Collapsible Tracklist Drawer
    	local playlistBox = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 118),
    		Visible = showPlaylist,
    		ClipsDescendants = true,
    		LayoutOrder = 5,
    		Theme = { BackgroundColor3 = "Background" },
    		Parent = inner,
    	})
    	Core.Corner(playlistBox, 7)
    	Core.Stroke(playlistBox, "Stroke", 1, 0.35)

    	local playlistScroll = New("ScrollingFrame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		BorderSizePixel = 0,
    		CanvasSize = UDim2.new(0, 0, 0, 0),
    		AutomaticCanvasSize = Enum.AutomaticSize.Y,
    		ScrollBarThickness = 2,
    		ScrollingDirection = Enum.ScrollingDirection.Y,
    		Theme = { ScrollBarImageColor3 = "Accent" },
    		Parent = playlistBox,
    	})
    	Core.Padding(playlistScroll, 5, 5, 5, 5)
    	Core.List(playlistScroll, 3)

    	local playlistItems: { { Frame: TextButton, IndexLabel: TextLabel, TitleLabel: TextLabel, Index: number } } = {}

    	local function RefreshControlStyles()
    		if destroyed or not row.Parent then
    			return
    		end
    		Core.SetIcon(playIcon, if isPlaying then "pause" else "play")
    		Theme:Refresh(artBadge, true)
    		Theme:Refresh(artStroke, true)
    		Core.RefreshIcon(artIcon, true)
    		if artGlow:IsA("ImageLabel") then
    			Animations:Tween(artGlow, { ImageTransparency = if isPlaying then 0.52 else 1 }, "Fast")
    		else
    			Animations:Tween(artGlow, { BackgroundTransparency = if isPlaying then 0.72 else 1 }, "Fast")
    		end
    		for _, bar in eqBars do
    			Theme:Refresh(bar, false)
    		end

    		Theme:Refresh(shuffleBtn, true)
    		Theme:Refresh(shuffleStroke, true)
    		Core.RefreshIcon(shuffleIcon, true)

    		Theme:Refresh(loopBtn, true)
    		Theme:Refresh(loopStroke, true)
    		Core.RefreshIcon(loopIcon, true)
    		loopOneBadge.Visible = loopMode == "Track"

    		Theme:Refresh(queueBtn, true)
    		Theme:Refresh(queueStroke, true)
    		Core.RefreshIcon(queueIcon, true)
    		playlistBox.Visible = showPlaylist
    	end

    	local function UpdateHeaderDisplay()
    		if destroyed or not row.Parent then
    			return
    		end
    		local tr = tracks[currentIndex]
    		if tr then
    			trackTitleLabel.Text = tr.Title
    			trackMetaLabel.Text = tr.Artist .. " - " .. statusText
    			indexLabel.Text = string.format("%d / %d", currentIndex, #tracks)
    		else
    			trackTitleLabel.Text = tostring(o.Name or o.Title or "Music Player")
    			trackMetaLabel.Text = statusText
    			indexLabel.Text = "0 / 0"
    		end
    	end

    	local function RefreshPlaylistHighlight()
    		for _, item in playlistItems do
    			if item.Frame.Parent then
    				Theme:Refresh(item.Frame, false)
    				Theme:Refresh(item.IndexLabel, false)
    				Theme:Refresh(item.TitleLabel, false)
    			end
    		end
    	end

    	local SelectTrackInternal: (number, boolean?) -> ()

    	local function RebuildPlaylistUi()
    		for _, item in playlistItems do
    			if item.Frame.Parent then
    				item.Frame:Destroy()
    			end
    		end
    		table.clear(playlistItems)

    		if #tracks == 0 then
    			local emptyLbl = Core.Text({
    				Text = if hasGitHubSource then "Drop .mp3/.ogg files in assets/sts/" else "No tracks in queue",
    				Font = Enum.Font.Gotham,
    				TextSize = 11,
    				TextXAlignment = Enum.TextXAlignment.Center,
    				Size = UDim2.new(1, 0, 0, 26),
    				Theme = { TextColor3 = "SubText" },
    				Parent = playlistScroll,
    			})
    			table.insert(playlistItems, {
    				Frame = emptyLbl :: any,
    				IndexLabel = emptyLbl,
    				TitleLabel = emptyLbl,
    				Index = -1,
    			})
    			return
    		end

    		for i, tr in tracks do
    			local idx = i
    			local hovered = false
    			local btn = New("TextButton", {
    				Text = "",
    				AutoButtonColor = false,
    				Size = UDim2.new(1, 0, 0, 24),
    				LayoutOrder = idx,
    				Theme = {
    					BackgroundColor3 = function(p)
    						if currentIndex == idx then
    							return p.AccentDark
    						end
    						return if hovered then p.SurfaceHover else p.Elevated
    					end,
    				},
    				Parent = playlistScroll,
    			})
    			Core.Corner(btn, 5)
    			Core.Padding(btn, 0, 7, 0, 7)

    			local numLbl = Core.Text({
    				Text = string.format("%02d", idx),
    				Font = Enum.Font.Code,
    				TextSize = 10,
    				Size = UDim2.fromOffset(20, 24),
    				Theme = {
    					TextColor3 = function(p)
    						return if currentIndex == idx then p.AccentGlow else p.SubText
    					end,
    				},
    				Parent = btn,
    			})

    			local nameLbl = Core.Text({
    				Text = tr.Title,
    				Font = Enum.Font.GothamMedium,
    				TextSize = 11,
    				TextTruncate = Enum.TextTruncate.AtEnd,
    				Position = UDim2.fromOffset(24, 0),
    				Size = UDim2.new(1, -24, 1, 0),
    				Theme = {
    					TextColor3 = function(p)
    						return if currentIndex == idx then p.Text else p.SubText
    					end,
    				},
    				Parent = btn,
    			})

    			maid:Give(btn.MouseEnter:Connect(function()
    				hovered = true
    				Theme:Refresh(btn, true)
    			end))
    			maid:Give(btn.MouseLeave:Connect(function()
    				hovered = false
    				Theme:Refresh(btn, true)
    			end))
    			maid:Give(btn.MouseButton1Click:Connect(function()
    				if isLocked then
    					return
    				end
    				SelectTrackInternal(idx, true)
    			end))

    			table.insert(playlistItems, {
    				Frame = btn,
    				IndexLabel = numLbl,
    				TitleLabel = nameLbl,
    				Index = idx,
    			})
    		end
    	end

    	local function ApplyVolumeVisuals()
    		local effective = if muted then 0 else volume
    		sound.Volume = effective
    		volFill.Size = UDim2.new(effective, 0, 1, 0)
    		volKnob.Position = UDim2.new(effective, 0, 0.5, 0)
    		volLabel.Text = if muted then "MUTE" else (tostring(math.round(volume * 100)) .. "%")
    		Core.SetIcon(muteIcon, if muted or volume <= 0 then "volume_x" else "volume")
    		Core.RefreshIcon(muteIcon, true)
    	end

    	local function SetVolume(val: number)
    		volume = math.clamp(tonumber(val) or 0.5, 0, 1)
    		if volume > 0 and muted then
    			muted = false
    		end
    		ApplyVolumeVisuals()
    	end

    	local function PlayCurrent()
    		if destroyed or isLocked or Core.IsUnloading then
    			return
    		end
    		if #tracks == 0 then
    			statusText = "No tracks"
    			UpdateHeaderDisplay()
    			return
    		end
    		if currentIndex < 1 or currentIndex > #tracks then
    			SelectTrackInternal(1, true)
    			return
    		end
    		if isLoading then
    			return
    		end
    		if sound.SoundId == "" then
    			SelectTrackInternal(currentIndex, true)
    			return
    		end
    		isPlaying = true
    		statusText = "Playing"
    		if sound.TimePosition > 0.05 and sound.TimeLength > 0 and sound.TimePosition < sound.TimeLength - 0.1 then
    			pcall(sound.Resume, sound)
    		else
    			pcall(sound.Play, sound)
    		end
    		UpdateHeaderDisplay()
    		RefreshControlStyles()
    	end

    	local function PauseCurrent()
    		isPlaying = false
    		pcall(sound.Pause, sound)
    		statusText = if #tracks > 0 then "Paused" else "Idle"
    		UpdateHeaderDisplay()
    		RefreshControlStyles()
    	end

    	local function StopCurrent()
    		loadGen += 1
    		isLoading = false
    		isPlaying = false
    		pcall(sound.Stop, sound)
    		sound.TimePosition = 0
    		statusText = if #tracks > 0 then "Stopped" else "Idle"
    		scrubFill.Size = UDim2.new(0, 0, 1, 0)
    		scrubKnob.Position = UDim2.new(0, 0, 0.5, 0)
    		elapsedLabel.Text = "00:00"
    		UpdateHeaderDisplay()
    		RefreshControlStyles()
    	end

    	local function PickNextIndex(direction: number): number
    		local count = #tracks
    		if count == 0 then
    			return 0
    		end
    		if count == 1 then
    			return 1
    		end
    		if shuffle then
    			local picked = currentIndex
    			for _ = 1, 8 do
    				local candidate = math.random(1, count)
    				if candidate ~= currentIndex then
    					picked = candidate
    					break
    				end
    			end
    			return picked
    		end
    		local nextIdx = currentIndex + direction
    		if nextIdx > count then
    			nextIdx = 1
    		elseif nextIdx < 1 then
    			nextIdx = count
    		end
    		return nextIdx
    	end

    	SelectTrackInternal = function(index: number, shouldPlay: boolean?)
    		if destroyed or #tracks == 0 then
    			return
    		end
    		local clamped = math.clamp(math.floor(index), 1, #tracks)
    		currentIndex = clamped
    		local tr = tracks[currentIndex]

    		loadGen += 1
    		local myGen = loadGen
    		isLoading = true
    		isPlaying = false
    		pcall(sound.Stop, sound)
    		sound.SoundId = ""
    		sound.TimePosition = 0
    		scrubFill.Size = UDim2.new(0, 0, 1, 0)
    		scrubKnob.Position = UDim2.new(0, 0, 0.5, 0)
    		elapsedLabel.Text = "00:00"
    		durationLabel.Text = "00:00"
    		statusText = "Loading..."
    		UpdateHeaderDisplay()
    		RefreshPlaylistHighlight()
    		RefreshControlStyles()

    		if type(o.OnTrackChange) == "function" then
    			task.spawn(pcall, o.OnTrackChange, tr, currentIndex)
    		end

    		task.spawn(function()
    			local uri = Assets:LoadAudio(tr.Title, tr.Source, false, baseUrlOverride)
    			if destroyed or myGen ~= loadGen or Core.IsUnloading then
    				return
    			end
    			isLoading = false
    			if not uri then
    				statusText = "Audio unavailable"
    				UpdateHeaderDisplay()
    				RefreshControlStyles()
    				return
    			end

    			sound.SoundId = uri
    			sound.TimePosition = 0
    			ApplyVolumeVisuals()

    			if shouldPlay then
    				isPlaying = true
    				statusText = "Playing"
    				pcall(sound.Play, sound)
    			else
    				isPlaying = false
    				statusText = "Ready"
    			end
    			UpdateHeaderDisplay()
    			RefreshControlStyles()
    		end)
    	end

    	-- Sequential rotation when a track finishes naturally
    	maid:Give(sound.Ended:Connect(function()
    		if destroyed or isLoading or not isPlaying or Core.IsUnloading then
    			return
    		end
    		if loopMode == "Track" then
    			sound.TimePosition = 0
    			pcall(sound.Play, sound)
    			return
    		end
    		if loopMode == "Playlist" and #tracks > 0 then
    			if #tracks == 1 then
    				sound.TimePosition = 0
    				pcall(sound.Play, sound)
    			else
    				SelectTrackInternal(PickNextIndex(1), true)
    			end
    			return
    		end
    		-- LoopMode == "Off": advance sequentially until last track, then stop
    		if not shuffle and currentIndex < #tracks then
    			SelectTrackInternal(currentIndex + 1, true)
    		else
    			isPlaying = false
    			statusText = "Finished"
    			UpdateHeaderDisplay()
    			RefreshControlStyles()
    		end
    	end))

    	-- Interactive Scrubber & Volume Dragging (works at any UIScale)
    	local scrubbing = false
    	local draggingVol = false

    	local function UpdateScrubFromX(screenX: number)
    		local absPos = scrubTrack.AbsolutePosition.X
    		local absW = math.max(scrubTrack.AbsoluteSize.X, 1)
    		local frac = math.clamp((screenX - absPos) / absW, 0, 1)
    		scrubFill.Size = UDim2.new(frac, 0, 1, 0)
    		scrubKnob.Position = UDim2.new(frac, 0, 0.5, 0)
    		local len = sound.TimeLength
    		if len > 0 then
    			sound.TimePosition = frac * len
    			elapsedLabel.Text = FormatClock(frac * len)
    		end
    	end

    	local function UpdateVolumeFromX(screenX: number)
    		local absPos = volTrack.AbsolutePosition.X
    		local absW = math.max(volTrack.AbsoluteSize.X, 1)
    		local frac = math.clamp((screenX - absPos) / absW, 0, 1)
    		SetVolume(frac)
    	end

    	maid:Give(scrubHit.InputBegan:Connect(function(input: InputObject)
    		if isLocked then
    			return
    		end
    		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
    			scrubbing = true
    			UpdateScrubFromX(input.Position.X)
    		end
    	end))

    	maid:Give(volHit.InputBegan:Connect(function(input: InputObject)
    		if isLocked then
    			return
    		end
    		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
    			draggingVol = true
    			UpdateVolumeFromX(input.Position.X)
    		end
    	end))

    	maid:Give(UIS.InputChanged:Connect(function(input: InputObject)
    		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
    			return
    		end
    		if scrubbing then
    			UpdateScrubFromX(input.Position.X)
    		elseif draggingVol then
    			UpdateVolumeFromX(input.Position.X)
    		end
    	end))

    	maid:Give(UIS.InputEnded:Connect(function(input: InputObject)
    		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
    			scrubbing = false
    			draggingVol = false
    		end
    	end))

    	-- Transport Buttons
    	maid:Give(playBtn.MouseButton1Click:Connect(function()
    		if isLocked then
    			return
    		end
    		if isPlaying then
    			PauseCurrent()
    		else
    			PlayCurrent()
    		end
    	end))

    	maid:Give(prevBtn.MouseButton1Click:Connect(function()
    		if isLocked or #tracks == 0 then
    			return
    		end
    		if sound.TimePosition > 3.5 and isPlaying then
    			sound.TimePosition = 0
    			return
    		end
    		SelectTrackInternal(PickNextIndex(-1), isPlaying or true)
    	end))

    	maid:Give(nextBtn.MouseButton1Click:Connect(function()
    		if isLocked or #tracks == 0 then
    			return
    		end
    		SelectTrackInternal(PickNextIndex(1), isPlaying or true)
    	end))

    	maid:Give(shuffleBtn.MouseButton1Click:Connect(function()
    		if isLocked then
    			return
    		end
    		shuffle = not shuffle
    		RefreshControlStyles()
    	end))

    	maid:Give(loopBtn.MouseButton1Click:Connect(function()
    		if isLocked then
    			return
    		end
    		if loopMode == "Playlist" then
    			loopMode = "Track"
    		elseif loopMode == "Track" then
    			loopMode = "Off"
    		else
    			loopMode = "Playlist"
    		end
    		RefreshControlStyles()
    	end))

    	maid:Give(queueBtn.MouseButton1Click:Connect(function()
    		if isLocked then
    			return
    		end
    		showPlaylist = not showPlaylist
    		RefreshControlStyles()
    	end))

    	maid:Give(muteBtn.MouseButton1Click:Connect(function()
    		if isLocked then
    			return
    		end
    		muted = not muted
    		ApplyVolumeVisuals()
    	end))

    	-- Live Heartbeat Loop: timeline clock + 7-bar loudness visualizer + instant stop on Unload
    	local vizClock = 0
    	maid:Give(RunService.Heartbeat:Connect(function(dt: number)
    		if destroyed then
    			return
    		end
    		if Core.IsUnloading then
    			if sound.IsPlaying then
    				pcall(sound.Stop, sound)
    			end
    			return
    		end

    		vizClock += dt
    		local playingNow = isPlaying and sound.IsPlaying

    		if playingNow and not scrubbing then
    			local len = sound.TimeLength
    			local pos = sound.TimePosition
    			if len > 0 then
    				local frac = math.clamp(pos / len, 0, 1)
    				scrubFill.Size = UDim2.new(frac, 0, 1, 0)
    				scrubKnob.Position = UDim2.new(frac, 0, 0.5, 0)
    				elapsedLabel.Text = FormatClock(pos)
    				durationLabel.Text = FormatClock(len)
    			end
    		elseif sound.TimeLength > 0 and durationLabel.Text == "00:00" then
    			durationLabel.Text = FormatClock(sound.TimeLength)
    		end

    		-- Only animate bars while row is actually visible on screen
    		if row.Visible and row.AbsoluteSize.Y > 0 then
    			local loudness = if playingNow then math.clamp(sound.PlaybackLoudness / 360, 0.14, 1) else 0
    			local lerpAlpha = math.min(1, dt * 14)
    			for i = 1, EQ_COUNT do
    				local targetH = 4
    				if playingNow then
    					local waveA = 0.5 + 0.5 * math.sin(vizClock * (5.2 + i * 1.15) + i * 0.9)
    					local waveB = 0.5 + 0.5 * math.cos(vizClock * (3.7 + i * 0.7) - i * 1.3)
    					local bell = 1 - math.abs(i - 4) * 0.11
    					targetH = 4 + (22 * loudness * bell * (0.45 + 0.35 * waveA + 0.20 * waveB))
    				end
    				eqHeights[i] += (targetH - eqHeights[i]) * lerpAlpha
    				eqBars[i].Size = UDim2.fromOffset(4, math.max(3, math.round(eqHeights[i])))
    			end
    		end
    	end))

    	local function SetTracksList(list: { any }, autoStart: boolean?)
    		table.clear(tracks)
    		if type(list) == "table" then
    			for i, entry in list do
    				local norm = NormalizeTrackEntry(entry, i, defaultArtist)
    				if norm then
    					table.insert(tracks, norm)
    				end
    			end
    		end
    		RebuildPlaylistUi()
    		if #tracks > 0 then
    			currentIndex = 1
    			statusText = "Ready"
    			UpdateHeaderDisplay()
    			RefreshPlaylistHighlight()
    			if autoStart then
    				SelectTrackInternal(1, true)
    			end
    		else
    			currentIndex = 0
    			statusText = if hasGitHubSource then "No audio in " .. githubPath else "No tracks"
    			UpdateHeaderDisplay()
    		end
    	end

    	local function DiscoverFromGitHub(forceRefresh: boolean?)
    		if destroyed then
    			return
    		end
    		discoverGen += 1
    		local myGen = discoverGen
    		statusText = "Syncing " .. githubPath .. "..."
    		UpdateHeaderDisplay()

    		task.spawn(function()
    			local spec: { [string]: any } = {
    				Path = githubPath,
    				BaseUrl = baseUrlOverride,
    				Artist = defaultArtist,
    				ForceRefresh = forceRefresh == true,
    			}
    			if type(o.GitHub) == "string" then
    				spec.GitHub = o.GitHub
    			elseif type(o.GitHub) == "table" then
    				for k, v in o.GitHub do
    					spec[k] = v
    				end
    			end
    			local discovered = Assets:DiscoverGitHubAudio(spec)
    			if destroyed or myGen ~= discoverGen or Core.IsUnloading then
    				return
    			end
    			if #discovered > 0 then
    				-- Merge any manually supplied tracks first, then append discovered hub tracks without duplicates
    				local merged: { any } = {}
    				local seen: { [string]: boolean } = {}
    				if type(o.Tracks) == "table" then
    					for _, manual in o.Tracks do
    						table.insert(merged, manual)
    						if type(manual) == "table" and manual.Source then
    							seen[tostring(manual.Source)] = true
    						elseif type(manual) == "string" then
    							seen[manual] = true
    						end
    					end
    				end
    				for _, dTrack in discovered do
    					if not seen[tostring(dTrack.Source)] then
    						seen[tostring(dTrack.Source)] = true
    						table.insert(merged, dTrack)
    					end
    				end
    				SetTracksList(merged, autoPlay and not isPlaying)
    			elseif #tracks == 0 then
    				statusText = "No audio in " .. githubPath
    				UpdateHeaderDisplay()
    				RebuildPlaylistUi()
    			else
    				statusText = if isPlaying then "Playing" else "Ready"
    				UpdateHeaderDisplay()
    			end
    		end)
    	end

    	if refreshBtn then
    		maid:Give(refreshBtn.MouseButton1Click:Connect(function()
    			if isLocked then
    				return
    			end
    			DiscoverFromGitHub(true)
    		end))
    	end

    	if o.VolumeFlag then
    		local volFlag = tostring(o.VolumeFlag)
    		Config.Register(volFlag, function()
    			return math.round(volume * 100)
    		end, function(v: any)
    			local num = tonumber(v)
    			if num then
    				SetVolume(if num > 1 then num / 100 else num)
    			end
    		end)
    		maid:Give(function()
    			Config.Unregister(volFlag)
    		end)
    	end

    	ApplyVolumeVisuals()
    	RefreshControlStyles()

    	if type(o.Tracks) == "table" and #o.Tracks > 0 then
    		SetTracksList(o.Tracks, autoPlay)
    	else
    		RebuildPlaylistUi()
    		UpdateHeaderDisplay()
    	end

    	if hasGitHubSource then
    		DiscoverFromGitHub(false)
    	end

    	local api = Base.FinalizeControl(sectionCtx, row, trackTitleLabel, o, maid, {
    		Play = function(_)
    			PlayCurrent()
    		end,
    		Pause = function(_)
    			PauseCurrent()
    		end,
    		Toggle = function(_)
    			if isPlaying then
    				PauseCurrent()
    			else
    				PlayCurrent()
    			end
    		end,
    		Stop = function(_)
    			StopCurrent()
    		end,
    		Next = function(_)
    			if #tracks > 0 then
    				SelectTrackInternal(PickNextIndex(1), true)
    			end
    		end,
    		Prev = function(_)
    			if #tracks > 0 then
    				SelectTrackInternal(PickNextIndex(-1), true)
    			end
    		end,
    		SelectTrack = function(_, index: number, playNow: boolean?)
    			SelectTrackInternal(index, if playNow == nil then true else playNow)
    		end,
    		SetTracks = function(_, list: { any }, playNow: boolean?)
    			SetTracksList(list, playNow == true)
    		end,
    		AddTrack = function(_, track: any)
    			local norm = NormalizeTrackEntry(track, #tracks + 1, defaultArtist)
    			if norm then
    				table.insert(tracks, norm)
    				if currentIndex == 0 then
    					currentIndex = 1
    				end
    				RebuildPlaylistUi()
    				UpdateHeaderDisplay()
    			end
    		end,
    		RefreshGitHub = function(_)
    			DiscoverFromGitHub(true)
    		end,
    		SetVolume = function(_, val: number)
    			SetVolume(val)
    		end,
    		GetVolume = function(_): number
    			return volume
    		end,
    		SetMuted = function(_, state: boolean)
    			muted = state == true
    			ApplyVolumeVisuals()
    		end,
    		SetLoopMode = function(_, mode: string)
    			if mode == "Playlist" or mode == "Track" or mode == "Off" then
    				loopMode = mode
    				RefreshControlStyles()
    			end
    		end,
    		GetLoopMode = function(_): string
    			return loopMode
    		end,
    		SetShuffle = function(_, state: boolean)
    			shuffle = state == true
    			RefreshControlStyles()
    		end,
    		GetCurrentTrack = function(_): { Title: string, Artist: string, Source: any }?
    			local tr = tracks[currentIndex]
    			return if tr then table.clone(tr) else nil
    		end,
    		GetTracks = function(_): { { Title: string, Artist: string, Source: any } }
    			return table.clone(tracks)
    		end,
    		IsPlaying = function(_): boolean
    			return isPlaying
    		end,
    	}, {
    		OnLockChanged = function(locked: boolean)
    			isLocked = locked == true
    		end,
    	})
    	return api
    end

    return Display
  end

  -- ============================================================================
  -- Module: src/Hud
  -- ============================================================================
  __vlth_modules["src/Hud"] = function(...)
    -- Veylith (VLTH) :: Floating Crystal Watermark & Active Keybinds HUD
    -- * Isolated ScreenGui tracked in Core.RootMaid -> guaranteed zero leaks on Unload
    -- * Smooth screen-space dragging (immune to Window UIScale)
    -- * Decoupled outer size + fixed monospace telemetry slots (EMA-smoothed FPS, Ping, Clock)
    -- * Generation-guarded FadeSlideIn / FadeSlideOut + synchronized Unload fade-out

    local Import = ...
    local Core = Import("src/Core")
    local Theme = Core.Theme
    local Animations = Core.Animations
    local New = Core.New
    local UIS = Core.UIS
    local RunService = Core.RunService
    local Players = Core.Players

    local Stats = game:GetService("Stats")

    local Hud: { [string]: any } = {}

    export type KeybindEntry = {
    	Id: string,
    	Name: string,
    	Key: string,
    	Mode: string,
    	Active: boolean,
    	Order: number,
    }

    local hudGui: ScreenGui? = nil
    local hudMaid: Core.MaidObject? = nil
    local rootMaidHooked = false
    local introPending = false

    -- Watermark state
    local wmEnabled = false
    local wmGen = 0
    local wmDefaultTitle = "Veylith"
    local wmCustomText: string? = nil
    local wmShowFPS = true
    local wmShowPing = true
    local wmShowTime = true
    local wmShowUser = false

    local wmFrame: Frame? = nil
    local wmContentRow: Frame? = nil
    local wmContentList: UIListLayout? = nil
    local wmTitleSlot: TextLabel? = nil
    local wmUserSep: Frame? = nil
    local wmUserSlot: TextLabel? = nil
    local wmFpsSep: Frame? = nil
    local wmFpsSlot: TextLabel? = nil
    local wmPingSep: Frame? = nil
    local wmPingSlot: TextLabel? = nil
    local wmTimeSep: Frame? = nil
    local wmTimeSlot: TextLabel? = nil

    local wmPos = UDim2.fromOffset(18, 68)
    local wmLastWidth = 0
    local wmSmoothFps = 60
    local wmCurFPS = 60
    local wmCurPing = 0
    local wmLastMetricAt = 0
    local wmLastClockAt = 0

    -- Keybinds HUD state
    local kbEnabled = false
    local kbGen = 0
    local kbFrame: Frame? = nil
    local kbContent: Frame? = nil
    local kbList: UIListLayout? = nil
    local kbRowsHolder: Frame? = nil
    local kbCountBadge: TextLabel? = nil
    local kbEmptyLabel: TextLabel? = nil
    local kbPos = UDim2.fromOffset(18, 114)
    local kbNextOrder = 0
    local keybindEntries: { [string]: KeybindEntry } = {}
    local keybindRowObjs: { [string]: Frame } = {}

    local stateListeners: { [() -> ()]: boolean } = {}

    local function NotifyListeners()
    	for fn in table.clone(stateListeners) do
    		task.spawn(fn)
    	end
    end

    local function MakeDraggable(handle: GuiObject, target: Frame, getRest: () -> UDim2, setRest: (UDim2) -> (), maid: Core.MaidObject)
    	local dragging = false
    	local startMouse: Vector3? = nil
    	local startPos: UDim2? = nil

    	maid:Give(handle.InputBegan:Connect(function(input)
    		if Core.IsPointer(input) then
    			dragging = true
    			startMouse = input.Position
    			startPos = target.Position
    		end
    	end))
    	maid:Give(UIS.InputChanged:Connect(function(input)
    		if dragging and startMouse and startPos
    			and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
    			local delta = input.Position - startMouse
    			local view = if hudGui then hudGui.AbsoluteSize else Vector2.new(1920, 1080)
    			local sz = target.AbsoluteSize
    			local nx = math.clamp(startPos.X.Offset + delta.X, 8, math.max(8, view.X - sz.X - 8))
    			local ny = math.clamp(startPos.Y.Offset + delta.Y, 44, math.max(44, view.Y - sz.Y - 8))
    			local nextPos = UDim2.fromOffset(math.round(nx), math.round(ny))
    			setRest(nextPos)
    			target.Position = nextPos
    		end
    	end))
    	maid:Give(UIS.InputEnded:Connect(function(input)
    		if dragging and Core.IsPointer(input) then
    			dragging = false
    		end
    	end))
    end

    local function ReadServerPing(): number
    	local okPing, pingVal = pcall(function()
    		local item = Stats.Network.ServerStatsItem["Data Ping"]
    		return item:GetValue()
    	end)
    	if okPing and type(pingVal) == "number" then
    		return math.clamp(math.round(pingVal), 0, 999)
    	end
    	return 0
    end

    local function ReadClockString(): string
    	local okTime, clockStr = pcall(os.date, "%H:%M:%S")
    	if okTime and type(clockStr) == "string" then
    		return clockStr
    	end
    	return "00:00:00"
    end

    local function SyncWatermarkWidth(immediate: boolean?)
    	if not wmFrame or not wmContentList then
    		return
    	end
    	local contentW = wmContentList.AbsoluteContentSize.X
    	if contentW <= 0 then
    		return
    	end
    	-- Left padding (12) + right padding (13) = 25px
    	local targetW = math.max(96, math.ceil(contentW + 25))
    	local instant = immediate == true or wmLastWidth <= 0 or Theme.Motion.Duration <= 0
    	if instant then
    		wmLastWidth = targetW
    		Animations:Cancel(wmFrame)
    		wmFrame.Size = UDim2.fromOffset(targetW, 34)
    	elseif math.abs(targetW - wmLastWidth) > 4 then
    		wmLastWidth = targetW
    		Animations:Tween(wmFrame, { Size = UDim2.fromOffset(targetW, 34) }, 0.18, Enum.EasingStyle.Quint)
    	end
    end

    local function RefreshWatermarkSlots(immediateWidth: boolean?)
    	if not wmTitleSlot or not wmUserSep or not wmUserSlot or not wmFpsSep or not wmFpsSlot
    		or not wmPingSep or not wmPingSlot or not wmTimeSep or not wmTimeSlot then
    		return
    	end

    	local title = if wmCustomText and wmCustomText ~= "" then wmCustomText else wmDefaultTitle
    	wmTitleSlot.Text = title

    	local showUserNow = wmShowUser and Players.LocalPlayer ~= nil
    	wmUserSep.Visible = showUserNow
    	wmUserSlot.Visible = showUserNow
    	if showUserNow and Players.LocalPlayer then
    		wmUserSlot.Text = Players.LocalPlayer.DisplayName
    	end

    	wmFpsSep.Visible = wmShowFPS
    	wmFpsSlot.Visible = wmShowFPS
    	if wmShowFPS then
    		wmFpsSlot.Text = string.format("%d FPS", wmCurFPS)
    	end

    	wmPingSep.Visible = wmShowPing
    	wmPingSlot.Visible = wmShowPing
    	if wmShowPing then
    		wmPingSlot.Text = string.format("%d ms", wmCurPing)
    	end

    	wmTimeSep.Visible = wmShowTime
    	wmTimeSlot.Visible = wmShowTime
    	if wmShowTime then
    		wmTimeSlot.Text = ReadClockString()
    	end

    	SyncWatermarkWidth(immediateWidth)
    	task.defer(SyncWatermarkWidth, immediateWidth)
    end

    local function SyncKeybindsHeight()
    	if not kbFrame or not kbContent or not kbList then
    		return
    	end
    	local contentH = math.max(kbContent.AbsoluteSize.Y, kbList.AbsoluteContentSize.Y + 18)
    	kbFrame.Size = UDim2.fromOffset(232, math.max(66, math.ceil(contentH)))
    end

    local function RebuildKeybindsList()
    	if not kbRowsHolder or not kbCountBadge or not kbEmptyLabel then
    		return
    	end
    	for _, row in keybindRowObjs do
    		row:Destroy()
    	end
    	table.clear(keybindRowObjs)

    	local activeList: { KeybindEntry } = {}
    	for _, entry in keybindEntries do
    		if entry.Active and entry.Key ~= "" and entry.Key ~= "None" then
    			table.insert(activeList, entry)
    		end
    	end
    	table.sort(activeList, function(a, b)
    		return a.Order < b.Order
    	end)

    	kbCountBadge.Text = tostring(#activeList)
    	kbEmptyLabel.Visible = #activeList == 0

    	for idx, entry in activeList do
    		local row = New("Frame", {
    			Size = UDim2.new(1, 0, 0, 24),
    			LayoutOrder = idx,
    			Theme = { BackgroundColor3 = "Muted" },
    			Parent = kbRowsHolder,
    		})
    		Core.Corner(row, 6)
    		Core.Padding(row, 0, 7, 0, 7)
    		Core.Stroke(row, "Stroke", 1, 0.35)

    		local keyPill = New("Frame", {
    			AnchorPoint = Vector2.new(0, 0.5),
    			Position = UDim2.new(0, 0, 0.5, 0),
    			Size = UDim2.fromOffset(0, 17),
    			AutomaticSize = Enum.AutomaticSize.X,
    			Theme = { BackgroundColor3 = "AccentDark" },
    			Parent = row,
    		})
    		Core.Corner(keyPill, 4)
    		Core.Padding(keyPill, 0, 5, 0, 5)
    		Core.Stroke(keyPill, "AccentBright", 1, 0.3)
    		New("UISizeConstraint", {
    			MinSize = Vector2.new(20, 17),
    			MaxSize = Vector2.new(64, 17),
    			Parent = keyPill,
    		})

    		Core.Text({
    			Text = entry.Key,
    			Font = Enum.Font.GothamBold,
    			TextSize = 10,
    			TextTruncate = Enum.TextTruncate.AtEnd,
    			AutomaticSize = Enum.AutomaticSize.X,
    			Size = UDim2.fromOffset(0, 17),
    			Theme = { TextColor3 = "AccentGlow" },
    			Parent = keyPill,
    		})

    		local modeText = if entry.Mode ~= "" then entry.Mode else "Toggle"
    		Core.Text({
    			Text = modeText,
    			Font = Enum.Font.GothamMedium,
    			TextSize = 10,
    			TextXAlignment = Enum.TextXAlignment.Right,
    			AnchorPoint = Vector2.new(1, 0.5),
    			Position = UDim2.new(1, 0, 0.5, 0),
    			Size = UDim2.fromOffset(42, 24),
    			Theme = { TextColor3 = "SubText" },
    			Parent = row,
    		})

    		local nameLbl = Core.Text({
    			Text = entry.Name,
    			Font = Enum.Font.GothamMedium,
    			TextSize = 12,
    			TextTruncate = Enum.TextTruncate.AtEnd,
    			Position = UDim2.fromOffset(32, 0),
    			Size = UDim2.new(1, -78, 1, 0),
    			Theme = { TextColor3 = "Text" },
    			Parent = row,
    		})
    		task.defer(function()
    			if keyPill.Parent and nameLbl.Parent then
    				local kw = math.clamp(math.ceil(keyPill.AbsoluteSize.X), 20, 64)
    				nameLbl.Position = UDim2.fromOffset(kw + 7, 0)
    				nameLbl.Size = UDim2.new(1, -(kw + 52), 1, 0)
    			end
    		end)

    		keybindRowObjs[entry.Id] = row
    	end

    	task.defer(SyncKeybindsHeight)
    end

    local function MakeVerticalDivider(parent: Instance, order: number): Frame
    	return New("Frame", {
    		Name = "Divider",
    		Size = UDim2.fromOffset(1, 12),
    		BackgroundTransparency = 0.25,
    		LayoutOrder = order,
    		ZIndex = 4,
    		Theme = { BackgroundColor3 = "Stroke" },
    		Parent = parent,
    	})
    end

    local function EnsureHudGui()
    	if hudGui and hudGui.Parent then
    		return
    	end
    	local maid = Core.Maid.new()
    	local gui = maid:Give(Core.CreateScreenGui(190))
    	hudGui = gui
    	hudMaid = maid

    	if not rootMaidHooked then
    		rootMaidHooked = true
    		Core.RootMaid:Give(function()
    			Hud.Destroy()
    		end)
    	end

    	------------------------------------------------------------------------------------------------
    	-- 1) Floating Crystal Watermark Pill (Decoupled Outer Size + Fixed Monospace Slots)
    	-- Outer WatermarkFrame has AutomaticSize = None so DecorLayer / RimLight / DragHandle with
    	-- Scale.X = 1 can NEVER expand it to 100% screen width!
    	------------------------------------------------------------------------------------------------
    	wmLastWidth = 0

    	local wm = New("Frame", {
    		Name = "Watermark",
    		Visible = false,
    		Position = wmPos,
    		Size = UDim2.fromOffset(296, 34),
    		AutomaticSize = Enum.AutomaticSize.None,
    		BackgroundTransparency = 0.04,
    		ClipsDescendants = false,
    		ZIndex = 10,
    		Theme = { BackgroundColor3 = "Background" },
    		Parent = gui,
    	})
    	Core.Corner(wm, 9)
    	Core.CrystalStroke(wm, 1, 135, 0.10, 18)
    	Core.AddGlassRimLight(wm, 4)

    	local wmDecor = New("Frame", {
    		Name = "DecorLayer",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ClipsDescendants = true,
    		ZIndex = 1,
    		Parent = wm,
    	})
    	Core.Corner(wmDecor, 9)
    	Core.AddCrystalFacets(wmDecor, 9, true)

    	-- ContentRow uses AutomaticSize.X and contains ZERO Scale.X descendants
    	local contentRow = New("Frame", {
    		Name = "ContentRow",
    		Position = UDim2.fromOffset(0, 0),
    		Size = UDim2.new(0, 0, 1, 0),
    		AutomaticSize = Enum.AutomaticSize.X,
    		BackgroundTransparency = 1,
    		ZIndex = 3,
    		Parent = wm,
    	})
    	Core.Padding(contentRow, 0, 13, 0, 12)
    	local contentList = Core.List(
    		contentRow,
    		8,
    		Enum.FillDirection.Horizontal,
    		Enum.HorizontalAlignment.Left,
    		Enum.VerticalAlignment.Center
    	)

    	local gem = New("Frame", {
    		Size = UDim2.fromOffset(10, 10),
    		Rotation = 45,
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		LayoutOrder = 1,
    		ZIndex = 4,
    		Parent = contentRow,
    	})
    	Core.Corner(gem, 2)
    	local gemGrad = New("UIGradient", {
    		Rotation = 45,
    		Parent = gem,
    	})
    	Theme:BindGradient(gemGrad, function(p)
    		return Theme:AccentSequence(p)
    	end)
    	Core.AddLivingRotation(gem, 18, 45)
    	Core.AddOrganicShimmer(gemGrad, 45)

    	local titleSlot = Core.Text({
    		Name = "TitleSlot",
    		Text = wmDefaultTitle,
    		Font = Enum.Font.GothamBold,
    		TextSize = 12,
    		AutomaticSize = Enum.AutomaticSize.X,
    		Size = UDim2.fromOffset(0, 34),
    		LayoutOrder = 2,
    		ZIndex = 4,
    		Theme = { TextColor3 = "Text" },
    		Parent = contentRow,
    	})
    	New("UISizeConstraint", {
    		MinSize = Vector2.new(36, 34),
    		Parent = titleSlot,
    	})

    	local userSep = MakeVerticalDivider(contentRow, 3)
    	local userSlot = Core.Text({
    		Name = "UserSlot",
    		Text = "",
    		Font = Enum.Font.GothamMedium,
    		TextSize = 12,
    		AutomaticSize = Enum.AutomaticSize.X,
    		Size = UDim2.fromOffset(0, 34),
    		LayoutOrder = 4,
    		ZIndex = 4,
    		Theme = { TextColor3 = "SubText" },
    		Parent = contentRow,
    	})

    	-- Fixed-width monospace slots prevent any horizontal jitter when digits change!
    	local fpsSep = MakeVerticalDivider(contentRow, 5)
    	local fpsSlot = Core.Text({
    		Name = "FpsSlot",
    		Text = "60 FPS",
    		Font = Enum.Font.Code,
    		TextSize = 12,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		Size = UDim2.fromOffset(66, 34),
    		LayoutOrder = 6,
    		ZIndex = 4,
    		Theme = { TextColor3 = "Text" },
    		Parent = contentRow,
    	})

    	local pingSep = MakeVerticalDivider(contentRow, 7)
    	local pingSlot = Core.Text({
    		Name = "PingSlot",
    		Text = "0 ms",
    		Font = Enum.Font.Code,
    		TextSize = 12,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		Size = UDim2.fromOffset(58, 34),
    		LayoutOrder = 8,
    		ZIndex = 4,
    		Theme = { TextColor3 = "Text" },
    		Parent = contentRow,
    	})

    	local timeSep = MakeVerticalDivider(contentRow, 9)
    	local timeSlot = Core.Text({
    		Name = "TimeSlot",
    		Text = "00:00:00",
    		Font = Enum.Font.Code,
    		TextSize = 12,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		Size = UDim2.fromOffset(70, 34),
    		LayoutOrder = 10,
    		ZIndex = 4,
    		Theme = { TextColor3 = "SubText" },
    		Parent = contentRow,
    	})

    	local wmDrag = New("TextButton", {
    		Name = "DragHandle",
    		Text = "",
    		AutoButtonColor = false,
    		BackgroundTransparency = 1,
    		Size = UDim2.fromScale(1, 1),
    		ZIndex = 5,
    		Parent = wm,
    	})
    	MakeDraggable(wmDrag, wm, function()
    		return wmPos
    	end, function(p)
    		wmPos = p
    	end, maid)

    	maid:Give(contentList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    		SyncWatermarkWidth(false)
    	end))
    	maid:Give(contentRow:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    		SyncWatermarkWidth(false)
    	end))

    	wmFrame = wm
    	wmContentRow = contentRow
    	wmContentList = contentList
    	wmTitleSlot = titleSlot
    	wmUserSep = userSep
    	wmUserSlot = userSlot
    	wmFpsSep = fpsSep
    	wmFpsSlot = fpsSlot
    	wmPingSep = pingSep
    	wmPingSlot = pingSlot
    	wmTimeSep = timeSep
    	wmTimeSlot = timeSlot

    	------------------------------------------------------------------------------------------------
    	-- 2) Floating Active Keybinds HUD (Decoupled DecorLayer + ContentFrame)
    	------------------------------------------------------------------------------------------------
    	local kb = New("Frame", {
    		Name = "KeybindsHUD",
    		Visible = false,
    		Position = kbPos,
    		Size = UDim2.fromOffset(232, 72),
    		AutomaticSize = Enum.AutomaticSize.None,
    		BackgroundTransparency = 0.04,
    		ClipsDescendants = false,
    		ZIndex = 10,
    		Theme = { BackgroundColor3 = "Background" },
    		Parent = gui,
    	})
    	Core.Corner(kb, 10)
    	Core.CrystalStroke(kb, 1, 135, 0.12, 16)
    	Core.AddGlassRimLight(kb, 4)

    	local kbDecor = New("Frame", {
    		Name = "DecorLayer",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ClipsDescendants = true,
    		ZIndex = 1,
    		Parent = kb,
    	})
    	Core.Corner(kbDecor, 10)
    	Core.AddCrystalFacets(kbDecor, 10, true)

    	local content = New("Frame", {
    		Name = "ContentFrame",
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		ZIndex = 3,
    		Parent = kb,
    	})
    	Core.Padding(content, 9, 10, 10, 10)
    	local kbContentList = Core.List(content, 7)

    	local kbHeader = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		Size = UDim2.new(1, 0, 0, 20),
    		BackgroundTransparency = 1,
    		LayoutOrder = 1,
    		ZIndex = 4,
    		Parent = content,
    	})
    	MakeDraggable(kbHeader, kb, function()
    		return kbPos
    	end, function(p)
    		kbPos = p
    	end, maid)

    	local bar = New("Frame", {
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.new(0, 0, 0.5, 0),
    		Size = UDim2.fromOffset(3, 13),
    		Theme = { BackgroundColor3 = "AccentBright" },
    		Parent = kbHeader,
    	})
    	Core.Corner(bar, 2)

    	Core.Text({
    		Text = "Keybinds",
    		Font = Enum.Font.GothamBold,
    		TextSize = 13,
    		Position = UDim2.fromOffset(10, 0),
    		Size = UDim2.new(1, -38, 1, 0),
    		Theme = { TextColor3 = "Text" },
    		Parent = kbHeader,
    	})

    	local countPill = New("Frame", {
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, 0, 0.5, 0),
    		Size = UDim2.fromOffset(24, 18),
    		Theme = { BackgroundColor3 = "Elevated" },
    		Parent = kbHeader,
    	})
    	Core.Corner(countPill, 6)
    	Core.Stroke(countPill, "Stroke", 1, 0.3)

    	local countLbl = Core.Text({
    		Text = "0",
    		Font = Enum.Font.GothamBold,
    		TextSize = 11,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		Size = UDim2.fromScale(1, 1),
    		Theme = { TextColor3 = "AccentGlow" },
    		Parent = countPill,
    	})

    	local kbDiv = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 1),
    		LayoutOrder = 2,
    		Theme = { BackgroundColor3 = "Stroke" },
    		Parent = content,
    	})
    	New("UIGradient", {
    		Transparency = NumberSequence.new({
    			NumberSequenceKeypoint.new(0, 0.1),
    			NumberSequenceKeypoint.new(0.6, 0.35),
    			NumberSequenceKeypoint.new(1, 0.9),
    		}),
    		Parent = kbDiv,
    	})

    	local emptyLbl = Core.Text({
    		Text = "No active keybinds",
    		Font = Enum.Font.Gotham,
    		TextSize = 11,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		Size = UDim2.new(1, 0, 0, 18),
    		LayoutOrder = 3,
    		Theme = { TextColor3 = "SubText" },
    		Parent = content,
    	})

    	local rowsHolder = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		LayoutOrder = 4,
    		Parent = content,
    	})
    	Core.List(rowsHolder, 5)

    	maid:Give(content:GetPropertyChangedSignal("AbsoluteSize"):Connect(SyncKeybindsHeight))
    	maid:Give(kbContentList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(SyncKeybindsHeight))

    	-- Live telemetry sampler for Watermark: EMA FPS + calm 0.45s FPS/Ping + 1.0s Clock cadence
    	wmCurPing = ReadServerPing()
    	wmLastMetricAt = os.clock()
    	wmLastClockAt = os.clock()

    	maid:Give(RunService.RenderStepped:Connect(function(dt: number)
    		if not wmEnabled or not wmFrame then
    			return
    		end
    		local instFps = 1 / math.clamp(dt, 0.001, 0.25)
    		wmSmoothFps = wmSmoothFps * 0.85 + instFps * 0.15

    		local now = os.clock()
    		if now - wmLastMetricAt >= 0.45 then
    			wmLastMetricAt = now
    			wmCurFPS = math.clamp(math.round(wmSmoothFps), 0, 999)
    			wmCurPing = ReadServerPing()
    			if wmShowFPS and wmFpsSlot then
    				wmFpsSlot.Text = string.format("%d FPS", wmCurFPS)
    			end
    			if wmShowPing and wmPingSlot then
    				wmPingSlot.Text = string.format("%d ms", wmCurPing)
    			end
    		end

    		if now - wmLastClockAt >= 1.0 then
    			wmLastClockAt = now
    			if wmShowTime and wmTimeSlot then
    				wmTimeSlot.Text = ReadClockString()
    			end
    		end
    	end))

    	kbFrame = kb
    	kbContent = content
    	kbList = kbContentList
    	kbRowsHolder = rowsHolder
    	kbCountBadge = countLbl
    	kbEmptyLabel = emptyLbl

    	RefreshWatermarkSlots(true)
    	RebuildKeybindsList()
    end

    ----------------------------------------------------------------------------------------------------
    -- Public API
    ----------------------------------------------------------------------------------------------------

    function Hud.SetDefaultTitle(title: string)
    	if type(title) == "string" and title ~= "" then
    		wmDefaultTitle = title
    		if wmFrame then
    			RefreshWatermarkSlots(false)
    		end
    	end
    end

    function Hud.SetIntroPending(pending: boolean)
    	local nextPending = pending == true
    	if introPending == nextPending then
    		return
    	end
    	introPending = nextPending
    	if introPending or Core.IsUnloading then
    		return
    	end

    	-- Staggered smooth entrance of Watermark & Keybinds HUD synchronized with Window reveal!
    	if wmEnabled and wmFrame and not wmFrame.Visible then
    		wmGen += 1
    		local myGen = wmGen
    		local target = wmFrame
    		task.delay(0.05, function()
    			if wmGen ~= myGen or not wmEnabled or Core.IsUnloading or not target.Parent then
    				return
    			end
    			SyncWatermarkWidth(true)
    			local dur = if Theme.Motion.Duration <= 0 then 0 else 0.28
    			Animations:FadeSlideIn(target, wmPos, -14, dur, Enum.EasingStyle.Quint)
    		end)
    	end

    	if kbEnabled and kbFrame and not kbFrame.Visible then
    		kbGen += 1
    		local myGen = kbGen
    		local target = kbFrame
    		task.delay(0.12, function()
    			if kbGen ~= myGen or not kbEnabled or Core.IsUnloading or not target.Parent then
    				return
    			end
    			RebuildKeybindsList()
    			SyncKeybindsHeight()
    			local dur = if Theme.Motion.Duration <= 0 then 0 else 0.28
    			Animations:FadeSlideIn(target, kbPos, -14, dur, Enum.EasingStyle.Quint)
    		end)
    	end
    end

    function Hud.SetWatermark(config: any)
    	if Core.IsUnloading then
    		return
    	end
    	local wasEnabled = wmEnabled
    	local hadGui = wmFrame ~= nil
    	if type(config) == "boolean" then
    		wmEnabled = config
    	elseif type(config) == "table" then
    		if config.Enabled ~= nil then
    			wmEnabled = config.Enabled == true
    		else
    			wmEnabled = true
    		end
    		if config.Text ~= nil then
    			wmCustomText = tostring(config.Text)
    		end
    		if config.ShowFPS ~= nil then
    			wmShowFPS = config.ShowFPS == true
    		end
    		if config.ShowPing ~= nil then
    			wmShowPing = config.ShowPing == true
    		end
    		if config.ShowTime ~= nil then
    			wmShowTime = config.ShowTime == true
    		end
    		if config.ShowUser ~= nil then
    			wmShowUser = config.ShowUser == true
    		end
    	end

    	if wmEnabled then
    		EnsureHudGui()
    		wmCurPing = ReadServerPing()
    		wmLastMetricAt = os.clock()
    		wmLastClockAt = os.clock()
    		RefreshWatermarkSlots(not wasEnabled)
    	end

    	if wmFrame then
    		wmGen += 1
    		local myGen = wmGen
    		local targetFrame = wmFrame

    		if wmEnabled then
    			-- If Window Intro is currently playing, defer entrance until Intro morphs into Window
    			if not introPending and (not wasEnabled or not targetFrame.Visible) then
    				local function AnimateIn()
    					if wmGen ~= myGen or not wmEnabled or Core.IsUnloading or not targetFrame.Parent then
    						return
    					end
    					SyncWatermarkWidth(true)
    					local dur = if Theme.Motion.Duration <= 0 then 0 else 0.26
    					Animations:FadeSlideIn(targetFrame, wmPos, -14, dur, Enum.EasingStyle.Quint)
    				end
    				if not hadGui then
    					task.defer(AnimateIn)
    				else
    					AnimateIn()
    				end
    			end
    		else
    			Animations:Cancel(targetFrame)
    			if not targetFrame.Visible or Theme.Motion.Duration <= 0 then
    				Animations:HideImmediate(targetFrame, wmPos)
    			else
    				Animations:FadeSlideOut(targetFrame, wmPos, -10, function()
    					if wmGen == myGen and not wmEnabled and targetFrame.Parent then
    						targetFrame.Visible = false
    					end
    				end, 0.16)
    			end
    		end
    	end
    	NotifyListeners()
    end

    function Hud.GetWatermarkEnabled(): boolean
    	return wmEnabled
    end

    function Hud.SetKeybindsVisible(enabled: boolean)
    	if Core.IsUnloading then
    		return
    	end
    	local wasEnabled = kbEnabled
    	local hadGui = kbFrame ~= nil
    	kbEnabled = enabled == true
    	if kbEnabled then
    		EnsureHudGui()
    		RebuildKeybindsList()
    	end
    	if kbFrame then
    		kbGen += 1
    		local myGen = kbGen
    		local targetFrame = kbFrame

    		if kbEnabled then
    			SyncKeybindsHeight()
    			if not introPending and (not wasEnabled or not targetFrame.Visible) then
    				local function AnimateIn()
    					if kbGen ~= myGen or not kbEnabled or Core.IsUnloading or not targetFrame.Parent then
    						return
    					end
    					SyncKeybindsHeight()
    					local dur = if Theme.Motion.Duration <= 0 then 0 else 0.26
    					Animations:FadeSlideIn(targetFrame, kbPos, -14, dur, Enum.EasingStyle.Quint)
    				end
    				if not hadGui then
    					task.defer(AnimateIn)
    				else
    					AnimateIn()
    				end
    			end
    		else
    			Animations:Cancel(targetFrame)
    			if not targetFrame.Visible or Theme.Motion.Duration <= 0 then
    				Animations:HideImmediate(targetFrame, kbPos)
    			else
    				Animations:FadeSlideOut(targetFrame, kbPos, -10, function()
    					if kbGen == myGen and not kbEnabled and targetFrame.Parent then
    						targetFrame.Visible = false
    					end
    				end, 0.16)
    			end
    		end
    	end
    	NotifyListeners()
    end

    function Hud.GetKeybindsVisible(): boolean
    	return kbEnabled
    end

    function Hud.FadeOutAll(dur: number?)
    	introPending = false
    	wmEnabled = false
    	kbEnabled = false
    	wmGen += 1
    	kbGen += 1
    	local myWmGen = wmGen
    	local myKbGen = kbGen
    	local fadeDur = if dur ~= nil then dur else (if Theme.Motion.Duration <= 0 then 0 else 0.16)

    	if wmFrame then
    		local target = wmFrame
    		Animations:Cancel(target)
    		if fadeDur <= 0 or not target.Visible then
    			Animations:HideImmediate(target, wmPos)
    		else
    			Animations:FadeSlideOut(target, wmPos, -6, function()
    				if wmGen == myWmGen and target.Parent then
    					target.Visible = false
    				end
    			end, fadeDur)
    		end
    	end

    	if kbFrame then
    		local target = kbFrame
    		Animations:Cancel(target)
    		if fadeDur <= 0 or not target.Visible then
    			Animations:HideImmediate(target, kbPos)
    		else
    			Animations:FadeSlideOut(target, kbPos, -6, function()
    				if kbGen == myKbGen and target.Parent then
    					target.Visible = false
    				end
    			end, fadeDur)
    		end
    	end
    end

    function Hud.RegisterKeybind(id: string, info: { Name: string, Key: string, Mode: string, Active: boolean })
    	kbNextOrder += 1
    	keybindEntries[id] = {
    		Id = id,
    		Name = tostring(info.Name or "Keybind"),
    		Key = tostring(info.Key or "None"),
    		Mode = tostring(info.Mode or "Toggle"),
    		Active = info.Active == true,
    		Order = kbNextOrder,
    	}
    	if kbEnabled then
    		RebuildKeybindsList()
    	end
    end

    function Hud.UpdateKeybind(id: string, patch: { Name: string?, Key: string?, Mode: string?, Active: boolean? })
    	local entry = keybindEntries[id]
    	if not entry then
    		return
    	end
    	if patch.Name ~= nil then
    		entry.Name = tostring(patch.Name)
    	end
    	if patch.Key ~= nil then
    		entry.Key = tostring(patch.Key)
    	end
    	if patch.Mode ~= nil then
    		entry.Mode = tostring(patch.Mode)
    	end
    	if patch.Active ~= nil then
    		entry.Active = patch.Active == true
    	end
    	if kbEnabled then
    		RebuildKeybindsList()
    	end
    end

    function Hud.UnregisterKeybind(id: string)
    	if keybindEntries[id] then
    		keybindEntries[id] = nil
    		if kbEnabled then
    			RebuildKeybindsList()
    		end
    	end
    end

    function Hud.OnStateChanged(fn: () -> ())
    	stateListeners[fn] = true
    	return {
    		Disconnect = function()
    			stateListeners[fn] = nil
    		end,
    	}
    end

    function Hud.Destroy()
    	introPending = false
    	wmEnabled = false
    	kbEnabled = false
    	wmGen += 1
    	kbGen += 1
    	wmLastWidth = 0
    	rootMaidHooked = false
    	table.clear(keybindEntries)
    	table.clear(keybindRowObjs)
    	table.clear(stateListeners)
    	if wmFrame then
    		Animations:HideImmediate(wmFrame, wmPos)
    	end
    	if kbFrame then
    		Animations:HideImmediate(kbFrame, kbPos)
    	end
    	if hudMaid then
    		hudMaid:Clean()
    		hudMaid = nil
    	end
    	hudGui = nil
    	wmFrame = nil
    	wmContentRow = nil
    	wmContentList = nil
    	wmTitleSlot = nil
    	wmUserSep = nil
    	wmUserSlot = nil
    	wmFpsSep = nil
    	wmFpsSlot = nil
    	wmPingSep = nil
    	wmPingSlot = nil
    	wmTimeSep = nil
    	wmTimeSlot = nil
    	kbFrame = nil
    	kbContent = nil
    	kbList = nil
    	kbRowsHolder = nil
    	kbCountBadge = nil
    	kbEmptyLabel = nil
    end

    return Hud
  end

  -- ============================================================================
  -- Module: src/Modals
  -- ============================================================================
  __vlth_modules["src/Modals"] = function(...)
    -- Veylith (VLTH) :: Modals Subsystem
    -- 1) Confirm / Dialog / Warning Guard
    -- 2) View-Only Secure KeySystem (hub owns validation & initialization in private closure)
    -- 3) ColorPicker Modal (2D HSV Square, Hue Slider, R/G/B Inputs, Hex, Rainbow Toggle, Apply)

    local Import = ...
    local Core = Import("src/Core")
    local Theme = Core.Theme
    local Animations = Core.Animations
    local Notifications = Import("src/Notifications")
    local New = Core.New
    local UIS = Core.UIS
    local RunService = Core.RunService

    local Modals: { [string]: any } = {}

    local activeModals: { [any]: boolean } = {}
    local rememberedWarnings: { [string]: boolean } = {}
    local seenWarnings: { [string]: boolean } = {}

    ----------------------------------------------------------------------------------------------------
    -- Base Crystal Modal Shell (CanvasGroup + UIScale -> zero corner artifacts)
    ----------------------------------------------------------------------------------------------------

    type ModalShell = {
    	Gui: ScreenGui,
    	Backdrop: TextButton,
    	Container: Frame,
    	Card: Frame,
    	Body: Frame,
    	Maid: Core.MaidObject,
    	Closed: boolean,
    	Close: (self: ModalShell) -> (),
    	DestroyImmediate: (self: ModalShell) -> (),
    	Shake: (self: ModalShell) -> (),
    }

    local function CreateModalShell(opts: {
    	Title: string?,
    	Subtitle: string?,
    	Width: number?,
    	Closable: boolean?,
    	Level: string?,
    	Icon: string?,
    	OnClose: (() -> ())?,
    	DisplayOrder: number?,
    }): ModalShell
    	local maid = Core.Maid.new()
    	local gui = maid:Give(Core.CreateScreenGui(opts.DisplayOrder or 260))
    	local closable = opts.Closable ~= false
    	local restPos = UDim2.fromScale(0.5, 0.5)

    	local backdrop = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		Modal = true,
    		Size = UDim2.fromScale(1, 1),
    		BackgroundColor3 = Color3.fromRGB(4, 2, 4),
    		BackgroundTransparency = 1,
    		ZIndex = 1,
    		Parent = gui,
    	})

    	local modalWidth = opts.Width or 370
    	local container = New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = restPos,
    		Size = UDim2.fromOffset(modalWidth, 120),
    		AutomaticSize = Enum.AutomaticSize.None,
    		BackgroundTransparency = 1,
    		ClipsDescendants = false,
    		ZIndex = 2,
    		Parent = gui,
    	})

    	local card = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		AutomaticSize = Enum.AutomaticSize.None,
    		BackgroundTransparency = 0.02,
    		ClipsDescendants = false,
    		ZIndex = 1,
    		Theme = { BackgroundColor3 = "Elevated" },
    		Parent = container,
    	})
    	Core.Corner(card, 13)
    	Core.CrystalStroke(card, 1, 135, 0.08)

    	-- Dedicated clipped DecorLayer strictly behind ContentFrame (never affects container height!)
    	local decorLayer = New("Frame", {
    		Name = "DecorLayer",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ClipsDescendants = true,
    		ZIndex = 1,
    		Parent = card,
    	})
    	Core.Corner(decorLayer, 13)
    	Core.AddCrystalFacets(decorLayer, 13, true)
    	Core.AddGlassRimLight(card, 4)

    	local contentWrap = New("Frame", {
    		Name = "ContentFrame",
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		ZIndex = 3,
    		Parent = card,
    	})
    	Core.Padding(contentWrap, 16, 18, 18, 18)
    	local contentList = Core.List(contentWrap, 12)

    	-- Header
    	local header = New("Frame", {
    		Size = UDim2.new(1, 0, 0, if opts.Subtitle and opts.Subtitle ~= "" then 36 else 22),
    		BackgroundTransparency = 1,
    		LayoutOrder = 1,
    		Parent = contentWrap,
    	})

    	local levelSpec = if opts.Level then Core.Levels[opts.Level] else nil
    	local iconName = opts.Icon or (if levelSpec then levelSpec.icon else nil)
    	local iconColor = if levelSpec then levelSpec.color else "AccentBright"
    	local titleOffset = 0
    	if iconName then
    		titleOffset = 32
    		local iconBadge = New("Frame", {
    			AnchorPoint = Vector2.new(0, 0.5),
    			Position = UDim2.new(0, 0, 0.5, 0),
    			Size = UDim2.fromOffset(24, 24),
    			BackgroundTransparency = 0.82,
    			Theme = { BackgroundColor3 = iconColor },
    			Parent = header,
    		})
    		Core.Corner(iconBadge, 12)
    		Core.Stroke(iconBadge, iconColor, 1, 0.4)
    		Core.Icon(iconBadge, iconName, 14, iconColor)
    	end

    	Core.Text({
    		Text = tostring(opts.Title or "Veylith"),
    		Font = Enum.Font.GothamBold,
    		TextSize = 15,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Position = UDim2.fromOffset(titleOffset, 0),
    		Size = UDim2.new(1, -titleOffset - (if closable then 28 else 0), 0, 20),
    		Parent = header,
    	})

    	if opts.Subtitle and opts.Subtitle ~= "" then
    		Core.Text({
    			Text = tostring(opts.Subtitle),
    			Font = Enum.Font.Gotham,
    			TextSize = 12,
    			TextTruncate = Enum.TextTruncate.AtEnd,
    			Position = UDim2.fromOffset(titleOffset, 20),
    			Size = UDim2.new(1, -titleOffset - (if closable then 28 else 0), 0, 16),
    			Theme = { TextColor3 = "SubText" },
    			Parent = header,
    		})
    	end

    	-- Crystal header divider
    	local divider = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 1),
    		LayoutOrder = 2,
    		Theme = { BackgroundColor3 = "Stroke" },
    		Parent = contentWrap,
    	})
    	New("UIGradient", {
    		Transparency = NumberSequence.new({
    			NumberSequenceKeypoint.new(0, 0.15),
    			NumberSequenceKeypoint.new(0.5, 0),
    			NumberSequenceKeypoint.new(1, 0.85),
    		}),
    		Parent = divider,
    	})

    	local body = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		LayoutOrder = 3,
    		ZIndex = 3,
    		Parent = contentWrap,
    	})
    	Core.List(body, 10)

    	local shell: ModalShell
    	local cleaned = false

    	local function SyncModalHeight()
    		if cleaned or not container.Parent then
    			return
    		end
    		local contentH = math.max(contentWrap.AbsoluteSize.Y, contentList.AbsoluteContentSize.Y + 34)
    		container.Size = UDim2.fromOffset(modalWidth, math.max(96, math.ceil(contentH)))
    	end
    	maid:Give(contentWrap:GetPropertyChangedSignal("AbsoluteSize"):Connect(SyncModalHeight))
    	maid:Give(contentList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(SyncModalHeight))

    	local function CleanupNow()
    		if cleaned then
    			return
    		end
    		cleaned = true
    		activeModals[shell] = nil
    		Animations:HideImmediate(container, restPos)
    		maid:Clean()
    	end

    	shell = {
    		Gui = gui,
    		Backdrop = backdrop,
    		Container = container,
    		Card = card,
    		Body = body,
    		Maid = maid,
    		Closed = false,
    		DestroyImmediate = function(self)
    			self.Closed = true
    			CleanupNow()
    		end,
    		Close = function(self)
    			if self.Closed then
    				return
    			end
    			self.Closed = true
    			-- Keep in activeModals until CleanupNow runs so UnloadAll() destroys it immediately even mid-fade!
    			Animations:Tween(backdrop, { BackgroundTransparency = 1 }, "Close", Enum.EasingStyle.Quad)
    			Animations:FadeSlideOut(container, restPos, Theme.Motion.SlideOffset, CleanupNow)
    			if opts.OnClose then
    				Core.Fire(opts.OnClose)
    			end
    		end,
    		Shake = function()
    			Animations:Shake(container)
    		end,
    	}

    	if closable then
    		local closeHovered = false
    		local closeBtn = New("TextButton", {
    			Text = "",
    			AutoButtonColor = false,
    			AnchorPoint = Vector2.new(1, 0),
    			Position = UDim2.new(1, 0, 0, -1),
    			Size = UDim2.fromOffset(24, 24),
    			BackgroundTransparency = 1,
    			Theme = { BackgroundColor3 = "SurfaceHover" },
    			Parent = header,
    		})
    		Core.Corner(closeBtn, 7)
    		local closeIc = Core.Icon(closeBtn, "cross", 12, function(p)
    			return if closeHovered then p.Text else p.SubText
    		end)
    		maid:Give(closeBtn.MouseEnter:Connect(function()
    			closeHovered = true
    			Animations:Tween(closeBtn, { BackgroundTransparency = 0 }, "Fast", Theme.Motion.ColorStyle)
    			Theme:Refresh(closeIc, true)
    		end))
    		maid:Give(closeBtn.MouseLeave:Connect(function()
    			closeHovered = false
    			Animations:Tween(closeBtn, { BackgroundTransparency = 1 }, "Fast", Theme.Motion.ColorStyle)
    			Theme:Refresh(closeIc, true)
    		end))
    		maid:Give(closeBtn.MouseButton1Click:Connect(function()
    			shell:Close()
    		end))
    		maid:Give(backdrop.MouseButton1Click:Connect(function()
    			shell:Close()
    		end))
    	end

    	activeModals[shell] = true
    	Animations:Tween(backdrop, { BackgroundTransparency = 0.44 }, "Open", Enum.EasingStyle.Quad)
    	container.Visible = false
    	task.defer(function()
    		if not shell.Closed then
    			SyncModalHeight()
    			Animations:FadeSlideIn(container, restPos, Theme.Motion.SlideOffset)
    		end
    	end)

    	return shell
    end

    type StyledBtn = {
    	Root: Frame,
    	Hit: TextButton,
    	Label: TextLabel,
    	SetText: (text: string) -> (),
    	SetDimmed: (dimmed: boolean) -> (),
    }

    -- Uses Frame + separate TextLabel (ZIndex 4) so UIGradient on Primary NEVER tints/hides button text!
    local function StyledButton(
    	parent: Instance,
    	text: string,
    	style: string?,
    	layoutOrder: number?,
    	widthScale: number?,
    	maid: Core.MaidObject?
    ): StyledBtn
    	local hovered, pressed = false, false
    	local kind = style or "Default"
    	local rootProps: { [string]: any } = {
    		Size = if widthScale then UDim2.new(widthScale, -4, 0, 34) else UDim2.new(1, 0, 0, 34),
    		LayoutOrder = layoutOrder or 1,
    		ClipsDescendants = true,
    		ZIndex = 3,
    		Parent = parent,
    	}
    	if kind == "Primary" then
    		rootProps.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    	else
    		rootProps.Theme = {
    			BackgroundColor3 = function(p)
    				if kind == "Danger" then
    					if pressed then return p.DangerActive end
    					return if hovered then p.DangerHover else p.Error
    				else
    					if pressed then return p.SurfaceActive end
    					return if hovered then p.SurfaceHover else p.Surface
    				end
    			end,
    		}
    	end
    	local root = New("Frame", rootProps)
    	Core.Corner(root, 8)

    	local btnStroke: UIStroke? = nil
    	if kind == "Default" then
    		btnStroke = Core.Stroke(root, function(p)
    			return if hovered then p.StrokeHover else p.Stroke
    		end, 1)
    	elseif kind == "Primary" then
    		btnStroke = Core.Stroke(root, function(p)
    			return if hovered or pressed then p.AccentGlow else p.AccentBright
    		end, 1, 0.25)
    	end

    	local primaryGrad: UIGradient? = nil
    	local hoverFill: Frame? = nil
    	if kind == "Primary" then
    		local grad = New("UIGradient", {
    			Rotation = 16,
    			Parent = root,
    		})
    		Theme:BindGradient(grad, function(p)
    			return ColorSequence.new({
    				ColorSequenceKeypoint.new(0.00, p.AccentDark),
    				ColorSequenceKeypoint.new(0.28, p.Accent),
    				ColorSequenceKeypoint.new(0.52, p.AccentBright),
    				ColorSequenceKeypoint.new(0.76, p.Accent),
    				ColorSequenceKeypoint.new(1.00, p.AccentDark),
    			})
    		end)
    		Core.AddLivingGradient(grad, "wander", 0.75, 16, 0.38)
    		primaryGrad = grad

    		local fill = New("Frame", {
    			Name = "HoverFill",
    			Size = UDim2.fromScale(1, 1),
    			BackgroundTransparency = 1,
    			ZIndex = 4,
    			Theme = {
    				BackgroundColor3 = function(p)
    					return if pressed then p.AccentActive else p.AccentHover
    				end,
    			},
    			Parent = root,
    		})
    		Core.Corner(fill, 8)
    		hoverFill = fill
    	end

    	local label = Core.Text({
    		Text = text,
    		Font = Enum.Font.GothamMedium,
    		TextSize = 13,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ZIndex = 5,
    		Theme = {
    			TextColor3 = if kind == "Primary" or kind == "Danger" then "AccentText" else "Text",
    		},
    		Parent = root,
    	})

    	local hit = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		BackgroundTransparency = 1,
    		Size = UDim2.fromScale(1, 1),
    		ZIndex = 6,
    		Parent = root,
    	})

    	local function RefreshStyle()
    		if kind ~= "Primary" then
    			Theme:Refresh(root, true)
    		end
    		if btnStroke then
    			Theme:Refresh(btnStroke, true)
    		end
    		if primaryGrad and hoverFill then
    			local g = primaryGrad :: UIGradient
    			local f = hoverFill :: Frame
    			if hovered or pressed then
    				Core.SetLivingPaused(g, true)
    				Animations:Tween(g, { Offset = Vector2.new(0, 0), Rotation = 0 }, "Fast", Enum.EasingStyle.Quad)
    				Theme:Refresh(f, true)
    				Animations:Tween(f, { BackgroundTransparency = 0 }, "Fast", Enum.EasingStyle.Quad)
    			else
    				Animations:Tween(f, { BackgroundTransparency = 1 }, "Fast", Enum.EasingStyle.Quad)
    				Core.SetLivingPaused(g, false)
    			end
    		end
    	end

    	local c1 = hit.MouseEnter:Connect(function()
    		hovered = true
    		RefreshStyle()
    	end)
    	local c2 = hit.MouseLeave:Connect(function()
    		hovered, pressed = false, false
    		RefreshStyle()
    	end)
    	local c3 = hit.InputBegan:Connect(function(input)
    		if Core.IsPointer(input) then
    			pressed = true
    			RefreshStyle()
    		end
    	end)
    	local c4 = hit.InputEnded:Connect(function(input)
    		if Core.IsPointer(input) and pressed then
    			pressed = false
    			RefreshStyle()
    		end
    	end)
    	if maid then
    		maid:Give(c1)
    		maid:Give(c2)
    		maid:Give(c3)
    		maid:Give(c4)
    	end

    	return {
    		Root = root,
    		Hit = hit,
    		Label = label,
    		SetText = function(newText: string)
    			label.Text = newText
    		end,
    		SetDimmed = function(dimmed: boolean)
    			root.BackgroundTransparency = if dimmed then 0.42 else 0
    			label.TextTransparency = if dimmed then 0.25 else 0
    		end,
    	}
    end

    ----------------------------------------------------------------------------------------------------
    -- 1) Dialog, Confirm & Warning Guard
    ----------------------------------------------------------------------------------------------------

    function Modals:Dialog(options: { [string]: any })
    	local o = options or {}
    	local checked = false
    	local shell = CreateModalShell({
    		Title = o.Title or "Dialog",
    		Subtitle = o.Subtitle,
    		Width = o.Width or 380,
    		Closable = o.Closable,
    		Level = o.Level,
    		OnClose = o.OnClose,
    	})

    	if o.Content and tostring(o.Content) ~= "" then
    		Core.Text({
    			Text = tostring(o.Content),
    			Font = Enum.Font.Gotham,
    			TextSize = 13,
    			TextWrapped = true,
    			TextYAlignment = Enum.TextYAlignment.Top,
    			Size = UDim2.new(1, 0, 0, 0),
    			AutomaticSize = Enum.AutomaticSize.Y,
    			LayoutOrder = 1,
    			Theme = { TextColor3 = "SubText" },
    			Parent = shell.Body,
    		})
    	end

    	if type(o.Checkbox) == "string" and o.Checkbox ~= "" then
    		local checkRow = New("TextButton", {
    			Text = "",
    			AutoButtonColor = false,
    			Size = UDim2.new(1, 0, 0, 24),
    			BackgroundTransparency = 1,
    			LayoutOrder = 2,
    			Parent = shell.Body,
    		})
    		local box = New("Frame", {
    			AnchorPoint = Vector2.new(0, 0.5),
    			Position = UDim2.new(0, 0, 0.5, 0),
    			Size = UDim2.fromOffset(18, 18),
    			Theme = {
    				BackgroundColor3 = function(p)
    					return if checked then p.Accent else p.Muted
    				end,
    			},
    			Parent = checkRow,
    		})
    		Core.Corner(box, 5)
    		Core.Stroke(box, function(p)
    			return if checked then p.AccentBright else p.Stroke
    		end)
    		local mark = Core.Icon(box, "check", 12, "AccentText")
    		mark.Visible = false

    		Core.Text({
    			Text = o.Checkbox,
    			TextSize = 12,
    			Position = UDim2.fromOffset(26, 0),
    			Size = UDim2.new(1, -26, 1, 0),
    			Theme = { TextColor3 = "SubText" },
    			Parent = checkRow,
    		})
    		shell.Maid:Give(checkRow.MouseButton1Click:Connect(function()
    			checked = not checked
    			mark.Visible = checked
    			Theme:Refresh(box, true)
    		end))
    	end

    	local buttons = o.Buttons or { { Name = "OK", Style = "Primary" } }
    	local btnRow = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 34),
    		BackgroundTransparency = 1,
    		LayoutOrder = 3,
    		Parent = shell.Body,
    	})
    	Core.List(btnRow, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)

    	local count = math.max(1, #buttons)
    	for idx, spec in buttons do
    		local label = tostring(spec.Name or "OK")
    		local btn = StyledButton(btnRow, label, spec.Style, idx, 1 / count, shell.Maid)
    		local locked = false
    		local delaySec = tonumber(spec.Delay)
    		if delaySec and delaySec > 0 then
    			locked = true
    			btn.SetDimmed(true)
    			shell.Maid:Give(task.spawn(function()
    				local remaining = math.ceil(delaySec)
    				while remaining > 0 and not shell.Closed do
    					btn.SetText(string.format("%s (%ds)", label, remaining))
    					task.wait(1)
    					remaining -= 1
    				end
    				if not shell.Closed then
    					locked = false
    					btn.SetText(label)
    					btn.SetDimmed(false)
    				end
    			end))
    		end

    		shell.Maid:Give(btn.Hit.MouseButton1Click:Connect(function()
    			if locked then
    				return
    			end
    			if spec.Callback then
    				Core.Fire(spec.Callback, checked)
    			end
    			if not spec.Keep then
    				shell:Close()
    			end
    		end))
    	end

    	return Core.FreezeApi({
    		Close = function()
    			shell:Close()
    		end,
    		IsChecked = function(): boolean
    			return checked
    		end,
    	})
    end

    function Modals:Confirm(options: { [string]: any }): boolean
    	local o = options or {}
    	local level = o.Level or (if o.Danger then "Danger" else "Warning")
    	local accepted = Core.Await(function(resolve)
    		self:Dialog({
    			Title = o.Title or "Confirm Action",
    			Subtitle = o.Subtitle,
    			Content = o.Content or "Are you sure you want to proceed?",
    			Level = level,
    			Checkbox = o.Checkbox,
    			OnClose = function()
    				resolve(false)
    			end,
    			Buttons = {
    				{
    					Name = o.No or "Cancel",
    					Style = "Default",
    					Callback = function()
    						resolve(false)
    					end,
    				},
    				{
    					Name = o.Yes or "Confirm",
    					Style = if level == "Danger" or o.Danger then "Danger" else "Primary",
    					Delay = o.Delay,
    					Callback = function(ticked)
    						resolve(true, ticked)
    					end,
    				},
    			},
    		})
    	end)
    	return accepted == true
    end

    function Modals:Guard(spec: { [string]: any }?, ctx: { [string]: any }, apply: () -> ()): boolean
    	if type(spec) ~= "table" then
    		apply()
    		return true
    	end
    	local mode = string.lower(tostring(spec.Mode or (if spec.Check then "check" else "before")))
    	local id = tostring(spec.Id or ctx.Name or "guard")

    	if spec.When then
    		local ok, shouldRun = pcall(spec.When, ctx)
    		if not ok or not shouldRun then
    			apply()
    			return true
    		end
    	end

    	if mode == "check" and type(spec.Check) == "function" then
    		local ran, ok, msg = pcall(spec.Check, ctx)
    		if ran and ok then
    			apply()
    			return true
    		end
    		Notifications:Notify({
    			Title = spec.Title or "Action Blocked",
    			Content = tostring(msg or spec.Content or "Requirements not met."),
    			Type = spec.Level == "Danger" and "Error" or (spec.Level or "Warning"),
    		})
    		if spec.Block == false then
    			apply()
    			return true
    		end
    		return false
    	elseif mode == "after" then
    		apply()
    		if not (spec.Once and seenWarnings[id]) then
    			seenWarnings[id] = true
    			Notifications:Notify({
    				Title = spec.Title or "Notice",
    				Content = tostring(spec.Content or ""),
    				Type = spec.Level == "Danger" and "Error" or (spec.Level or "Info"),
    			})
    		end
    		return true
    	end

    	-- Default: Before confirmation modal
    	if (spec.Once and seenWarnings[id]) or (spec.Remember and rememberedWarnings[id]) then
    		apply()
    		return true
    	end

    	local accepted, ticked = Core.Await(function(resolve)
    		self:Dialog({
    			Title = spec.Title or "Confirm Action",
    			Content = tostring(spec.Content or "Proceed with this action?"),
    			Level = spec.Level or "Warning",
    			Checkbox = if spec.Remember then (spec.RememberText or "Don't ask again this session") else nil,
    			OnClose = function()
    				resolve(false, false)
    			end,
    			Buttons = {
    				{ Name = spec.No or "Cancel", Style = "Default", Callback = function() resolve(false, false) end },
    				{
    					Name = spec.Yes or "Continue",
    					Style = if spec.Level == "Danger" then "Danger" else "Primary",
    					Delay = spec.Delay,
    					Callback = function(isTicked) resolve(true, isTicked) end,
    				},
    			},
    		})
    	end)

    	if accepted then
    		seenWarnings[id] = true
    		if spec.Remember and ticked then
    			rememberedWarnings[id] = true
    		end
    		apply()
    		return true
    	end
    	return false
    end

    ----------------------------------------------------------------------------------------------------
    -- 2) View-Only Secure KeySystem (UI form only — hub owns verification & initialization!)
    ----------------------------------------------------------------------------------------------------

    function Modals:KeySystem(options: { [string]: any })
    	local o = options or {}
    	assert(type(o.OnSubmit) == "function", "[Veylith] KeySystem requires an OnSubmit(key, view) callback")

    	local busy = false
    	local unlocked = false
    	local shell = CreateModalShell({
    		Title = o.Title or "Veylith Access",
    		Subtitle = o.Subtitle or "Enter your license key to unlock.",
    		Icon = "lock",
    		Width = o.Width or 380,
    		Closable = o.Closable ~= false,
    		OnClose = function()
    			if not unlocked and type(o.OnClose) == "function" then
    				Core.Fire(o.OnClose)
    			end
    		end,
    	})

    	-- Key input box
    	local inputFocused, inputHovered = false, false
    	local inputBox = New("TextBox", {
    		Text = "",
    		PlaceholderText = o.Placeholder or "VLTH-XXXX-XXXX-XXXX",
    		ClearTextOnFocus = false,
    		Font = Enum.Font.GothamMedium,
    		TextSize = 13,
    		TextXAlignment = Enum.TextXAlignment.Left,
    		ClipsDescendants = true,
    		Size = UDim2.new(1, 0, 0, 38),
    		LayoutOrder = 1,
    		Theme = { BackgroundColor3 = "Muted", TextColor3 = "Text", PlaceholderColor3 = "SubText" },
    		Parent = shell.Body,
    	})
    	Core.Corner(inputBox, 8)
    	Core.Padding(inputBox, 0, 12, 0, 12)
    	local inputStroke = Core.Stroke(inputBox, function(p)
    		if inputFocused then return p.AccentBright end
    		return if inputHovered then p.StrokeHover else p.Stroke
    	end, 1)

    	local statusLabel = Core.Text({
    		Text = tostring(o.Note or ""),
    		TextSize = 12,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		TextWrapped = true,
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		LayoutOrder = 2,
    		Theme = { TextColor3 = "SubText" },
    		Parent = shell.Body,
    	})

    	local submitText = tostring(o.SubmitText or "Verify Key")
    	local submitBtn = StyledButton(shell.Body, submitText, "Primary", 3, nil, shell.Maid)

    	-- Frozen view controller handed ONLY to the hub's private OnSubmit callback
    	local viewApi = Core.FreezeApi({
    		SetStatus = function(_, text: string, level: string?)
    			if shell.Closed then return end
    			statusLabel.Text = tostring(text or "")
    			local colorKey = if level and Core.Levels[level] then Core.Levels[level].color else "SubText"
    			Theme:Bind(statusLabel, { TextColor3 = colorKey })
    		end,
    		SetBusy = function(_, isBusy: boolean)
    			busy = isBusy == true
    			if not shell.Closed then
    				submitBtn.SetText(if busy then "Verifying..." else submitText)
    				submitBtn.SetDimmed(busy)
    			end
    		end,
    		Shake = function(_)
    			if not shell.Closed then
    				shell:Shake()
    			end
    		end,
    		Unlock = function(_)
    			unlocked = true
    			shell:Close()
    		end,
    		Close = function(_)
    			shell:Close()
    		end,
    	})

    	local function TriggerSubmit()
    		if busy or shell.Closed then
    			return
    		end
    		local trimmed = (inputBox.Text:gsub("^%s+", ""):gsub("%s+$", ""))
    		if trimmed == "" then
    			viewApi:SetStatus("Please enter a key first.", "Warning")
    			shell:Shake()
    			return
    		end
    		Core.Fire(o.OnSubmit, trimmed, viewApi)
    	end

    	shell.Maid:Give(inputBox.MouseEnter:Connect(function()
    		inputHovered = true
    		Theme:Refresh(inputStroke, true)
    	end))
    	shell.Maid:Give(inputBox.MouseLeave:Connect(function()
    		inputHovered = false
    		Theme:Refresh(inputStroke, true)
    	end))
    	shell.Maid:Give(inputBox.Focused:Connect(function()
    		inputFocused = true
    		Theme:Refresh(inputStroke, true)
    	end))
    	shell.Maid:Give(inputBox.FocusLost:Connect(function(enterPressed)
    		inputFocused = false
    		Theme:Refresh(inputStroke, true)
    		if enterPressed then
    			TriggerSubmit()
    		end
    	end))
    	shell.Maid:Give(submitBtn.Hit.MouseButton1Click:Connect(TriggerSubmit))

    	-- Optional external links (e.g., Get Key / Discord)
    	if type(o.Links) == "table" and #o.Links > 0 then
    		local linkRow = New("Frame", {
    			Size = UDim2.new(1, 0, 0, 32),
    			BackgroundTransparency = 1,
    			LayoutOrder = 4,
    			Parent = shell.Body,
    		})
    		Core.List(linkRow, 8, Enum.FillDirection.Horizontal)
    		local setclipboard = Core.GetEnvFn("setclipboard")
    		for i, link in o.Links do
    			local btn = StyledButton(linkRow, tostring(link.Name or "Get Key"), "Default", i, 1 / #o.Links, shell.Maid)
    			btn.Root.Size = UDim2.new(1 / #o.Links, if #o.Links > 1 then -4 else 0, 0, 30)
    			shell.Maid:Give(btn.Hit.MouseButton1Click:Connect(function()
    				if type(link.Callback) == "function" then
    					Core.Fire(link.Callback)
    				end
    				if type(link.Url) == "string" and link.Url ~= "" then
    					local copied = type(setclipboard) == "function" and pcall(setclipboard, link.Url)
    					viewApi:SetStatus(if copied then "Link copied to clipboard." else link.Url, "Info")
    				end
    			end))
    		end
    	end

    	return viewApi
    end

    ----------------------------------------------------------------------------------------------------
    -- 3) ColorPicker Modal (2D HSV Square + Hue Slider + RGB Inputs + Rainbow Toggle + Apply)
    ----------------------------------------------------------------------------------------------------

    function Modals:OpenColorPicker(options: {
    	Title: string?,
    	Color: Color3,
    	Rainbow: boolean?,
    	OnChange: (Color3, boolean) -> (),
    	OnApply: ((Color3, boolean) -> ())?,
    })
    	local h, s, v = options.Color:ToHSV()
    	local rainbow = options.Rainbow == true
    	local currentColor = options.Color

    	local shell = CreateModalShell({
    		Title = options.Title or "Color Picker",
    		Width = 296,
    		Closable = true,
    	})

    	-- 2D Saturation / Value Canvas
    	local svFrame = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 152),
    		ClipsDescendants = true,
    		BackgroundColor3 = Color3.fromHSV(h, 1, 1),
    		LayoutOrder = 1,
    		Parent = shell.Body,
    	})
    	Core.Corner(svFrame, 9)
    	Core.Stroke(svFrame, "Stroke", 1)

    	-- White-to-transparent horizontal overlay (Saturation)
    	local satOverlay = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		ZIndex = 2,
    		Parent = svFrame,
    	})
    	Core.Corner(satOverlay, 9)
    	New("UIGradient", {
    		Rotation = 0,
    		Transparency = NumberSequence.new({
    			NumberSequenceKeypoint.new(0, 0),
    			NumberSequenceKeypoint.new(1, 1),
    		}),
    		Parent = satOverlay,
    	})

    	-- Transparent-to-black vertical overlay (Value)
    	local valOverlay = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    		ZIndex = 3,
    		Parent = svFrame,
    	})
    	Core.Corner(valOverlay, 9)
    	New("UIGradient", {
    		Rotation = 90,
    		Transparency = NumberSequence.new({
    			NumberSequenceKeypoint.new(0, 1),
    			NumberSequenceKeypoint.new(1, 0),
    		}),
    		Parent = valOverlay,
    	})

    	local svCursor = New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(s, 1 - v),
    		Size = UDim2.fromOffset(14, 14),
    		BackgroundTransparency = 1,
    		ZIndex = 5,
    		Parent = svFrame,
    	})
    	Core.Corner(svCursor, 7)
    	Core.Stroke(svCursor, function() return Color3.fromRGB(255, 255, 255) end, 2)

    	local svHit = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		BackgroundTransparency = 1,
    		Size = UDim2.fromScale(1, 1),
    		ZIndex = 6,
    		Parent = svFrame,
    	})

    	-- Hue Rainbow Bar
    	local hueBar = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 16),
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		LayoutOrder = 2,
    		Parent = shell.Body,
    	})
    	Core.Corner(hueBar, 8)
    	Core.Stroke(hueBar, "Stroke", 1)
    	New("UIGradient", {
    		Color = ColorSequence.new({
    			ColorSequenceKeypoint.new(0.00, Color3.fromHSV(0.00, 1, 1)),
    			ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.17, 1, 1)),
    			ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)),
    			ColorSequenceKeypoint.new(0.50, Color3.fromHSV(0.50, 1, 1)),
    			ColorSequenceKeypoint.new(0.67, Color3.fromHSV(0.67, 1, 1)),
    			ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
    			ColorSequenceKeypoint.new(1.00, Color3.fromHSV(1.00, 1, 1)),
    		}),
    		Parent = hueBar,
    	})

    	local hueKnob = New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.new(h, 0, 0.5, 0),
    		Size = UDim2.fromOffset(10, 20),
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		ZIndex = 4,
    		Parent = hueBar,
    	})
    	Core.Corner(hueKnob, 5)
    	Core.Stroke(hueKnob, "Background", 1.5)

    	local hueHit = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		BackgroundTransparency = 1,
    		Size = UDim2.fromScale(1, 1),
    		ZIndex = 5,
    		Parent = hueBar,
    	})

    	-- Preview + R/G/B inputs
    	local rgbRow = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 46),
    		BackgroundTransparency = 1,
    		LayoutOrder = 3,
    		Parent = shell.Body,
    	})
    	Core.List(rgbRow, 8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center)

    	local preview = New("Frame", {
    		Size = UDim2.fromOffset(42, 42),
    		BackgroundColor3 = currentColor,
    		LayoutOrder = 1,
    		Parent = rgbRow,
    	})
    	Core.Corner(preview, 8)
    	Core.Stroke(preview, "Stroke", 1)

    	local function MakeChannelBox(labelText: string, orderIdx: number): TextBox
    		local col = New("Frame", {
    			Size = UDim2.new(0.333, -20, 1, 0),
    			BackgroundTransparency = 1,
    			LayoutOrder = orderIdx,
    			Parent = rgbRow,
    		})
    		Core.Text({
    			Text = labelText,
    			Font = Enum.Font.GothamBold,
    			TextSize = 10,
    			TextXAlignment = Enum.TextXAlignment.Center,
    			Size = UDim2.new(1, 0, 0, 13),
    			Theme = { TextColor3 = "SubText" },
    			Parent = col,
    		})
    		local box = New("TextBox", {
    			Text = "0",
    			Font = Enum.Font.GothamMedium,
    			TextSize = 12,
    			TextXAlignment = Enum.TextXAlignment.Center,
    			ClearTextOnFocus = false,
    			Position = UDim2.fromOffset(0, 15),
    			Size = UDim2.new(1, 0, 0, 27),
    			Theme = { BackgroundColor3 = "Muted", TextColor3 = "Text" },
    			Parent = col,
    		})
    		Core.Corner(box, 6)
    		Core.Stroke(box, "Stroke", 1)
    		return box
    	end

    	local rBox = MakeChannelBox("R", 2)
    	local gBox = MakeChannelBox("G", 3)
    	local bBox = MakeChannelBox("B", 4)

    	-- Rainbow toggle row
    	local rainbowRow = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 32),
    		Theme = { BackgroundColor3 = "Surface" },
    		LayoutOrder = 4,
    		Parent = shell.Body,
    	})
    	Core.Corner(rainbowRow, 8)
    	Core.Stroke(rainbowRow, "Stroke", 1)
    	Core.Padding(rainbowRow, 0, 10, 0, 10)

    	Core.Text({
    		Text = "Rainbow Mode",
    		Font = Enum.Font.GothamMedium,
    		TextSize = 12,
    		Size = UDim2.new(1, -50, 1, 0),
    		Parent = rainbowRow,
    	})

    	local rbTrack = New("Frame", {
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, 0, 0.5, 0),
    		Size = UDim2.fromOffset(36, 18),
    		Theme = {
    			BackgroundColor3 = function(p)
    				return if rainbow then p.Accent else p.Muted
    			end,
    		},
    		Parent = rainbowRow,
    	})
    	Core.Corner(rbTrack, 9)
    	Core.Stroke(rbTrack, function(p)
    		return if rainbow then p.AccentBright else p.Stroke
    	end)

    	local rbKnob = New("Frame", {
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.new(0, if rainbow then 20 else 2, 0.5, 0),
    		Size = UDim2.fromOffset(14, 14),
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		Parent = rbTrack,
    	})
    	Core.Corner(rbKnob, 7)

    	local rbHit = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		BackgroundTransparency = 1,
    		Size = UDim2.fromScale(1, 1),
    		ZIndex = 3,
    		Parent = rainbowRow,
    	})

    	-- Apply button
    	local applyBtn = StyledButton(shell.Body, "Apply Color", "Primary", 5, nil, shell.Maid)

    	local function SyncVisuals(notify: boolean)
    		currentColor = Color3.fromHSV(h, s, v)
    		svFrame.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
    		svCursor.Position = UDim2.fromScale(s, 1 - v)
    		hueKnob.Position = UDim2.new(h, 0, 0.5, 0)
    		preview.BackgroundColor3 = currentColor
    		if not rBox:IsFocused() then
    			rBox.Text = tostring(math.round(currentColor.R * 255))
    		end
    		if not gBox:IsFocused() then
    			gBox.Text = tostring(math.round(currentColor.G * 255))
    		end
    		if not bBox:IsFocused() then
    			bBox.Text = tostring(math.round(currentColor.B * 255))
    		end
    		if notify then
    			options.OnChange(currentColor, rainbow)
    		end
    	end

    	SyncVisuals(false)

    	local draggingSV, draggingHue = false, false

    	local function UpdateSV(pos: Vector3)
    		local absPos, absSize = svFrame.AbsolutePosition, svFrame.AbsoluteSize
    		if absSize.X <= 0 or absSize.Y <= 0 then return end
    		s = math.clamp((pos.X - absPos.X) / absSize.X, 0, 1)
    		v = 1 - math.clamp((pos.Y - absPos.Y) / absSize.Y, 0, 1)
    		SyncVisuals(true)
    	end

    	local function UpdateHue(pos: Vector3)
    		local absPos, absSize = hueBar.AbsolutePosition, hueBar.AbsoluteSize
    		if absSize.X <= 0 then return end
    		h = math.clamp((pos.X - absPos.X) / absSize.X, 0, 0.999)
    		SyncVisuals(true)
    	end

    	shell.Maid:Give(svHit.InputBegan:Connect(function(input)
    		if Core.IsPointer(input) then
    			draggingSV = true
    			UpdateSV(input.Position)
    		end
    	end))
    	shell.Maid:Give(hueHit.InputBegan:Connect(function(input)
    		if Core.IsPointer(input) then
    			draggingHue = true
    			UpdateHue(input.Position)
    		end
    	end))
    	shell.Maid:Give(UIS.InputChanged:Connect(function(input)
    		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
    			if draggingSV then
    				UpdateSV(input.Position)
    			elseif draggingHue then
    				UpdateHue(input.Position)
    			end
    		end
    	end))
    	shell.Maid:Give(UIS.InputEnded:Connect(function(input)
    		if Core.IsPointer(input) then
    			draggingSV = false
    			draggingHue = false
    		end
    	end))

    	local function ParseRGB()
    		local r = math.clamp(tonumber(rBox.Text) or math.round(currentColor.R * 255), 0, 255)
    		local g = math.clamp(tonumber(gBox.Text) or math.round(currentColor.G * 255), 0, 255)
    		local b = math.clamp(tonumber(bBox.Text) or math.round(currentColor.B * 255), 0, 255)
    		local c = Color3.fromRGB(r, g, b)
    		h, s, v = c:ToHSV()
    		SyncVisuals(true)
    	end

    	shell.Maid:Give(rBox.FocusLost:Connect(ParseRGB))
    	shell.Maid:Give(gBox.FocusLost:Connect(ParseRGB))
    	shell.Maid:Give(bBox.FocusLost:Connect(ParseRGB))

    	shell.Maid:Give(rbHit.MouseButton1Click:Connect(function()
    		rainbow = not rainbow
    		Theme:Refresh(rbTrack, true)
    		Animations:Tween(rbKnob, { Position = UDim2.new(0, if rainbow then 20 else 2, 0.5, 0) }, "Fast")
    		options.OnChange(currentColor, rainbow)
    	end))

    	shell.Maid:Give(RunService.RenderStepped:Connect(function(dt)
    		if rainbow and not draggingHue then
    			h = (h + dt * 0.18) % 1
    			SyncVisuals(true)
    		end
    	end))

    	shell.Maid:Give(applyBtn.Hit.MouseButton1Click:Connect(function()
    		if options.OnApply then
    			options.OnApply(currentColor, rainbow)
    		end
    		shell:Close()
    	end))

    	return shell
    end

    function Modals:CloseAll(immediate: boolean?)
    	for shell in table.clone(activeModals) do
    		if immediate and type(shell.DestroyImmediate) == "function" then
    			shell:DestroyImmediate()
    		else
    			shell:Close()
    		end
    	end
    	if immediate then
    		table.clear(activeModals)
    	end
    end

    return Modals
  end

  -- ============================================================================
  -- Module: src/Components/Inputs
  -- ============================================================================
  __vlth_modules["src/Components/Inputs"] = function(...)
    -- Veylith (VLTH) :: Input Controls (Button, Toggle, Slider, Input/Textbox)
    -- Scaled for crisp PC readability (+2px typography & larger interactive targets).

    local Import = ...
    local Core = Import("src/Core")
    local Base = Import("src/Components/Base")
    local Config = Import("src/Config")
    local Hud = Import("src/Hud")
    local Modals = Import("src/Modals")
    local Theme = Core.Theme
    local Animations = Core.Animations
    local New = Core.New
    local UIS = Core.UIS
    local RunService = Core.RunService

    local Inputs: { [string]: any } = {}

    ----------------------------------------------------------------------------------------------------
    -- Button (40px / 50px with subtitle, living gradient sheen on Primary, crystal ripple)
    ----------------------------------------------------------------------------------------------------

    function Inputs.CreateButton(sectionCtx: any, options: { [string]: any })
    	local o = options or {}
    	local maid = Core.Maid.new()
    	local style = tostring(o.Style or "Default")
    	local hasSub = type(o.Subtitle) == "string" and o.Subtitle ~= ""
    	local height = if hasSub then 50 else 40

    	local state: Base.RowState = { Hovered = false, Pressed = false, Active = false }
    	local rowProps: { [string]: any } = {
    		Size = UDim2.new(1, 0, 0, height),
    		LayoutOrder = Core.NextOrder(),
    		ClipsDescendants = true,
    		Parent = sectionCtx.Container,
    	}
    	if style == "Primary" then
    		-- Neutral white base so UIGradient supplies exact palette colors (zero double-tinting!)
    		rowProps.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    	else
    		rowProps.Theme = {
    			BackgroundColor3 = function(p)
    				if style == "Danger" then
    					if state.Pressed then return p.DangerActive end
    					return if state.Hovered then p.DangerHover else p.Error
    				else
    					if state.Pressed then return p.SurfaceActive end
    					return if state.Hovered then p.SurfaceHover else p.Elevated
    				end
    			end,
    		}
    	end
    	local row = New("Frame", rowProps)
    	Core.Corner(row, 8)
    	local stroke = Core.Stroke(row, function(p)
    		if style == "Primary" then
    			return if state.Hovered or state.Pressed then p.AccentGlow else p.AccentBright
    		elseif style == "Danger" then
    			return p.DangerHover
    		end
    		return if state.Hovered then p.StrokeHover else p.Stroke
    	end, 1, if style == "Default" then 0.2 else 0.25)

    	local primaryGrad: UIGradient? = nil
    	local hoverFill: Frame? = nil
    	if style == "Primary" then
    		local grad = New("UIGradient", {
    			Rotation = 18,
    			Parent = row,
    		})
    		Theme:BindGradient(grad, function(p)
    			return ColorSequence.new({
    				ColorSequenceKeypoint.new(0.00, p.AccentDark),
    				ColorSequenceKeypoint.new(0.28, p.Accent),
    				ColorSequenceKeypoint.new(0.52, p.AccentBright),
    				ColorSequenceKeypoint.new(0.76, p.Accent),
    				ColorSequenceKeypoint.new(1.00, p.AccentDark),
    			})
    		end)
    		Core.AddLivingGradient(grad, "wander", 0.8, 18, 0.42)
    		primaryGrad = grad

    		-- Smooth full-accent fill overlay on hover/press (pauses shimmer & floods entire button cleanly)
    		local fill = New("Frame", {
    			Name = "HoverFill",
    			Size = UDim2.fromScale(1, 1),
    			BackgroundTransparency = 1,
    			ZIndex = 2,
    			Theme = {
    				BackgroundColor3 = function(p)
    					return if state.Pressed then p.AccentActive else p.AccentHover
    				end,
    			},
    			Parent = row,
    		})
    		Core.Corner(fill, 8)
    		hoverFill = fill
    	end

    	local btnDecor = New("Frame", {
    		Name = "DecorLayer",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ClipsDescendants = true,
    		ZIndex = 1,
    		Parent = row,
    	})
    	Core.Corner(btnDecor, 8)
    	if type(sectionCtx.RegisterReveal) == "function" then
    		sectionCtx.RegisterReveal(row, {
    			DecorLayer = btnDecor,
    			CornerRadius = 8,
    			SpotlightSize = 136,
    			SurfaceTransparency = if style == "Primary" then 0.87 else 0.89,
    			BorderTransparency = 0.22,
    			Radius = 105,
    			Maid = maid,
    		})
    	end

    	local pad = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ZIndex = 3,
    		Parent = row,
    	})
    	Core.Padding(pad, 0, 12, 0, 13)

    	local textColorKey = if style == "Primary" or style == "Danger" then "AccentText" else "Text"
    	local titleLabel: TextLabel
    	if hasSub then
    		titleLabel = Core.Text({
    			Text = tostring(o.Name or "Button"),
    			Font = Enum.Font.GothamMedium,
    			TextSize = 14,
    			TextTruncate = Enum.TextTruncate.AtEnd,
    			Position = UDim2.fromOffset(0, 6),
    			Size = UDim2.new(1, -24, 0, 19),
    			Theme = { TextColor3 = textColorKey },
    			Parent = pad,
    		})
    		Core.Text({
    			Text = tostring(o.Subtitle),
    			Font = Enum.Font.Gotham,
    			TextSize = 12,
    			TextTruncate = Enum.TextTruncate.AtEnd,
    			Position = UDim2.fromOffset(0, 26),
    			Size = UDim2.new(1, -24, 0, 16),
    			Theme = { TextColor3 = if style == "Default" then "SubText" else "AccentText" },
    			Parent = pad,
    		})
    	else
    		titleLabel = Core.Text({
    			Text = tostring(o.Name or "Button"),
    			Font = Enum.Font.GothamMedium,
    			TextSize = 14,
    			TextTruncate = Enum.TextTruncate.AtEnd,
    			TextXAlignment = if o.Center or style ~= "Default" then Enum.TextXAlignment.Center else Enum.TextXAlignment.Left,
    			Size = UDim2.new(1, if o.Center or style ~= "Default" then 0 else -22, 1, 0),
    			Theme = { TextColor3 = textColorKey },
    			Parent = pad,
    		})
    	end

    	if style == "Default" and not o.Center then
    		local arrow = Core.Icon(pad, "chevron_right", 17, function(p)
    			return if state.Hovered then p.AccentBright else p.SubText
    		end, {
    			AnchorPoint = Vector2.new(1, 0.5),
    			Position = UDim2.new(1, 0, 0.5, 0),
    		})
    		maid:Give(row:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
    			Core.RefreshIcon(arrow, true)
    		end))
    	end

    	local hit = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		BackgroundTransparency = 1,
    		Size = UDim2.fromScale(1, 1),
    		ZIndex = 4,
    		Parent = row,
    	})
    	Base.BindHover(maid, hit, row, stroke, state, if primaryGrad and hoverFill then function()
    		local g = primaryGrad :: UIGradient
    		local f = hoverFill :: Frame
    		if state.Hovered or state.Pressed then
    			Core.SetLivingPaused(g, true)
    			Animations:Tween(g, { Offset = Vector2.new(0, 0), Rotation = 0 }, "Fast", Enum.EasingStyle.Quad)
    			Theme:Refresh(f, true)
    			Animations:Tween(f, { BackgroundTransparency = 0 }, "Fast", Enum.EasingStyle.Quad)
    		else
    			Animations:Tween(f, { BackgroundTransparency = 1 }, "Fast", Enum.EasingStyle.Quad)
    			Core.SetLivingPaused(g, false)
    		end
    	end else nil)

    	local api, isBlocked
    	local function Trigger()
    		if isBlocked() then
    			return
    		end
    		Animations:Ripple(row, Theme.Current.AccentGlow)
    		if o.Warning then
    			task.spawn(function()
    				Modals:Guard(o.Warning, { Name = o.Name, Action = "Click" }, function()
    					Core.Fire(o.Callback)
    				end)
    			end)
    		else
    			Core.Fire(o.Callback)
    		end
    	end

    	maid:Give(hit.MouseButton1Click:Connect(Trigger))

    	api, isBlocked = Base.FinalizeControl(sectionCtx, row, titleLabel, o, maid, {
    		Fire = function(_)
    			Trigger()
    		end,
    	})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- Toggle (40px row, 44x24 crystal switch track, 18x18 knob)
    ----------------------------------------------------------------------------------------------------

    function Inputs.CreateToggle(sectionCtx: any, options: { [string]: any })
    	local o = options or {}
    	local maid = Core.Maid.new()
    	local value = (o.Default == true) or (o.CurrentValue == true)

    	local row, stroke, state = Base.CreateRow(sectionCtx, 40)

    	-- Hit button sits at ZIndex 2 beneath pad (ZIndex 3) so inline TextButtons in rightCluster intercept clicks cleanly!
    	local hit = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		BackgroundTransparency = 1,
    		Size = UDim2.fromScale(1, 1),
    		ZIndex = 2,
    		Parent = row,
    	})
    	Base.BindHover(maid, hit, row, stroke, state)

    	local pad = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		Active = false,
    		ZIndex = 3,
    		Parent = row,
    	})
    	Core.Padding(pad, 0, 12, 0, 13)

    	local titleLabel = Core.Text({
    		Text = tostring(o.Name or "Toggle"),
    		Font = Enum.Font.GothamMedium,
    		TextSize = 14,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(1, -56, 1, 0),
    		Parent = pad,
    	})

    	-- Right-aligned horizontal cluster: [Inline Keybind / ColorPicker...] [44x24 Switch Track]
    	local rightCluster = New("Frame", {
    		Name = "RightCluster",
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, 0, 0.5, 0),
    		Size = UDim2.fromOffset(0, 26),
    		AutomaticSize = Enum.AutomaticSize.X,
    		BackgroundTransparency = 1,
    		Active = false,
    		ZIndex = 4,
    		Parent = pad,
    	})
    	local rightList = Core.List(
    		rightCluster,
    		6,
    		Enum.FillDirection.Horizontal,
    		Enum.HorizontalAlignment.Right,
    		Enum.VerticalAlignment.Center
    	)

    	local function SyncTitleWidth()
    		local rightW = math.max(44, math.ceil(rightList.AbsoluteContentSize.X))
    		titleLabel.Size = UDim2.new(1, -(rightW + 12), 1, 0)
    	end
    	maid:Give(rightList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(SyncTitleWidth))

    	local track = New("Frame", {
    		Size = UDim2.fromOffset(44, 24),
    		LayoutOrder = 100,
    		Active = false,
    		Theme = {
    			BackgroundColor3 = function(p)
    				return if value then p.Accent else p.Background
    			end,
    		},
    		Parent = rightCluster,
    	})
    	Core.Corner(track, 12)
    	local trackStroke = Core.Stroke(track, function(p)
    		return if value then p.AccentGlow else p.Stroke
    	end, 1, 0.2)

    	local knobGlow = Core.Glow(track, 28, "AccentGlow", if value then 0.50 else 1, 1, {
    		Position = UDim2.new(0, if value then 32 else 12, 0.5, 0),
    	})

    	local knob = New("Frame", {
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.new(0, if value then 23 else 3, 0.5, 0),
    		Size = UDim2.fromOffset(18, 18),
    		Active = false,
    		ZIndex = 2,
    		Theme = {
    			BackgroundColor3 = function(p)
    				return if value then p.AccentText else p.SubText
    			end,
    		},
    		Parent = track,
    	})
    	Core.Corner(knob, 9)

    	local api, isBlocked
    	local lockHooks: { (boolean) -> () } = {}
    	local stateChangeHooks: { (boolean) -> () } = {}
    	local inlineOrder = 0

    	local function Apply(newVal: boolean, silent: boolean?)
    		local nextVal = newVal == true
    		if nextVal == value and silent then
    			return
    		end
    		value = nextVal
    		Theme:Refresh(track, true)
    		Theme:Refresh(trackStroke, true)
    		Theme:Refresh(knob, true)
    		Core.SetGlowTransparency(knobGlow, if value then 0.50 else 1, true)
    		Animations:Tween(knobGlow, {
    			Position = UDim2.new(0, if value then 32 else 12, 0.5, 0),
    		}, "Fast", Enum.EasingStyle.Quint)
    		Animations:Tween(knob, {
    			Position = UDim2.new(0, if value then 23 else 3, 0.5, 0),
    		}, "Fast", Enum.EasingStyle.Quint)
    		for _, fn in stateChangeHooks do
    			fn(value)
    		end
    		if not silent then
    			Core.Fire(o.Callback, value)
    		end
    	end

    	local function RequestToggle(nextVal: boolean)
    		if isBlocked() then
    			return
    		end
    		if o.Warning and nextVal then
    			task.spawn(function()
    				Modals:Guard(o.Warning, { Name = o.Name, Action = "Enable", Value = nextVal, Old = value }, function()
    					Apply(nextVal, false)
    				end)
    			end)
    		else
    			Apply(nextVal, false)
    		end
    	end

    	maid:Give(hit.MouseButton1Click:Connect(function()
    		RequestToggle(not value)
    	end))

    	------------------------------------------------------------------------------------------------
    	-- Inline Sub-Control: Toggle:AddColorPicker(cfg) (22x18 swatch left of switch)
    	------------------------------------------------------------------------------------------------
    	local function AddInlineColorPicker(cfg: { [string]: any }?)
    		local c = cfg or {}
    		local subMaid = Core.Maid.new()
    		maid:Give(subMaid)

    		local color = Core.ToColor(c.Default or c.CurrentValue, Theme.Current.Accent)
    		local rainbow = c.Rainbow == true
    		local modalOpen = false
    		local activeShell: any = nil
    		local swatchHovered = false
    		local subDestroyed = false

    		inlineOrder += 1
    		local swatchBtn = New("TextButton", {
    			Name = "InlineColorPicker",
    			Text = "",
    			AutoButtonColor = false,
    			Size = UDim2.fromOffset(22, 18),
    			LayoutOrder = inlineOrder,
    			BackgroundColor3 = color,
    			ZIndex = 5,
    			Parent = rightCluster,
    		})
    		Core.Corner(swatchBtn, 5)
    		local swatchStroke = Core.Stroke(swatchBtn, function(p)
    			return if swatchHovered or modalOpen then p.AccentBright else p.Stroke
    		end, 1, 0.15)
    		subMaid:Give(swatchBtn)

    		local function ApplyColor(newColor: Color3, silent: boolean?)
    			if subDestroyed then
    				return
    			end
    			color = newColor
    			swatchBtn.BackgroundColor3 = color
    			if not silent then
    				Core.Fire(c.Callback, color)
    			end
    		end

    		local function CloseInlineModal(immediate: boolean?)
    			if activeShell then
    				if immediate and activeShell.DestroyImmediate then
    					activeShell:DestroyImmediate()
    				else
    					activeShell:Close()
    				end
    				activeShell = nil
    				modalOpen = false
    				Theme:Refresh(swatchStroke, true)
    			end
    		end

    		local modalToken = New("Folder", { Name = "InlineCPToken" })
    		subMaid:Give(modalToken)
    		sectionCtx.RegisterPopup(modalToken, CloseInlineModal)
    		subMaid:Give(function()
    			CloseInlineModal(true)
    			sectionCtx.UnregisterPopup(modalToken)
    		end)

    		local flagName: string? = if type(c.Flag) == "string" and c.Flag ~= "" then c.Flag else nil
    		if flagName then
    			Config.Register(flagName, function()
    				return color
    			end, function(v)
    				ApplyColor(Core.ToColor(v, color), false)
    			end)
    			subMaid:Give(function()
    				Config.Unregister(flagName)
    			end)
    		end

    		subMaid:Give(swatchBtn.MouseEnter:Connect(function()
    			swatchHovered = true
    			Theme:Refresh(swatchStroke, true)
    		end))
    		subMaid:Give(swatchBtn.MouseLeave:Connect(function()
    			swatchHovered = false
    			Theme:Refresh(swatchStroke, true)
    		end))

    		subMaid:Give(RunService.RenderStepped:Connect(function(dt)
    			if rainbow and not modalOpen and not subDestroyed then
    				local h, s, v = color:ToHSV()
    				h = (h + dt * 0.18) % 1
    				ApplyColor(Color3.fromHSV(h, math.max(s, 0.75), math.max(v, 0.85)), false)
    			end
    		end))

    		subMaid:Give(swatchBtn.MouseButton1Click:Connect(function()
    			if subDestroyed or isBlocked() or modalOpen then
    				return
    			end
    			modalOpen = true
    			Theme:Refresh(swatchStroke, true)
    			local shell = Modals:OpenColorPicker({
    				Title = tostring(c.Title or c.Name or (tostring(o.Name or "Toggle") .. " Color")),
    				Color = color,
    				Rainbow = rainbow,
    				OnChange = function(picked: Color3, isRb: boolean)
    					rainbow = isRb
    					ApplyColor(picked, false)
    				end,
    				OnApply = function(picked: Color3, isRb: boolean)
    					rainbow = isRb
    					ApplyColor(picked, false)
    				end,
    			})
    			activeShell = shell
    			shell.Maid:Give(function()
    				modalOpen = false
    				if activeShell == shell then
    					activeShell = nil
    				end
    				Theme:Refresh(swatchStroke, true)
    			end)
    		end))

    		local function OnParentLock(isLocked: boolean)
    			if isLocked then
    				CloseInlineModal(true)
    			end
    		end
    		table.insert(lockHooks, OnParentLock)
    		subMaid:Give(function()
    			local idx = table.find(lockHooks, OnParentLock)
    			if idx then
    				table.remove(lockHooks, idx)
    			end
    		end)

    		task.defer(SyncTitleWidth)

    		return Core.FreezeApi({
    			Get = function(_): Color3
    				return color
    			end,
    			Set = function(_, newColor: any, silent: boolean?)
    				ApplyColor(Core.ToColor(newColor, color), silent)
    			end,
    			SetRainbow = function(_, stateRb: boolean)
    				rainbow = stateRb == true
    			end,
    			GetRainbow = function(_): boolean
    				return rainbow
    			end,
    			Destroy = function(_)
    				if subDestroyed then
    					return
    				end
    				subDestroyed = true
    				maid:Remove(subMaid)
    				subMaid:Clean()
    				task.defer(SyncTitleWidth)
    			end,
    		})
    	end

    	------------------------------------------------------------------------------------------------
    	-- Inline Sub-Control: Toggle:AddKeybind(cfg) (compact pill left of switch, Toggle/Hold + SyncToggle)
    	------------------------------------------------------------------------------------------------
    	local function AddInlineKeybind(cfg: { [string]: any }?)
    		local k = cfg or {}
    		local subMaid = Core.Maid.new()
    		maid:Give(subMaid)

    		local currentKey: (Enum.KeyCode | Enum.UserInputType)? = Core.ToKey(k.Default or k.CurrentKeybind)
    		local mode = if string.lower(tostring(k.Mode or "Toggle")) == "hold" then "Hold" else "Toggle"
    		local syncToggle = k.SyncToggle ~= false
    		local listening = false
    		local armed = false
    		local holding = false
    		local pillHovered = false
    		local subDestroyed = false
    		local hudId = "tgb_" .. Core.RandomId(8)

    		local function SyncHudBind()
    			if subDestroyed then
    				return
    			end
    			local isActive = if syncToggle then value else holding
    			Hud.UpdateKeybind(hudId, {
    				Name = tostring(k.Name or titleLabel.Text or o.Name or "Toggle"),
    				Key = Core.KeyLabel(currentKey),
    				Mode = mode,
    				Active = isActive,
    			})
    		end

    		Hud.RegisterKeybind(hudId, {
    			Name = tostring(k.Name or titleLabel.Text or o.Name or "Toggle"),
    			Key = Core.KeyLabel(currentKey),
    			Mode = mode,
    			Active = if syncToggle then value else false,
    		})
    		subMaid:Give(function()
    			Hud.UnregisterKeybind(hudId)
    		end)
    		local function OnParentValueChanged(_v: boolean)
    			SyncHudBind()
    		end
    		table.insert(stateChangeHooks, OnParentValueChanged)
    		subMaid:Give(function()
    			local idx = table.find(stateChangeHooks, OnParentValueChanged)
    			if idx then
    				table.remove(stateChangeHooks, idx)
    			end
    		end)
    		subMaid:Give(titleLabel:GetPropertyChangedSignal("Text"):Connect(SyncHudBind))

    		inlineOrder += 1
    		local pill = New("TextButton", {
    			Name = "InlineKeybind",
    			Text = Core.KeyLabel(currentKey),
    			Font = Enum.Font.GothamMedium,
    			TextSize = 11,
    			AutoButtonColor = false,
    			AutomaticSize = Enum.AutomaticSize.X,
    			Size = UDim2.fromOffset(0, 22),
    			LayoutOrder = inlineOrder,
    			ZIndex = 5,
    			Theme = {
    				BackgroundColor3 = function(p)
    					if listening then
    						return p.AccentDark
    					elseif pillHovered then
    						return p.SurfaceHover
    					end
    					return p.Background
    				end,
    				TextColor3 = function(p)
    					return if listening then p.AccentGlow else p.Text
    				end,
    			},
    			Parent = rightCluster,
    		})
    		Core.Corner(pill, 6)
    		Core.Padding(pill, 0, 7, 0, 7)
    		New("UISizeConstraint", {
    			MinSize = Vector2.new(32, 22),
    			MaxSize = Vector2.new(96, 22),
    			Parent = pill,
    		})
    		local pillStroke = Core.Stroke(pill, function(p)
    			if listening then
    				return p.AccentBright
    			elseif pillHovered then
    				return p.StrokeHover
    			end
    			return p.Stroke
    		end, 1, 0.2)
    		subMaid:Give(pill)

    		local function RefreshPill()
    			if subDestroyed then
    				return
    			end
    			pill.Text = if listening then "..." else Core.KeyLabel(currentKey)
    			Theme:Refresh(pill, true)
    			Theme:Refresh(pillStroke, true)
    			task.defer(SyncTitleWidth)
    		end

    		local function SetKey(newKey: any, silent: boolean?)
    			if subDestroyed then
    				return
    			end
    			currentKey = Core.ToKey(newKey)
    			listening = false
    			armed = false
    			holding = false
    			RefreshPill()
    			SyncHudBind()
    			if not silent then
    				Core.Fire(k.ChangedCallback, currentKey)
    			end
    		end

    		local flagName: string? = if type(k.Flag) == "string" and k.Flag ~= "" then k.Flag else nil
    		if flagName then
    			Config.Register(flagName, function()
    				return currentKey
    			end, function(v)
    				SetKey(v, false)
    			end)
    			subMaid:Give(function()
    				Config.Unregister(flagName)
    			end)
    		end

    		subMaid:Give(pill.MouseEnter:Connect(function()
    			pillHovered = true
    			Theme:Refresh(pill, true)
    			Theme:Refresh(pillStroke, true)
    		end))
    		subMaid:Give(pill.MouseLeave:Connect(function()
    			pillHovered = false
    			Theme:Refresh(pill, true)
    			Theme:Refresh(pillStroke, true)
    		end))

    		subMaid:Give(pill.MouseButton1Click:Connect(function()
    			if subDestroyed or isBlocked() then
    				return
    			end
    			listening = true
    			armed = false
    			RefreshPill()
    			task.defer(function()
    				if listening and not subDestroyed then
    					armed = true
    				end
    			end)
    		end))

    		local function MatchesCurrentKey(input: InputObject): boolean
    			if not currentKey then
    				return false
    			end
    			if currentKey.EnumType == Enum.KeyCode then
    				return input.KeyCode == currentKey
    			elseif currentKey.EnumType == Enum.UserInputType then
    				return input.UserInputType == currentKey
    			end
    			return false
    		end

    		subMaid:Give(UIS.InputBegan:Connect(function(input, gameProcessed)
    			if subDestroyed or Core.IsUnloading or isBlocked() then
    				return
    			end

    			if listening then
    				if not armed then
    					return
    				end
    				if input.UserInputType == Enum.UserInputType.Keyboard then
    					if input.KeyCode == Enum.KeyCode.Escape then
    						listening = false
    						armed = false
    						RefreshPill()
    					elseif input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Delete then
    						SetKey(nil, false)
    					elseif input.KeyCode ~= Enum.KeyCode.Unknown then
    						SetKey(input.KeyCode, false)
    					end
    				elseif input.UserInputType == Enum.UserInputType.MouseButton2
    					or input.UserInputType == Enum.UserInputType.MouseButton3 then
    					SetKey(input.UserInputType, false)
    				elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
    					local pos = input.Position
    					local p, s = pill.AbsolutePosition, pill.AbsoluteSize
    					local onPill = pos.X >= p.X and pos.X <= p.X + s.X and pos.Y >= p.Y and pos.Y <= p.Y + s.Y
    					if not onPill then
    						listening = false
    						armed = false
    						RefreshPill()
    					end
    				end
    				return
    			end

    			if gameProcessed or not MatchesCurrentKey(input) then
    				return
    			end

    			if mode == "Hold" then
    				holding = true
    				if syncToggle then
    					RequestToggle(true)
    				end
    				SyncHudBind()
    				Core.Fire(k.Callback, currentKey, true)
    			else
    				local nextState = not value
    				if syncToggle then
    					RequestToggle(nextState)
    				end
    				SyncHudBind()
    				Core.Fire(k.Callback, currentKey, if syncToggle then nextState else value)
    			end
    		end))

    		subMaid:Give(UIS.InputEnded:Connect(function(input)
    			if subDestroyed or Core.IsUnloading or mode ~= "Hold" or not holding then
    				return
    			end
    			if MatchesCurrentKey(input) then
    				holding = false
    				SyncHudBind()
    				if not isBlocked() then
    					if syncToggle then
    						RequestToggle(false)
    					end
    					Core.Fire(k.Callback, currentKey, false)
    				end
    			end
    		end))

    		local function OnParentLock(isLocked: boolean)
    			if isLocked then
    				if listening then
    					listening = false
    					armed = false
    					RefreshPill()
    				end
    				holding = false
    			end
    		end
    		table.insert(lockHooks, OnParentLock)
    		subMaid:Give(function()
    			local idx = table.find(lockHooks, OnParentLock)
    			if idx then
    				table.remove(lockHooks, idx)
    			end
    		end)

    		task.defer(SyncTitleWidth)

    		return Core.FreezeApi({
    			Get = function(_): (Enum.KeyCode | Enum.UserInputType)?
    				return currentKey
    			end,
    			Set = function(_, newKey: any, silent: boolean?)
    				SetKey(newKey, silent)
    			end,
    			GetMode = function(_): string
    				return mode
    			end,
    			SetMode = function(_, newMode: string)
    				mode = if string.lower(tostring(newMode or "Toggle")) == "hold" then "Hold" else "Toggle"
    				holding = false
    				SyncHudBind()
    			end,
    			Destroy = function(_)
    				if subDestroyed then
    					return
    				end
    				subDestroyed = true
    				maid:Remove(subMaid)
    				subMaid:Clean()
    				task.defer(SyncTitleWidth)
    			end,
    		})
    	end

    	task.defer(SyncTitleWidth)

    	api, isBlocked = Base.FinalizeControl(sectionCtx, row, titleLabel, o, maid, {
    		Get = function(_): boolean
    			return value
    		end,
    		Set = function(_, newVal: boolean, silent: boolean?)
    			Apply(newVal, silent)
    		end,
    		AddColorPicker = function(_, cfg: { [string]: any }?)
    			return AddInlineColorPicker(cfg)
    		end,
    		AddKeybind = function(_, cfg: { [string]: any }?)
    			return AddInlineKeybind(cfg)
    		end,
    	}, {
    		Get = function() return value end,
    		Set = function(v) Apply(v == true, false) end,
    		OnLockChanged = function(isLocked: boolean)
    			for _, fn in table.clone(lockHooks) do
    				fn(isLocked)
    			end
    		end,
    	})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- Slider (62px row, 14px title, 64x22 editable box, 6px track, 14x14 glowing thumb)
    ----------------------------------------------------------------------------------------------------

    function Inputs.CreateSlider(sectionCtx: any, options: { [string]: any })
    	local o = options or {}
    	local maid = Core.Maid.new()

    	local minVal = tonumber(o.Min or (if type(o.Range) == "table" then o.Range[1] else nil)) or 0
    	local maxVal = tonumber(o.Max or (if type(o.Range) == "table" then o.Range[2] else nil)) or 100
    	if maxVal <= minVal then
    		maxVal = minVal + 1
    	end
    	local step = tonumber(o.Step or o.Increment) or 1
    	if step <= 0 then
    		step = 1
    	end
    	local decimals = tonumber(o.Decimals)
    	if not decimals then
    		local frac = tostring(step):match("%.(%d+)")
    		decimals = if frac then #frac else 0
    	end
    	local suffix = tostring(o.Suffix or "")

    	local function Snap(n: number): number
    		local clamped = math.clamp(n, minVal, maxVal)
    		local snapped = minVal + math.round((clamped - minVal) / step) * step
    		snapped = math.clamp(snapped, minVal, maxVal)
    		local mult = 10 ^ (decimals :: number)
    		return math.round(snapped * mult) / mult
    	end

    	local function FormatNum(n: number): string
    		if (decimals :: number) > 0 then
    			return string.format("%." .. tostring(decimals) .. "f%s", n, suffix)
    		end
    		return tostring(math.round(n)) .. suffix
    	end

    	local value = Snap(tonumber(o.Default or o.CurrentValue) or minVal)

    	local row, stroke, state = Base.CreateRow(sectionCtx, 62)
    	local pad = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		Parent = row,
    	})
    	Core.Padding(pad, 8, 12, 10, 13)

    	local topLine = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 22),
    		BackgroundTransparency = 1,
    		Parent = pad,
    	})

    	local titleLabel = Core.Text({
    		Text = tostring(o.Name or "Slider"),
    		Font = Enum.Font.GothamMedium,
    		TextSize = 14,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(1, -74, 1, 0),
    		Parent = topLine,
    	})

    	local valueBox = New("TextBox", {
    		Text = FormatNum(value),
    		Font = Enum.Font.GothamMedium,
    		TextSize = 12,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		ClearTextOnFocus = false,
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, 0, 0.5, 0),
    		Size = UDim2.fromOffset(64, 22),
    		Theme = { BackgroundColor3 = "Background", TextColor3 = "Text" },
    		Parent = topLine,
    	})
    	Core.Corner(valueBox, 6)
    	local boxStroke = Core.Stroke(valueBox, "Stroke", 1, 0.2)

    	local trackArea = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		BackgroundTransparency = 1,
    		Position = UDim2.new(0, 0, 1, -18),
    		Size = UDim2.new(1, 0, 0, 18),
    		ZIndex = 4,
    		Parent = pad,
    	})

    	local track = New("Frame", {
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.new(0, 0, 0.5, 0),
    		Size = UDim2.new(1, 0, 0, 6),
    		Theme = { BackgroundColor3 = "Background" },
    		Parent = trackArea,
    	})
    	Core.Corner(track, 3)

    	local initPct = (value - minVal) / (maxVal - minVal)
    	local fill = New("Frame", {
    		Size = UDim2.fromScale(initPct, 1),
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		Parent = track,
    	})
    	Core.Corner(fill, 3)
    	local fillGrad = New("UIGradient", {
    		Parent = fill,
    	})
    	Theme:BindGradient(fillGrad, function(p)
    		return Theme:AccentSequence(p)
    	end)

    	local thumbGlow = Core.Glow(track, 28, "AccentGlow", 0.56, 2, {
    		Position = UDim2.new(initPct, 0, 0.5, 0),
    	})

    	local thumb = New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.new(initPct, 0, 0.5, 0),
    		Size = UDim2.fromOffset(14, 14),
    		ZIndex = 3,
    		Theme = { BackgroundColor3 = "AccentText" },
    		Parent = track,
    	})
    	Core.Corner(thumb, 7)
    	Core.Stroke(thumb, "AccentBright", 1.5)

    	Base.BindHover(maid, row, row, stroke, state)

    	local function Apply(newVal: number, silent: boolean?)
    		local snapped = Snap(newVal)
    		local changed = snapped ~= value
    		value = snapped
    		local pct = (value - minVal) / (maxVal - minVal)
    		fill.Size = UDim2.fromScale(pct, 1)
    		thumb.Position = UDim2.new(pct, 0, 0.5, 0)
    		thumbGlow.Position = UDim2.new(pct, 0, 0.5, 0)
    		if not valueBox:IsFocused() then
    			valueBox.Text = FormatNum(value)
    		end
    		if changed and not silent then
    			Core.Fire(o.Callback, value)
    		end
    	end

    	local dragging = false
    	local api, isBlocked

    	local function UpdateFromX(xPos: number)
    		local absX = track.AbsolutePosition.X
    		local absW = track.AbsoluteSize.X
    		if absW <= 0 then return end
    		local pct = math.clamp((xPos - absX) / absW, 0, 1)
    		Apply(minVal + (maxVal - minVal) * pct, false)
    	end

    	maid:Give(trackArea.InputBegan:Connect(function(input)
    		if isBlocked() then return end
    		if Core.IsPointer(input) then
    			dragging = true
    			state.Active = true
    			Theme:Refresh(stroke, true)
    			Core.SetGlowTransparency(thumbGlow, 0.34, true)
    			UpdateFromX(input.Position.X)
    		end
    	end))
    	maid:Give(UIS.InputChanged:Connect(function(input)
    		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
    			UpdateFromX(input.Position.X)
    		end
    	end))
    	maid:Give(UIS.InputEnded:Connect(function(input)
    		if dragging and Core.IsPointer(input) then
    			dragging = false
    			state.Active = false
    			Theme:Refresh(stroke, true)
    			Core.SetGlowTransparency(thumbGlow, 0.56, true)
    		end
    	end))

    	maid:Give(valueBox.Focused:Connect(function()
    		Theme:Bind(boxStroke, { Color = "AccentBright" })
    		valueBox.Text = tostring(value)
    	end))
    	maid:Give(valueBox.FocusLost:Connect(function()
    		Theme:Bind(boxStroke, { Color = "Stroke" })
    		local parsed = tonumber(valueBox.Text:gsub("[^%d%.%-]", ""))
    		if parsed then
    			Apply(parsed, false)
    		end
    		valueBox.Text = FormatNum(value)
    	end))

    	api, isBlocked = Base.FinalizeControl(sectionCtx, row, titleLabel, o, maid, {
    		Get = function(_): number
    			return value
    		end,
    		Set = function(_, newVal: number, silent: boolean?)
    			Apply(newVal, silent)
    		end,
    	}, {
    		Get = function() return value end,
    		Set = function(v)
    			if type(v) == "number" then
    				Apply(v, false)
    			end
    		end,
    	})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- Input / Textbox (64px row, 13px label, 30px input box)
    ----------------------------------------------------------------------------------------------------

    function Inputs.CreateInput(sectionCtx: any, options: { [string]: any })
    	local o = options or {}
    	local maid = Core.Maid.new()
    	local value = tostring(o.Default or o.CurrentValue or "")

    	local row, stroke, state = Base.CreateRow(sectionCtx, 64)
    	local pad = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		Parent = row,
    	})
    	Core.Padding(pad, 7, 12, 9, 13)

    	local titleLabel = Core.Text({
    		Text = tostring(o.Name or "Input"),
    		Font = Enum.Font.GothamMedium,
    		TextSize = 13,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(1, 0, 0, 17),
    		Theme = { TextColor3 = "SubText" },
    		Parent = pad,
    	})

    	local box = New("TextBox", {
    		Text = value,
    		PlaceholderText = tostring(o.Placeholder or o.PlaceholderText or "Enter text..."),
    		ClearTextOnFocus = o.ClearTextOnFocus == true,
    		Font = Enum.Font.Gotham,
    		TextSize = 13,
    		TextXAlignment = Enum.TextXAlignment.Left,
    		ClipsDescendants = true,
    		Position = UDim2.fromOffset(0, 20),
    		Size = UDim2.new(1, 0, 0, 30),
    		Theme = { BackgroundColor3 = "Background", TextColor3 = "Text", PlaceholderColor3 = "SubText" },
    		Parent = pad,
    	})
    	Core.Corner(box, 7)
    	Core.Padding(box, 0, 10, 0, 10)
    	local boxStroke = Core.Stroke(box, function(p)
    		return if state.Active then p.AccentBright else p.Stroke
    	end, 1, 0.2)

    	Base.BindHover(maid, row, row, stroke, state)

    	local api, isBlocked
    	maid:Give(box.Focused:Connect(function()
    		if isBlocked() then
    			box:ReleaseFocus()
    			return
    		end
    		state.Active = true
    		Theme:Refresh(stroke, true)
    		Theme:Refresh(boxStroke, true)
    	end))
    	maid:Give(box.FocusLost:Connect(function(enterPressed)
    		state.Active = false
    		Theme:Refresh(stroke, true)
    		Theme:Refresh(boxStroke, true)
    		value = box.Text
    		if o.Numeric then
    			value = value:gsub("[^%d%.%-]", "")
    			box.Text = value
    		end
    		Core.Fire(o.Callback, value, enterPressed)
    	end))

    	api, isBlocked = Base.FinalizeControl(sectionCtx, row, titleLabel, o, maid, {
    		Get = function(_): string
    			return value
    		end,
    		Set = function(_, text: string, silent: boolean?)
    			value = tostring(text or "")
    			box.Text = value
    			if not silent then
    				Core.Fire(o.Callback, value, false)
    			end
    		end,
    	}, {
    		Get = function() return value end,
    		Set = function(v)
    			value = tostring(v or "")
    			box.Text = value
    			Core.Fire(o.Callback, value, false)
    		end,
    	})
    	return api
    end

    return Inputs
  end

  -- ============================================================================
  -- Module: src/Components/Selection
  -- ============================================================================
  __vlth_modules["src/Components/Selection"] = function(...)
    -- Veylith (VLTH) :: Selection Controls (Dropdown Single/Multi + Search, Checklist, Keybind, ColorPicker)
    -- * PC-scaled (+2px typography & larger checkboxes/pills)
    -- * Dropdown popup uses parent-relative coordinates (immune to GuiInset!) and PermanentRest fade cache
    --   so closing/reopening the main window NEVER leaves a Dropdown invisible.

    local Import = ...
    local Core = Import("src/Core")
    local Base = Import("src/Components/Base")
    local Hud = Import("src/Hud")
    local Modals = Import("src/Modals")
    local Theme = Core.Theme
    local Animations = Core.Animations
    local New = Core.New
    local UIS = Core.UIS
    local RunService = Core.RunService

    local Selection: { [string]: any } = {}

    ----------------------------------------------------------------------------------------------------
    -- Dropdown (64px row, 30px trigger, parent-relative portal, permanent transparency cache)
    ----------------------------------------------------------------------------------------------------

    function Selection.CreateDropdown(sectionCtx: any, options: { [string]: any })
    	local o = options or {}
    	local maid = Core.Maid.new()
    	local isMulti = o.Multi == true
    	local items: { string } = {}
    	for _, v in (o.Options or {}) do
    		table.insert(items, tostring(v))
    	end

    	local selectedSingle: string? = nil
    	local selectedMulti: { [string]: boolean } = {}

    	local initOpt = o.Default or o.CurrentOption
    	if isMulti then
    		if type(initOpt) == "table" then
    			for _, v in initOpt do
    				selectedMulti[tostring(v)] = true
    			end
    		elseif type(initOpt) == "string" then
    			selectedMulti[initOpt] = true
    		end
    	else
    		if type(initOpt) == "table" then
    			selectedSingle = if initOpt[1] ~= nil then tostring(initOpt[1]) else nil
    		elseif initOpt ~= nil then
    			selectedSingle = tostring(initOpt)
    		end
    	end

    	local function GetMultiList(): { string }
    		local list = {}
    		for _, item in items do
    			if selectedMulti[item] then
    				table.insert(list, item)
    			end
    		end
    		return list
    	end

    	local function SummaryText(): string
    		if isMulti then
    			local list = GetMultiList()
    			if #list == 0 then
    				return tostring(o.Placeholder or "Select...")
    			elseif #list <= 2 then
    				return table.concat(list, ", ")
    			end
    			return string.format("%s (+%d)", list[1], #list - 1)
    		end
    		return selectedSingle or tostring(o.Placeholder or "Select...")
    	end

    	local row, stroke, state = Base.CreateRow(sectionCtx, 64)
    	local pad = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		Parent = row,
    	})
    	Core.Padding(pad, 7, 12, 9, 13)

    	local titleLabel = Core.Text({
    		Text = tostring(o.Name or "Dropdown"),
    		Font = Enum.Font.GothamMedium,
    		TextSize = 13,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(1, 0, 0, 17),
    		Theme = { TextColor3 = "SubText" },
    		Parent = pad,
    	})

    	local trigger = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		Position = UDim2.fromOffset(0, 20),
    		Size = UDim2.new(1, 0, 0, 30),
    		ZIndex = 3,
    		Theme = { BackgroundColor3 = "Background" },
    		Parent = pad,
    	})
    	Core.Corner(trigger, 7)
    	Core.Padding(trigger, 0, 10, 0, 10)
    	local trigStroke = Core.Stroke(trigger, function(p)
    		return if state.Active then p.AccentBright else p.Stroke
    	end, 1, 0.2)

    	local valueLabel = Core.Text({
    		Text = SummaryText(),
    		Font = Enum.Font.GothamMedium,
    		TextSize = 13,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(1, -22, 1, 0),
    		Parent = trigger,
    	})

    	local chevron = Core.Icon(trigger, "chevron_down", 18, "SubText", {
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, 0, 0.5, 0),
    	})

    	Base.BindHover(maid, trigger, row, stroke, state)

    	local CORNER_R = 10
    	local MIN_COLLAPSED_H = math.max(20, CORNER_R * 2)

    	local popupLayer: Frame = sectionCtx.PopupLayer
    	local popupFrame = New("Frame", {
    		Visible = false,
    		Size = UDim2.fromOffset(240, MIN_COLLAPSED_H),
    		BackgroundTransparency = 1,
    		ClipsDescendants = false,
    		ZIndex = 80,
    		Parent = popupLayer,
    	})
    	maid:Give(popupFrame)
    	local popupScale = New("UIScale", {
    		Scale = if type(sectionCtx.GetScale) == "function" then sectionCtx.GetScale() else 1,
    		Parent = popupFrame,
    	})

    	local popupCard = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 0.02,
    		ClipsDescendants = false,
    		Theme = { BackgroundColor3 = "Elevated" },
    		Parent = popupFrame,
    	})
    	Core.Corner(popupCard, CORNER_R)
    	Core.CrystalStroke(popupCard, 1, 135, 0.08)

    	-- Clipped interior reveals options smoothly as popupFrame.Size.Y unrolls without clipping outer UIStroke!
    	local popupClip = New("Frame", {
    		Name = "PopupClip",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ClipsDescendants = true,
    		Parent = popupCard,
    	})
    	Core.Corner(popupClip, CORNER_R)

    	local popupInner = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 136),
    		BackgroundTransparency = 1,
    		Parent = popupClip,
    	})
    	Core.Padding(popupInner, 8, 8, 8, 8)
    	Core.List(popupInner, 6)

    	local useSearch = o.Search == true or (#items >= 7 and o.Search ~= false)
    	local searchBox: TextBox? = nil
    	if useSearch then
    		local sBox = New("TextBox", {
    			Text = "",
    			PlaceholderText = "Search options...",
    			ClearTextOnFocus = false,
    			Font = Enum.Font.Gotham,
    			TextSize = 13,
    			TextXAlignment = Enum.TextXAlignment.Left,
    			ClipsDescendants = true,
    			Size = UDim2.new(1, 0, 0, 30),
    			LayoutOrder = 1,
    			Theme = { BackgroundColor3 = "Muted", TextColor3 = "Text", PlaceholderColor3 = "SubText" },
    			Parent = popupInner,
    		})
    		Core.Corner(sBox, 7)
    		Core.Padding(sBox, 0, 10, 0, 10)
    		Core.Stroke(sBox, "Stroke", 1, 0.2)
    		searchBox = sBox
    	end

    	local scroll = New("ScrollingFrame", {
    		Size = UDim2.new(1, 0, 1, if useSearch then -36 else 0),
    		BackgroundTransparency = 1,
    		ScrollBarThickness = 3,
    		ScrollBarImageTransparency = 0.22,
    		CanvasSize = UDim2.new(),
    		AutomaticCanvasSize = Enum.AutomaticSize.Y,
    		LayoutOrder = 2,
    		Theme = { ScrollBarImageColor3 = "Accent" },
    		Parent = popupInner,
    	})
    	Core.List(scroll, 4)
    	Core.Padding(scroll, 2, 4, 2, 2)

    	local isOpen = false
    	local flippedUp = false
    	local openGen = 0
    	local optionRows: { { Name: string, Button: TextButton, Refresh: () -> () } } = {}
    	local popupHeight = 136
    	local currentTargetW = 240
    	local currentTargetH = 136
    	local popupRestPos = UDim2.fromOffset(0, 0)

    	local function ComputeHeight(visibleCount: number): number
    		local rowsH = math.min(visibleCount, 6) * 32 + math.max(0, math.min(visibleCount, 6) - 1) * 4 + 8
    		local extra = if useSearch then 52 else 18
    		return math.clamp(rowsH + extra, 56, 260)
    	end

    	local function PositionPopup(applySizeNow: boolean?)
    		local scale = if type(sectionCtx.GetScale) == "function" then sectionCtx.GetScale() else 1
    		popupScale.Scale = scale
    		local absPos = trigger.AbsolutePosition
    		local absSize = trigger.AbsoluteSize
    		local layerPos = popupLayer.AbsolutePosition
    		local layerSize = popupLayer.AbsoluteSize
    		local w = math.max(160, math.round(absSize.X / scale))
    		local gap = math.round(6 * scale)

    		local spaceBelow = (layerSize.Y - 12) - ((absPos.Y + absSize.Y) - layerPos.Y + gap)
    		local spaceAbove = (absPos.Y - layerPos.Y) - gap - 12
    		local maxBelow = math.max(MIN_COLLAPSED_H, math.floor(spaceBelow / scale))
    		local maxAbove = math.max(MIN_COLLAPSED_H, math.floor(spaceAbove / scale))

    		flippedUp = (popupHeight > maxBelow) and (maxAbove > maxBelow)
    		local maxAvail = if flippedUp then maxAbove else maxBelow
    		local targetH = math.clamp(popupHeight, MIN_COLLAPSED_H, math.max(MIN_COLLAPSED_H, maxAvail))

    		currentTargetW = w
    		currentTargetH = targetH
    		popupInner.Size = UDim2.new(1, 0, 0, targetH)

    		local relX = absPos.X - layerPos.X
    		if flippedUp then
    			popupFrame.AnchorPoint = Vector2.new(0, 1)
    			local relBottomY = (absPos.Y - layerPos.Y) - gap
    			popupRestPos = UDim2.fromOffset(math.round(relX), math.round(relBottomY))
    		else
    			popupFrame.AnchorPoint = Vector2.new(0, 0)
    			local relTopY = (absPos.Y + absSize.Y) - layerPos.Y + gap
    			popupRestPos = UDim2.fromOffset(math.round(relX), math.round(relTopY))
    		end
    		popupFrame.Position = popupRestPos
    		if applySizeNow then
    			popupFrame.Size = UDim2.fromOffset(w, targetH)
    		end
    	end

    	local function SetOpen(open: boolean, immediate: boolean?)
    		if open == isOpen and not immediate then
    			return
    		end
    		openGen += 1
    		local myGen = openGen
    		isOpen = open
    		state.Active = open
    		Theme:Refresh(stroke, true)
    		Theme:Refresh(trigStroke, true)
    		Animations:Cancel(popupFrame, "Size")

    		local isInstant = immediate == true or Theme.Motion.Duration <= 0
    		if open then
    			sectionCtx.CloseOtherPopups(popupFrame)
    			PositionPopup(isInstant)
    			if isInstant then
    				chevron.Rotation = 180
    				popupFrame.Size = UDim2.fromOffset(currentTargetW, currentTargetH)
    				Animations:FadeSlideIn(popupFrame, popupRestPos, 0, 0)
    			else
    				if not popupFrame.Visible then
    					popupFrame.Size = UDim2.fromOffset(currentTargetW, MIN_COLLAPSED_H)
    				else
    					-- Smoothly resume from current height if re-opened mid-close
    					popupFrame.Size = UDim2.fromOffset(currentTargetW, math.max(MIN_COLLAPSED_H, popupFrame.Size.Y.Offset))
    				end
    				Animations:Tween(chevron, { Rotation = 180 }, 0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    				Animations:Tween(
    					popupFrame,
    					{ Size = UDim2.fromOffset(currentTargetW, currentTargetH) },
    					0.18,
    					Enum.EasingStyle.Quint,
    					Enum.EasingDirection.Out
    				)
    				Animations:FadeSlideIn(popupFrame, popupRestPos, 0, 0.18, Enum.EasingStyle.Quint)
    			end
    		else
    			if isInstant then
    				chevron.Rotation = 0
    				Animations:HideImmediate(popupFrame, popupRestPos)
    				popupFrame.Size = UDim2.fromOffset(currentTargetW, MIN_COLLAPSED_H)
    			else
    				Animations:Tween(chevron, { Rotation = 0 }, 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    				Animations:Tween(
    					popupFrame,
    					{ Size = UDim2.fromOffset(currentTargetW, MIN_COLLAPSED_H) },
    					0.12,
    					Enum.EasingStyle.Quad,
    					Enum.EasingDirection.Out
    				)
    				Animations:FadeSlideOut(popupFrame, popupRestPos, 0, function()
    					if openGen ~= myGen then
    						return
    					end
    					popupFrame.Visible = false
    					popupFrame.Size = UDim2.fromOffset(currentTargetW, MIN_COLLAPSED_H)
    				end, 0.12, Enum.EasingStyle.Quad)
    			end
    		end
    	end

    	local function RebuildOptions()
    		for _, entry in optionRows do
    			entry.Button:Destroy()
    		end
    		table.clear(optionRows)

    		for idx, itemName in items do
    			local hovered = false
    			local function IsChosen(): boolean
    				if isMulti then
    					return selectedMulti[itemName] == true
    				end
    				return selectedSingle == itemName
    			end

    			local optBtn = New("TextButton", {
    				Text = "",
    				AutoButtonColor = false,
    				Size = UDim2.new(1, 0, 0, 32),
    				LayoutOrder = idx,
    				Theme = {
    					BackgroundColor3 = function(p)
    						if IsChosen() then
    							return p.AccentDark
    						elseif hovered then
    							return p.SurfaceHover
    						end
    						return p.Surface
    					end,
    				},
    				Parent = scroll,
    			})
    			Core.Corner(optBtn, 7)
    			Core.Padding(optBtn, 0, 10, 0, 10)
    			local optStroke = Core.Stroke(optBtn, function(p)
    				return if IsChosen() then p.AccentBright else p.Stroke
    			end, 1, 0.32)

    			local optLabel = Core.Text({
    				Text = itemName,
    				Font = Enum.Font.GothamMedium,
    				TextSize = 13,
    				TextTruncate = Enum.TextTruncate.AtEnd,
    				Size = UDim2.new(1, -24, 1, 0),
    				Theme = {
    					TextColor3 = function(p)
    						return if IsChosen() or hovered then p.Text else p.SubText
    					end,
    				},
    				Parent = optBtn,
    			})

    			local checkMark = Core.Icon(optBtn, "check", 16, "AccentGlow", {
    				AnchorPoint = Vector2.new(1, 0.5),
    				Position = UDim2.new(1, 0, 0.5, 0),
    				Visible = IsChosen(),
    			})

    			local function RefreshOpt()
    				checkMark.Visible = IsChosen()
    				Theme:Refresh(optBtn, true)
    				Theme:Refresh(optStroke, true)
    				Theme:Refresh(optLabel, true)
    			end

    			optBtn.MouseEnter:Connect(function()
    				hovered = true
    				RefreshOpt()
    			end)
    			optBtn.MouseLeave:Connect(function()
    				hovered = false
    				RefreshOpt()
    			end)
    			optBtn.MouseButton1Click:Connect(function()
    				local function Commit()
    					if isMulti then
    						selectedMulti[itemName] = not selectedMulti[itemName]
    						RefreshOpt()
    						valueLabel.Text = SummaryText()
    						Core.Fire(o.Callback, GetMultiList())
    					else
    						selectedSingle = itemName
    						for _, e in optionRows do
    							e.Refresh()
    						end
    						valueLabel.Text = SummaryText()
    						Core.Fire(o.Callback, selectedSingle)
    						SetOpen(false, false)
    					end
    				end

    				if o.Warning then
    					task.spawn(function()
    						Modals:Guard(o.Warning, { Name = o.Name, Action = "Select", Value = itemName }, Commit)
    					end)
    				else
    					Commit()
    				end
    			end)

    			table.insert(optionRows, { Name = itemName, Button = optBtn, Refresh = RefreshOpt })
    		end

    		popupHeight = ComputeHeight(#items)
    		if isOpen then
    			PositionPopup(true)
    		end
    	end

    	RebuildOptions()

    	if searchBox then
    		maid:Give(searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    			local q = string.lower(searchBox.Text)
    			local vis = 0
    			for _, entry in optionRows do
    				local match = q == "" or string.find(string.lower(entry.Name), q, 1, true) ~= nil
    				entry.Button.Visible = match
    				if match then
    					vis += 1
    				end
    			end
    			popupHeight = ComputeHeight(vis)
    			if isOpen then
    				PositionPopup(false)
    				Animations:Tween(
    					popupFrame,
    					{ Size = UDim2.fromOffset(currentTargetW, currentTargetH) },
    					0.12,
    					Enum.EasingStyle.Quint,
    					Enum.EasingDirection.Out
    				)
    			end
    		end))
    	end

    	sectionCtx.RegisterPopup(popupFrame, function(immediate: boolean?)
    		SetOpen(false, immediate)
    	end)
    	maid:Give(function()
    		sectionCtx.UnregisterPopup(popupFrame)
    	end)

    	maid:Give(UIS.InputBegan:Connect(function(input)
    		if not isOpen or not Core.IsPointer(input) then
    			return
    		end
    		local pos = input.Position
    		local function Inside(obj: GuiObject): boolean
    			local p, s = obj.AbsolutePosition, obj.AbsoluteSize
    			return pos.X >= p.X and pos.X <= p.X + s.X and pos.Y >= p.Y and pos.Y <= p.Y + s.Y
    		end
    		if not Inside(popupFrame) and not Inside(trigger) then
    			SetOpen(false, false)
    		end
    	end))

    	local api, isBlocked
    	maid:Give(trigger.MouseButton1Click:Connect(function()
    		if isBlocked() then return end
    		SetOpen(not isOpen, false)
    	end))

    	local function SetValue(val: any, silent: boolean?)
    		if isMulti then
    			table.clear(selectedMulti)
    			if type(val) == "table" then
    				for _, v in val do
    					selectedMulti[tostring(v)] = true
    				end
    			end
    			for _, e in optionRows do
    				e.Refresh()
    			end
    			valueLabel.Text = SummaryText()
    			if not silent then
    				Core.Fire(o.Callback, GetMultiList())
    			end
    		else
    			selectedSingle = if val ~= nil then tostring(val) else nil
    			for _, e in optionRows do
    				e.Refresh()
    			end
    			valueLabel.Text = SummaryText()
    			if not silent then
    				Core.Fire(o.Callback, selectedSingle)
    			end
    		end
    	end

    	api, isBlocked = Base.FinalizeControl(sectionCtx, row, titleLabel, o, maid, {
    		Get = function(_): any
    			return if isMulti then GetMultiList() else selectedSingle
    		end,
    		Set = function(_, val: any, silent: boolean?)
    			SetValue(val, silent)
    		end,
    		Refresh = function(_, newOptions: { string }, keepSelection: boolean?)
    			items = {}
    			local validSet: { [string]: boolean } = {}
    			for _, v in newOptions do
    				local str = tostring(v)
    				table.insert(items, str)
    				validSet[str] = true
    			end
    			if not keepSelection then
    				selectedSingle = nil
    				table.clear(selectedMulti)
    			else
    				if selectedSingle and not validSet[selectedSingle] then
    					selectedSingle = nil
    				end
    				for k in table.clone(selectedMulti) do
    					if not validSet[k] then
    						selectedMulti[k] = nil
    					end
    				end
    			end
    			RebuildOptions()
    			valueLabel.Text = SummaryText()
    		end,
    	}, {
    		Get = function()
    			return if isMulti then GetMultiList() else selectedSingle
    		end,
    		Set = function(v)
    			SetValue(v, false)
    		end,
    		OnLockChanged = function(isLocked)
    			if isLocked then
    				SetOpen(false, true)
    			end
    		end,
    	})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- Checklist (18x18 checkboxes, 30px items, 13px font)
    ----------------------------------------------------------------------------------------------------

    function Selection.CreateChecklist(sectionCtx: any, options: { [string]: any })
    	local o = options or {}
    	local maid = Core.Maid.new()
    	local items: { string } = {}
    	for _, v in (o.Options or {}) do
    		table.insert(items, tostring(v))
    	end

    	local selected: { [string]: boolean } = {}
    	local initVal = o.Default or o.CurrentValue
    	if type(initVal) == "table" then
    		for _, v in initVal do
    			selected[tostring(v)] = true
    		end
    	end

    	local function GetList(): { string }
    		local list = {}
    		for _, name in items do
    			if selected[name] then
    				table.insert(list, name)
    			end
    		end
    		return list
    	end

    	local row, _stroke, _state = Base.CreateRow(sectionCtx, nil, { Interactive = false, AutoY = true })
    	local pad = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		Parent = row,
    	})
    	Core.Padding(pad, 9, 12, 10, 13)
    	Core.List(pad, 7)

    	local titleLabel = Core.Text({
    		Text = tostring(o.Name or "Checklist"),
    		Font = Enum.Font.GothamMedium,
    		TextSize = 13,
    		Size = UDim2.new(1, 0, 0, 17),
    		LayoutOrder = 1,
    		Theme = { TextColor3 = "SubText" },
    		Parent = pad,
    	})

    	local listHolder = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 0),
    		AutomaticSize = Enum.AutomaticSize.Y,
    		BackgroundTransparency = 1,
    		LayoutOrder = 2,
    		Parent = pad,
    	})
    	Core.List(listHolder, 5)

    	local api, isBlocked
    	local refreshers: { () -> () } = {}

    	for idx, itemName in items do
    		local hovered = false
    		local itemBtn = New("TextButton", {
    			Text = "",
    			AutoButtonColor = false,
    			Size = UDim2.new(1, 0, 0, 30),
    			LayoutOrder = idx,
    			Theme = {
    				BackgroundColor3 = function(p)
    					return if hovered then p.SurfaceHover else p.Background
    				end,
    			},
    			Parent = listHolder,
    		})
    		Core.Corner(itemBtn, 7)
    		Core.Padding(itemBtn, 0, 10, 0, 10)

    		local box = New("Frame", {
    			AnchorPoint = Vector2.new(0, 0.5),
    			Position = UDim2.new(0, 0, 0.5, 0),
    			Size = UDim2.fromOffset(20, 20),
    			Theme = {
    				BackgroundColor3 = function(p)
    					return if selected[itemName] then p.Accent else p.Muted
    				end,
    			},
    			Parent = itemBtn,
    		})
    		Core.Corner(box, 5)
    		local boxStroke = Core.Stroke(box, function(p)
    			return if selected[itemName] then p.AccentBright else p.Stroke
    		end, 1, 0.2)

    		local check = Core.Icon(box, "check", 16, "AccentText", { Visible = selected[itemName] == true })

    		local lbl = Core.Text({
    			Text = itemName,
    			Font = Enum.Font.GothamMedium,
    			TextSize = 13,
    			TextTruncate = Enum.TextTruncate.AtEnd,
    			Position = UDim2.fromOffset(28, 0),
    			Size = UDim2.new(1, -28, 1, 0),
    			Theme = {
    				TextColor3 = function(p)
    					return if selected[itemName] or hovered then p.Text else p.SubText
    				end,
    			},
    			Parent = itemBtn,
    		})

    		local function RefreshItem()
    			check.Visible = selected[itemName] == true
    			Theme:Refresh(itemBtn, true)
    			Theme:Refresh(box, true)
    			Theme:Refresh(boxStroke, true)
    			Theme:Refresh(lbl, true)
    		end
    		table.insert(refreshers, RefreshItem)

    		maid:Give(itemBtn.MouseEnter:Connect(function()
    			hovered = true
    			RefreshItem()
    		end))
    		maid:Give(itemBtn.MouseLeave:Connect(function()
    			hovered = false
    			RefreshItem()
    		end))
    		maid:Give(itemBtn.MouseButton1Click:Connect(function()
    			if isBlocked() then return end
    			selected[itemName] = not selected[itemName]
    			RefreshItem()
    			Core.Fire(o.Callback, GetList())
    		end))
    	end

    	local function SetValue(list: any, silent: boolean?)
    		table.clear(selected)
    		if type(list) == "table" then
    			for _, v in list do
    				selected[tostring(v)] = true
    			end
    		end
    		for _, fn in refreshers do
    			fn()
    		end
    		if not silent then
    			Core.Fire(o.Callback, GetList())
    		end
    	end

    	api, isBlocked = Base.FinalizeControl(sectionCtx, row, titleLabel, o, maid, {
    		Get = function(_): { string }
    			return GetList()
    		end,
    		Set = function(_, list: { string }, silent: boolean?)
    			SetValue(list, silent)
    		end,
    	}, {
    		Get = GetList,
    		Set = function(v) SetValue(v, false) end,
    	})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- Keybind (40px row, 14px title, 86x26 pill, excludes triggering LMB click)
    ----------------------------------------------------------------------------------------------------

    function Selection.CreateKeybind(sectionCtx: any, options: { [string]: any })
    	local o = options or {}
    	local maid = Core.Maid.new()
    	local currentKey: (Enum.KeyCode | Enum.UserInputType)? = Core.ToKey(o.Default or o.CurrentKeybind)
    	local listening = false
    	local armed = false
    	local mode = if string.lower(tostring(o.Mode or "Toggle")) == "hold" then "Hold" else "Toggle"
    	local bindActive = false
    	local hudId = "kb_" .. Core.RandomId(8)

    	local row, stroke, state = Base.CreateRow(sectionCtx, 40)
    	local pad = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		Parent = row,
    	})
    	Core.Padding(pad, 0, 12, 0, 13)

    	local titleLabel = Core.Text({
    		Text = tostring(o.Name or "Keybind"),
    		Font = Enum.Font.GothamMedium,
    		TextSize = 14,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(1, -100, 1, 0),
    		Parent = pad,
    	})

    	local pill = New("TextButton", {
    		Text = Core.KeyLabel(currentKey),
    		Font = Enum.Font.GothamMedium,
    		TextSize = 12,
    		AutoButtonColor = false,
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, 0, 0.5, 0),
    		Size = UDim2.fromOffset(86, 26),
    		ZIndex = 4,
    		Theme = {
    			BackgroundColor3 = function(p)
    				return if listening then p.AccentDark else p.Background
    			end,
    			TextColor3 = function(p)
    				return if listening then p.AccentGlow else p.Text
    			end,
    		},
    		Parent = pad,
    	})
    	Core.Corner(pill, 6)
    	local pillStroke = Core.Stroke(pill, function(p)
    		return if listening then p.AccentBright else p.Stroke
    	end, 1, 0.2)

    	Base.BindHover(maid, pill, row, stroke, state)

    	local function SyncHudBind()
    		if o.Hud == false then
    			return
    		end
    		Hud.UpdateKeybind(hudId, {
    			Name = tostring(titleLabel.Text or o.Name or "Keybind"),
    			Key = Core.KeyLabel(currentKey),
    			Mode = mode,
    			Active = bindActive,
    		})
    	end

    	if o.Hud ~= false then
    		Hud.RegisterKeybind(hudId, {
    			Name = tostring(o.Name or "Keybind"),
    			Key = Core.KeyLabel(currentKey),
    			Mode = mode,
    			Active = false,
    		})
    		maid:Give(function()
    			Hud.UnregisterKeybind(hudId)
    		end)
    		maid:Give(titleLabel:GetPropertyChangedSignal("Text"):Connect(SyncHudBind))
    	end

    	local function RefreshPill()
    		pill.Text = if listening then "..." else Core.KeyLabel(currentKey)
    		state.Active = listening
    		Theme:Refresh(pill, true)
    		Theme:Refresh(pillStroke, true)
    		Theme:Refresh(stroke, true)
    	end

    	local function SetKey(newKey: any, silent: boolean?)
    		currentKey = Core.ToKey(newKey)
    		listening = false
    		armed = false
    		bindActive = false
    		RefreshPill()
    		SyncHudBind()
    		if not silent then
    			Core.Fire(o.ChangedCallback, currentKey)
    		end
    	end

    	local api, isBlocked
    	maid:Give(pill.MouseButton1Click:Connect(function()
    		if isBlocked() then return end
    		listening = true
    		armed = false
    		RefreshPill()
    		task.defer(function()
    			if listening then
    				armed = true
    			end
    		end)
    	end))

    	maid:Give(UIS.InputBegan:Connect(function(input, gameProcessed)
    		if Core.IsUnloading or isBlocked() then
    			return
    		end

    		if listening then
    			if not armed then
    				return
    			end
    			if input.UserInputType == Enum.UserInputType.Keyboard then
    				if input.KeyCode == Enum.KeyCode.Escape then
    					listening = false
    					armed = false
    					RefreshPill()
    				elseif input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Delete then
    					SetKey(nil, false)
    				elseif input.KeyCode ~= Enum.KeyCode.Unknown then
    					SetKey(input.KeyCode, false)
    				end
    			elseif input.UserInputType == Enum.UserInputType.MouseButton2
    				or input.UserInputType == Enum.UserInputType.MouseButton3 then
    				SetKey(input.UserInputType, false)
    			elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
    				local pos = input.Position
    				local p, s = pill.AbsolutePosition, pill.AbsoluteSize
    				local onPill = pos.X >= p.X and pos.X <= p.X + s.X and pos.Y >= p.Y and pos.Y <= p.Y + s.Y
    				if not onPill then
    					listening = false
    					armed = false
    					RefreshPill()
    				end
    			end
    			return
    		end

    		if gameProcessed or not currentKey then
    			return
    		end
    		local matched = (currentKey.EnumType == Enum.KeyCode and input.KeyCode == currentKey)
    			or (currentKey.EnumType == Enum.UserInputType and input.UserInputType == currentKey)
    		if matched then
    			if mode == "Hold" then
    				bindActive = true
    				SyncHudBind()
    			else
    				bindActive = not bindActive
    				SyncHudBind()
    			end
    			Core.Fire(o.Callback, currentKey)
    		end
    	end))

    	maid:Give(UIS.InputEnded:Connect(function(input)
    		if Core.IsUnloading or mode ~= "Hold" or not bindActive or not currentKey then
    			return
    		end
    		local matched = (currentKey.EnumType == Enum.KeyCode and input.KeyCode == currentKey)
    			or (currentKey.EnumType == Enum.UserInputType and input.UserInputType == currentKey)
    		if matched then
    			bindActive = false
    			SyncHudBind()
    		end
    	end))

    	api, isBlocked = Base.FinalizeControl(sectionCtx, row, titleLabel, o, maid, {
    		Get = function(_): (Enum.KeyCode | Enum.UserInputType)?
    			return currentKey
    		end,
    		Set = function(_, newKey: any, silent: boolean?)
    			SetKey(newKey, silent)
    		end,
    	}, {
    		Get = function() return currentKey end,
    		Set = function(v) SetKey(v, false) end,
    	})
    	return api
    end

    ----------------------------------------------------------------------------------------------------
    -- ColorPicker (40px row, 14px title, 30x22 swatch)
    ----------------------------------------------------------------------------------------------------

    function Selection.CreateColorPicker(sectionCtx: any, options: { [string]: any })
    	local o = options or {}
    	local maid = Core.Maid.new()
    	local color = Core.ToColor(o.Default or o.CurrentValue, Theme.Current.Accent)
    	local rainbow = o.Rainbow == true
    	local modalOpen = false
    	local activeShell: any = nil

    	local row, stroke, state = Base.CreateRow(sectionCtx, 40)
    	local pad = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		Parent = row,
    	})
    	Core.Padding(pad, 0, 12, 0, 13)

    	local titleLabel = Core.Text({
    		Text = tostring(o.Name or "Color"),
    		Font = Enum.Font.GothamMedium,
    		TextSize = 14,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(1, -116, 1, 0),
    		Parent = pad,
    	})

    	local hexLabel = Core.Text({
    		Text = Core.ColorToHex(color),
    		Font = Enum.Font.Code,
    		TextSize = 12,
    		TextXAlignment = Enum.TextXAlignment.Right,
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, -38, 0.5, 0),
    		Size = UDim2.fromOffset(68, 20),
    		Theme = { TextColor3 = "SubText" },
    		Parent = pad,
    	})

    	local swatch = New("Frame", {
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, 0, 0.5, 0),
    		Size = UDim2.fromOffset(30, 22),
    		BackgroundColor3 = color,
    		Parent = pad,
    	})
    	Core.Corner(swatch, 6)
    	Core.Stroke(swatch, "Stroke", 1, 0.15)

    	local hit = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		BackgroundTransparency = 1,
    		Size = UDim2.fromScale(1, 1),
    		ZIndex = 4,
    		Parent = row,
    	})
    	Base.BindHover(maid, hit, row, stroke, state)

    	local function ApplyColor(newColor: Color3, silent: boolean?)
    		color = newColor
    		swatch.BackgroundColor3 = color
    		hexLabel.Text = Core.ColorToHex(color)
    		if not silent then
    			Core.Fire(o.Callback, color)
    		end
    	end

    	-- Register ColorPicker modal in popup registry so hiding/minimizing main window closes it too!
    	local modalToken = New("Folder", { Name = "CPToken" })
    	maid:Give(modalToken)
    	sectionCtx.RegisterPopup(modalToken, function(immediate: boolean?)
    		if activeShell then
    			if immediate and activeShell.DestroyImmediate then
    				activeShell:DestroyImmediate()
    			else
    				activeShell:Close()
    			end
    			activeShell = nil
    			modalOpen = false
    		end
    	end)
    	maid:Give(function()
    		sectionCtx.UnregisterPopup(modalToken)
    	end)

    	maid:Give(RunService.RenderStepped:Connect(function(dt)
    		if rainbow and not modalOpen then
    			local h, s, v = color:ToHSV()
    			h = (h + dt * 0.18) % 1
    			ApplyColor(Color3.fromHSV(h, math.max(s, 0.75), math.max(v, 0.85)), false)
    		end
    	end))

    	local api, isBlocked
    	maid:Give(hit.MouseButton1Click:Connect(function()
    		if isBlocked() or modalOpen then return end
    		modalOpen = true
    		local shell = Modals:OpenColorPicker({
    			Title = tostring(o.Name or "Color Picker"),
    			Color = color,
    			Rainbow = rainbow,
    			OnChange = function(c: Color3, isRb: boolean)
    				rainbow = isRb
    				ApplyColor(c, false)
    			end,
    			OnApply = function(c: Color3, isRb: boolean)
    				rainbow = isRb
    				ApplyColor(c, false)
    			end,
    		})
    		activeShell = shell
    		shell.Maid:Give(function()
    			modalOpen = false
    			if activeShell == shell then
    				activeShell = nil
    			end
    		end)
    	end))

    	api, isBlocked = Base.FinalizeControl(sectionCtx, row, titleLabel, o, maid, {
    		Get = function(_): Color3
    			return color
    		end,
    		Set = function(_, newColor: any, silent: boolean?)
    			ApplyColor(Core.ToColor(newColor, color), silent)
    		end,
    		SetRainbow = function(_, stateRb: boolean)
    			rainbow = stateRb == true
    		end,
    	}, {
    		Get = function() return color end,
    		Set = function(v) ApplyColor(Core.ToColor(v, color), false) end,
    	})
    	return api
    end

    return Selection
  end

  -- ============================================================================
  -- Module: src/Window
  -- ============================================================================
  __vlth_modules["src/Window"] = function(...)
    -- Veylith (VLTH) :: Main Window, Equal-Height Floating Sidebar, 2-Column Bento Grid & Settings Tab
    -- * PC-first readable scale (780x530 window + 64px sidebar, UISizeConstraint + viewport auto-fit)
    -- * Animated ruby crystal emblem & subtle living crystal gradients
    -- * Exact parent-relative tooltips with 1.15s hover delay (immune to GuiInset!)
    -- * Instant clean popup/modal dismissal on Hide/Minimize/Unload

    local Import = ...
    local Core = Import("src/Core")
    local Theme = Core.Theme
    local Animations = Core.Animations
    local Assets = Import("src/Assets")
    local Config = Import("src/Config")
    local Hud = Import("src/Hud")
    local Notifications = Import("src/Notifications")
    local Modals = Import("src/Modals")
    local Inputs = Import("src/Components/Inputs")
    local Selection = Import("src/Components/Selection")
    local Display = Import("src/Components/Display")

    local New = Core.New
    local UIS = Core.UIS
    local Players = Core.Players
    local TextService = game:GetService("TextService")

    local WindowModule: { [string]: any } = {}
    local activeWindows: { [() -> ()]: () -> any } = {}

    ----------------------------------------------------------------------------------------------------
    -- Window Constructor
    ----------------------------------------------------------------------------------------------------

    function WindowModule.Create(
    	options: { [string]: any },
    	onUnloadLibrary: ((string?) -> ())?,
    	unloadHooks: {
    		GetEffect: () -> string,
    		SetEffect: (string) -> (),
    		ListEffects: () -> { string },
    		IsUnloading: () -> boolean,
    	}?
    )
    	local o = options or {}
    	local maid = Core.Maid.new()
    	local gui = maid:Give(Core.CreateScreenGui(140))

    	if type(o.AssetBaseUrl) == "string" and o.AssetBaseUrl ~= "" then
    		Assets:SetBaseUrl(o.AssetBaseUrl)
    	end
    	if o.UnloadEffect ~= nil and unloadHooks then
    		unloadHooks.SetEffect(tostring(o.UnloadEffect))
    	end
    	Hud.SetDefaultTitle(tostring(o.Title or o.Name or "Veylith"))

    	local COMPACT_SIDEBAR_W = 70
    	local EXPANDED_SIDEBAR_W = 164
    	local BASE_GAP_W = 12
    	local MIN_MAIN_WIDTH = 420
    	local MIN_HEIGHT = 400
    	local sidebarVisible = o.SidebarVisible ~= false
    	local sidebarExpanded = o.SidebarExpanded == true
    	local baseMainWidth = math.max(MIN_MAIN_WIDTH, tonumber(o.Width) or 780)
    	local baseHeight = math.max(MIN_HEIGHT, tonumber(o.Height) or 560)
    	local currentScale = math.clamp(tonumber(o.Scale) or 1, 0.75, 1.25)

    	local function ActiveSidebarWidth(): number
    		if not sidebarVisible then
    			return 0
    		end
    		return if sidebarExpanded then EXPANDED_SIDEBAR_W else COMPACT_SIDEBAR_W
    	end

    	local function ActiveGapWidth(): number
    		return if sidebarVisible then BASE_GAP_W else 0
    	end

    	local function ComputeColCount(mainW: number): number
    		local availWidth = mainW - 36
    		if availWidth < 560 then
    			return 1
    		elseif availWidth < 840 then
    			return 2
    		elseif availWidth < 1120 then
    			return 3
    		end
    		return 4
    	end

    	local visible = true
    	local minimized = false
    	local introActive = false
    	local toggleKey: (Enum.KeyCode | Enum.UserInputType)? = Core.ToKey(o.ToggleKey or "RightShift")
    	local destroyed = false
    	local restPosition = UDim2.fromScale(0.5, 0.5)
    	-- Positioned safely below Roblox's 58px TopBar so the Restore pill is always visible
    	local restoreRestPos = UDim2.new(0.5, 0, 0, 68)

    	local function IsWindowLocked(): boolean
    		return destroyed or Core.IsUnloading == true or (unloadHooks ~= nil and unloadHooks.IsUnloading())
    	end

    	-- Native Roblox Cursor Unlock (Modal = true frees Shift-Lock / First-Person mouse while menu is open!)
    	local unlockCursorEnabled = o.UnlockCursor ~= false
    	local unlockCursorHooks: { (boolean) -> () } = {}
    	local savedMouseIcon: boolean? = nil
    	local cursorModal = New("TextButton", {
    		Name = "CursorUnlockModal",
    		Text = "",
    		AutoButtonColor = false,
    		Modal = true,
    		Active = false,
    		Visible = false,
    		BackgroundTransparency = 1,
    		Size = UDim2.fromOffset(0, 0),
    		ZIndex = 0,
    		Parent = gui,
    	})

    	local function SyncCursorUnlock()
    		local shouldUnlock = unlockCursorEnabled and visible and (not minimized) and (not introActive) and (not IsWindowLocked())
    		if cursorModal.Parent then
    			cursorModal.Visible = shouldUnlock
    		end
    		if shouldUnlock then
    			if savedMouseIcon == nil then
    				local okGet, curIcon = pcall(function()
    					return UIS.MouseIconEnabled
    				end)
    				if okGet and type(curIcon) == "boolean" then
    					savedMouseIcon = curIcon
    				end
    			end
    			pcall(function()
    				if not UIS.MouseIconEnabled then
    					UIS.MouseIconEnabled = true
    				end
    			end)
    		else
    			if savedMouseIcon ~= nil then
    				local prevIcon = savedMouseIcon
    				savedMouseIcon = nil
    				pcall(function()
    					UIS.MouseIconEnabled = prevIcon
    				end)
    			end
    		end
    	end
    	maid:Give(function()
    		if cursorModal.Parent then
    			cursorModal.Visible = false
    		end
    		if savedMouseIcon ~= nil then
    			local prevIcon = savedMouseIcon
    			savedMouseIcon = nil
    			pcall(function()
    				UIS.MouseIconEnabled = prevIcon
    			end)
    		end
    	end)

    	local function SetUnlockCursorInternal(enabled: boolean)
    		unlockCursorEnabled = enabled == true
    		SyncCursorUnlock()
    		for _, hook in unlockCursorHooks do
    			hook(unlockCursorEnabled)
    		end
    	end

    	-- Private registries inside this Window closure
    	local popups: { [Instance]: (boolean?) -> () } = {}
    	local tabs: { any } = {}
    	local selectedTab: any = nil

    	-- Crystal Reveal Light (CRL) :: cursor-reactive border + glass surface spotlight manager
    	local revealManager = Core.CreateRevealManager({
    		IsActive = function(): boolean
    			return visible and not minimized and not introActive and not IsWindowLocked()
    		end,
    		GetScale = function(): number
    			return currentScale
    		end,
    		Radius = 110,
    		Enabled = o.RevealLight ~= false,
    		Maid = maid,
    	})

    	local function CloseAllPopups(except: Instance?, immediate: boolean?)
    		for inst, closeFn in table.clone(popups) do
    			if inst ~= except then
    				closeFn(immediate)
    			end
    		end
    	end

    	-- Top-level Popup Layer (dropdowns float cleanly above all cards)
    	local popupLayer = New("Frame", {
    		Name = "PopupLayer",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ZIndex = 70,
    		Parent = gui,
    	})

    	-- Dedicated full-screen Tooltip Layer so parent-relative coordinates automatically cancel GuiInset!
    	local tooltipLayer = New("Frame", {
    		Name = "TooltipLayer",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ZIndex = 90,
    		Parent = gui,
    	})

    	------------------------------------------------------------------------------------------------
    	-- Crisp Parent-Relative Hover Tooltip (1.15s on Sidebar Tabs, 0.55s on Controls, UIScale-aware!)
    	------------------------------------------------------------------------------------------------

    	local tooltipOwner: GuiObject? = nil
    	local tooltipTimer: thread? = nil

    	local tooltipCard = New("Frame", {
    		Name = "Tooltip",
    		Visible = false,
    		AnchorPoint = Vector2.new(0, 0.5),
    		Size = UDim2.fromOffset(80, 28),
    		AutomaticSize = Enum.AutomaticSize.None,
    		BackgroundTransparency = 0.02,
    		ZIndex = 91,
    		Theme = { BackgroundColor3 = "Elevated" },
    		Parent = tooltipLayer,
    	})
    	Core.Corner(tooltipCard, 8)
    	local tooltipScale = New("UIScale", {
    		Scale = currentScale,
    		Parent = tooltipCard,
    	})
    	local tooltipStroke = Core.Stroke(tooltipCard, "Accent", 1, 0.22)
    	local tooltipLabel = Core.Text({
    		Text = "",
    		Font = Enum.Font.GothamMedium,
    		TextSize = 12,
    		TextWrapped = false,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		TextYAlignment = Enum.TextYAlignment.Center,
    		AutomaticSize = Enum.AutomaticSize.None,
    		Position = UDim2.fromOffset(0, 0),
    		Size = UDim2.fromScale(1, 1),
    		Parent = tooltipCard,
    	})

    	local function CancelTooltipTimer()
    		if tooltipTimer then
    			pcall(task.cancel, tooltipTimer)
    			tooltipTimer = nil
    		end
    	end
    	maid:Give(CancelTooltipTimer)

    	local function HideTooltip(forOwner: GuiObject?)
    		if forOwner and tooltipOwner ~= forOwner then
    			return
    		end
    		CancelTooltipTimer()
    		tooltipOwner = nil
    		if not tooltipCard.Visible then
    			return
    		end
    		Animations:Tween(tooltipCard, { BackgroundTransparency = 1 }, 0.09, Enum.EasingStyle.Quad)
    		Animations:Tween(tooltipLabel, { TextTransparency = 1 }, 0.09, Enum.EasingStyle.Quad)
    		local tw = Animations:Tween(tooltipStroke, { Transparency = 1 }, 0.09, Enum.EasingStyle.Quad)
    		if tw then
    			tw.Completed:Once(function(state)
    				if state == Enum.PlaybackState.Completed and tooltipOwner == nil then
    					tooltipCard.Visible = false
    				end
    			end)
    		else
    			tooltipCard.Visible = false
    		end
    	end

    	local function ScheduleTooltip(target: GuiObject, text: string, delaySec: number?, controlMode: boolean?)
    		if not visible or minimized or destroyed then
    			return
    		end
    		-- Never show sidebar tab tooltips while Expanded Sidebar is active (tab names are already visible!)
    		if not controlMode and sidebarExpanded then
    			HideTooltip(nil)
    			return
    		end
    		CancelTooltipTimer()
    		tooltipOwner = target
    		tooltipTimer = task.delay(delaySec or 1.15, function()
    			tooltipTimer = nil
    			if tooltipOwner ~= target or not visible or minimized or destroyed or not target.Parent then
    				return
    			end
    			if not controlMode and sidebarExpanded then
    				HideTooltip(nil)
    				return
    			end

    			tooltipLabel.Text = text
    			tooltipScale.Scale = currentScale

    			local tipW: number
    			local tipH: number
    			if controlMode then
    				local bounds = TextService:GetTextSize(text, 12, Enum.Font.GothamMedium, Vector2.new(224, 140))
    				tipW = math.clamp(math.ceil(bounds.X) + 22, 48, 248)
    				tipH = math.max(28, math.ceil(bounds.Y) + 12)
    				tooltipLabel.TextWrapped = true
    				tooltipLabel.TextXAlignment = if bounds.Y <= 16 then Enum.TextXAlignment.Center else Enum.TextXAlignment.Left
    				tooltipLabel.TextYAlignment = Enum.TextYAlignment.Center
    				tooltipLabel.Position = UDim2.fromOffset(10, 0)
    				tooltipLabel.Size = UDim2.new(1, -20, 1, 0)
    			else
    				-- Compact single-line sidebar tab pill: fixed 28px height, exact textBounds.X + 20 width
    				local bounds = TextService:GetTextSize(text, 12, Enum.Font.GothamMedium, Vector2.new(420, 28))
    				tipW = math.max(36, math.ceil(bounds.X) + 20)
    				tipH = 28
    				tooltipLabel.TextWrapped = false
    				tooltipLabel.TextXAlignment = Enum.TextXAlignment.Center
    				tooltipLabel.TextYAlignment = Enum.TextYAlignment.Center
    				tooltipLabel.Position = UDim2.fromOffset(0, 0)
    				tooltipLabel.Size = UDim2.fromScale(1, 1)
    			end
    			tooltipCard.Size = UDim2.fromOffset(tipW, tipH)

    			local layerPos = tooltipLayer.AbsolutePosition
    			local layerSize = tooltipLayer.AbsoluteSize
    			if controlMode then
    				-- Control tooltip: appears cleanly above/below cursor or control, clamped inside viewport!
    				local mouseLoc = UIS:GetMouseLocation()
    				local rawX = mouseLoc.X - layerPos.X + math.round(14 * currentScale)
    				local rawY = mouseLoc.Y - layerPos.Y - math.round(18 * currentScale)
    				local scaledW = tipW * currentScale
    				local scaledH = tipH * currentScale
    				if rawX + scaledW > layerSize.X - 12 then
    					rawX = math.max(12, (mouseLoc.X - layerPos.X) - scaledW - math.round(12 * currentScale))
    				end
    				if rawY - scaledH * 0.5 < 12 then
    					rawY = mouseLoc.Y - layerPos.Y + math.round(22 * currentScale)
    				elseif rawY + scaledH * 0.5 > layerSize.Y - 12 then
    					rawY = math.max(12 + scaledH * 0.5, layerSize.Y - 12 - scaledH * 0.5)
    				end
    				tooltipCard.AnchorPoint = Vector2.new(0, 0.5)
    				tooltipCard.Position = UDim2.fromOffset(math.round(rawX), math.round(rawY))
    			else
    				-- Sidebar tab tooltip: strict parent-relative right alignment (immune to GuiInset & UIScale!)
    				tooltipCard.AnchorPoint = Vector2.new(0, 0.5)
    				local x = (target.AbsolutePosition.X + target.AbsoluteSize.X) - layerPos.X + math.round(12 * currentScale)
    				local y = (target.AbsolutePosition.Y + target.AbsoluteSize.Y * 0.5) - layerPos.Y
    				tooltipCard.Position = UDim2.fromOffset(math.round(x), math.round(y))
    			end

    			tooltipCard.Visible = true
    			tooltipCard.BackgroundTransparency = 1
    			tooltipLabel.TextTransparency = 1
    			tooltipStroke.Transparency = 1
    			Animations:Tween(tooltipCard, { BackgroundTransparency = 0.02 }, 0.14, Enum.EasingStyle.Quint)
    			Animations:Tween(tooltipLabel, { TextTransparency = 0 }, 0.14, Enum.EasingStyle.Quint)
    			Animations:Tween(tooltipStroke, { Transparency = 0.22 }, 0.14, Enum.EasingStyle.Quint)
    		end)
    	end

    	------------------------------------------------------------------------------------------------
    	-- Root Invisible Wrapper (Responsive + Corner-Resizable + Adaptive 1-4 Cols + UIScale 75%-125%)
    	------------------------------------------------------------------------------------------------

    	local function ComputeMaxBounds(): (number, number, number, number)
    		local view = gui.AbsoluteSize
    		local scale = math.max(0.5, currentScale)
    		local sideW = ActiveSidebarWidth()
    		local gapW = ActiveGapWidth()
    		local availW = if view.X > 100 then math.floor((view.X - 48) / scale) else (sideW + gapW + baseMainWidth)
    		local availH = if view.Y > 100 then math.floor((view.Y - 64) / scale) else baseHeight
    		local maxMainW = math.max(380, availW - sideW - gapW)
    		local minMainW = math.min(MIN_MAIN_WIDTH, maxMainW)
    		local maxH = math.max(360, availH)
    		local minH = math.min(MIN_HEIGHT, maxH)
    		return minMainW, maxMainW, minH, maxH
    	end

    	local function ComputeWrapperDims(): (number, number, number)
    		local minMainW, maxMainW, minH, maxH = ComputeMaxBounds()
    		local mainW = math.clamp(baseMainWidth, minMainW, maxMainW)
    		local h = math.clamp(baseHeight, minH, maxH)
    		return ActiveSidebarWidth() + ActiveGapWidth() + mainW, mainW, h
    	end

    	local initTotalW, initMainW, initH = ComputeWrapperDims()
    	local currentColCount = ComputeColCount(initMainW)

    	local wrapper = New("Frame", {
    		Name = "Wrapper",
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = restPosition,
    		Size = UDim2.fromOffset(initTotalW, initH),
    		BackgroundTransparency = 1,
    		ClipsDescendants = false,
    		ZIndex = 10,
    		Parent = gui,
    	})
    	local uiScale = New("UIScale", {
    		Scale = currentScale,
    		Parent = wrapper,
    	})
    	New("UISizeConstraint", {
    		MinSize = Vector2.new(360, 360),
    		MaxSize = Vector2.new(8192, 4096),
    		Parent = wrapper,
    	})

    	local layoutRow = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ClipsDescendants = false,
    		Parent = wrapper,
    	})
    	local layoutList = Core.List(
    		layoutRow,
    		ActiveGapWidth(),
    		Enum.FillDirection.Horizontal,
    		Enum.HorizontalAlignment.Left,
    		Enum.VerticalAlignment.Center
    	)

    	------------------------------------------------------------------------------------------------
    	-- 1) Floating Left Sidebar (Collapsible 0px / Compact 70px / Expanded 164px)
    	------------------------------------------------------------------------------------------------

    	local sidebar = New("Frame", {
    		Name = "Sidebar",
    		Visible = sidebarVisible,
    		Size = UDim2.new(0, ActiveSidebarWidth(), 1, 0),
    		ClipsDescendants = false,
    		LayoutOrder = 1,
    		Theme = {
    			BackgroundColor3 = "Sidebar",
    			BackgroundTransparency = "WindowTransparency",
    		},
    		Parent = layoutRow,
    	})
    	Core.Corner(sidebar, 14)
    	Core.CrystalStroke(sidebar, 1, 145, 0.12, -14)
    	Core.AddCrystalFacets(sidebar, 14)

    	local sidebarDecor = New("Frame", {
    		Name = "DecorLayer",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ClipsDescendants = true,
    		ZIndex = 1,
    		Parent = sidebar,
    	})
    	Core.Corner(sidebarDecor, 14)
    	Core.AddThemeMotif(sidebarDecor, {
    		Size = UDim2.fromOffset(88, 88),
    		AnchorPoint = Vector2.new(0.5, 1),
    		Position = UDim2.new(0.5, 0, 1, -20),
    		Transparency = 0.91,
    		ColorKey = "AccentGlow",
    		ZIndex = 1,
    		Maid = maid,
    	})
    	revealManager.Register(sidebar, {
    		DecorLayer = sidebarDecor,
    		CornerRadius = 14,
    		SpotlightSize = 180,
    		SurfaceTransparency = 0.91,
    		BorderTransparency = 0.28,
    		Radius = 110,
    		IsVisible = function(): boolean
    			return sidebarVisible
    		end,
    		Maid = maid,
    	})

    	-- Active tab vertical crimson indicator (X = 4px inside sidebar, exact Y center)
    	local tabIndicator = New("Frame", {
    		Name = "ActiveIndicator",
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.fromOffset(4, 86),
    		Size = UDim2.fromOffset(3, 24),
    		Visible = false,
    		ZIndex = 6,
    		Theme = { BackgroundColor3 = "AccentBright" },
    		Parent = sidebar,
    	})
    	Core.Corner(tabIndicator, 2)

    	local sidebarInner = New("Frame", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ZIndex = 2,
    		Parent = sidebar,
    	})
    	Core.Padding(sidebarInner, 12, 8, 12, 8)

    	-- Animated Geometric Ruby Rhombus Logo
    	local crest = Core.CreateRubyEmblem(sidebarInner, 46)

    	if type(o.LogoAsset) == "table" and type(o.LogoAsset.Url) == "string" then
    		local logoImg = New("ImageLabel", {
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Position = UDim2.fromScale(0.5, 0.5),
    			Size = UDim2.fromOffset(28, 28),
    			BackgroundTransparency = 1,
    			ScaleType = Enum.ScaleType.Fit,
    			Visible = false,
    			ZIndex = 5,
    			Parent = crest,
    		})
    		Assets:ApplyAsync(logoImg, tostring(o.LogoAsset.Name or "vlth_logo"), o.LogoAsset.Url)
    	end

    	local sideDivider = New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0),
    		Position = UDim2.new(0.5, 0, 0, 55),
    		Size = UDim2.new(0.75, 0, 0, 1),
    		Theme = { BackgroundColor3 = "Stroke" },
    		Parent = sidebarInner,
    	})
    	New("UIGradient", {
    		Transparency = NumberSequence.new({
    			NumberSequenceKeypoint.new(0, 0.9),
    			NumberSequenceKeypoint.new(0.5, 0.1),
    			NumberSequenceKeypoint.new(1, 0.9),
    		}),
    		Parent = sideDivider,
    	})

    	local tabRail = New("ScrollingFrame", {
    		Position = UDim2.fromOffset(0, 65),
    		Size = UDim2.new(1, 0, 1, -65),
    		BackgroundTransparency = 1,
    		ScrollBarThickness = 0,
    		CanvasSize = UDim2.new(),
    		AutomaticCanvasSize = Enum.AutomaticSize.Y,
    		ClipsDescendants = true,
    		Parent = sidebarInner,
    	})
    	Core.List(tabRail, 9, Enum.FillDirection.Vertical, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Top)
    	Core.Padding(tabRail, 2, 0, 6, 2)

    	------------------------------------------------------------------------------------------------
    	-- 2) Main Obsidian Glass Window (780px default, 100% height of Wrapper, living crystal border)
    	------------------------------------------------------------------------------------------------

    	local mainWindow = New("Frame", {
    		Name = "MainWindow",
    		Size = UDim2.new(0, initMainW, 1, 0),
    		ClipsDescendants = false,
    		LayoutOrder = 2,
    		Theme = {
    			BackgroundColor3 = "Background",
    			BackgroundTransparency = "WindowTransparency",
    		},
    		Parent = layoutRow,
    	})
    	Core.Corner(mainWindow, 14)
    	Core.CrystalStroke(mainWindow, 1, 135, 0.1, 16)
    	Core.AddCrystalFacets(mainWindow, 14)
    	Core.AddCrystalParticles(mainWindow, 10, maid, 14, function(): boolean
    		return visible and not minimized and not destroyed
    	end)
    	Core.AddGlassRimLight(mainWindow, 5)

    	local mainDecor = New("Frame", {
    		Name = "DecorLayer",
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		ClipsDescendants = true,
    		ZIndex = 1,
    		Parent = mainWindow,
    	})
    	Core.Corner(mainDecor, 14)
    	Core.AddThemeMotif(mainDecor, {
    		Size = UDim2.fromOffset(196, 196),
    		AnchorPoint = Vector2.new(1, 1),
    		Position = UDim2.new(1, -34, 1, -34),
    		Transparency = 0.90,
    		ColorKey = "AccentGlow",
    		ZIndex = 1,
    		Maid = maid,
    	})
    	revealManager.Register(mainWindow, {
    		DecorLayer = mainDecor,
    		CornerRadius = 14,
    		SpotlightSize = 250,
    		SurfaceTransparency = 0.92,
    		BorderTransparency = 0.30,
    		Radius = 120,
    		Maid = maid,
    	})

    	local UpdateHeaderLayout: (number) -> ()
    	local CheckColumnReflow: (number) -> ()

    	-- Responsive viewport adaptation so window fits cleanly on screen resizes & UIScale changes
    	local function ApplyViewportFit()
    		local tw, mw, h = ComputeWrapperDims()
    		wrapper.Size = UDim2.fromOffset(tw, h)
    		mainWindow.Size = UDim2.new(0, mw, 1, 0)
    		if UpdateHeaderLayout then
    			UpdateHeaderLayout(mw)
    		end
    		if CheckColumnReflow then
    			CheckColumnReflow(mw)
    		end
    	end
    	maid:Give(gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(ApplyViewportFit))

    	-- Bottom-Right Corner Resize Handle (16x16 with crisp diagonal crystal grip ticks)
    	local resizeHovered = false
    	local resizing = false
    	local resizeHandle = New("TextButton", {
    		Name = "CornerResizeHandle",
    		Text = "",
    		AutoButtonColor = false,
    		AnchorPoint = Vector2.new(1, 1),
    		Position = UDim2.new(1, -4, 1, -4),
    		Size = UDim2.fromOffset(16, 16),
    		BackgroundTransparency = 1,
    		ZIndex = 20,
    		Parent = mainWindow,
    	})

    	local resizeTicks: { Frame } = {}
    	local tickSpecs = {
    		{ x = 9, y = 9, len = 11 },
    		{ x = 11, y = 11, len = 7 },
    		{ x = 13, y = 13, len = 3.5 },
    	}
    	for _, spec in tickSpecs do
    		local tick = New("Frame", {
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Position = UDim2.fromOffset(spec.x, spec.y),
    			Size = UDim2.fromOffset(spec.len, 1.5),
    			Rotation = -45,
    			BackgroundTransparency = 0.45,
    			ZIndex = 21,
    			Theme = {
    				BackgroundColor3 = function(p)
    					return if resizeHovered or resizing then p.AccentGlow else p.SubText
    				end,
    			},
    			Parent = resizeHandle,
    		})
    		Core.Corner(tick, 1)
    		table.insert(resizeTicks, tick)
    	end

    	local function RefreshResizeHandle()
    		local targetTrans = if resizeHovered or resizing then 0.05 else 0.45
    		for _, tick in resizeTicks do
    			Theme:Refresh(tick, true)
    			Animations:Tween(tick, { BackgroundTransparency = targetTrans }, "Fast", Theme.Motion.ColorStyle)
    			Animations:SetRestTransparency(tick, "BackgroundTransparency", targetTrans)
    		end
    	end

    	maid:Give(resizeHandle.MouseEnter:Connect(function()
    		resizeHovered = true
    		RefreshResizeHandle()
    	end))
    	maid:Give(resizeHandle.MouseLeave:Connect(function()
    		resizeHovered = false
    		RefreshResizeHandle()
    	end))

    	if type(o.BackgroundAsset) == "table" and type(o.BackgroundAsset.Url) == "string" then
    		local bgClip = New("Frame", {
    			Size = UDim2.fromScale(1, 1),
    			BackgroundTransparency = 1,
    			ClipsDescendants = true,
    			ZIndex = 1,
    			Parent = mainWindow,
    		})
    		Core.Corner(bgClip, 14)
    		local bgImg = New("ImageLabel", {
    			Size = UDim2.fromScale(1, 1),
    			BackgroundTransparency = 1,
    			ImageTransparency = tonumber(o.BackgroundAsset.Transparency) or 0.88,
    			ScaleType = Enum.ScaleType.Crop,
    			Visible = false,
    			ZIndex = 1,
    			Parent = bgClip,
    		})
    		Assets:ApplyAsync(bgImg, tostring(o.BackgroundAsset.Name or "vlth_bg"), o.BackgroundAsset.Url)
    	end

    	------------------------------------------------------------------------------------------------
    	-- Header Bar (62px, larger crisp fonts & 32x32 action buttons)
    	------------------------------------------------------------------------------------------------

    	local headerHeight = 62
    	local header = New("Frame", {
    		Name = "Header",
    		Size = UDim2.new(1, 0, 0, headerHeight),
    		BackgroundTransparency = 1,
    		ZIndex = 4,
    		Parent = mainWindow,
    	})
    	Core.Padding(header, 0, 16, 0, 14)

    	-- Sidebar visibility toggle button (clean 2-pane sidebar icon next to brand title)
    	local sbBtnHovered = false
    	local sidebarToggleBtn = New("TextButton", {
    		Name = "SidebarToggle",
    		Text = "",
    		AutoButtonColor = false,
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.new(0, 0, 0.5, 0),
    		Size = UDim2.fromOffset(30, 30),
    		ZIndex = 5,
    		Theme = {
    			BackgroundColor3 = function(p)
    				return if sbBtnHovered then p.SurfaceHover else p.Surface
    			end,
    		},
    		Parent = header,
    	})
    	Core.Corner(sidebarToggleBtn, 8)
    	local sbBtnStroke = Core.Stroke(sidebarToggleBtn, function(p)
    		if sbBtnHovered then
    			return p.StrokeHover:Lerp(p.Accent, 0.4)
    		end
    		return p.Stroke
    	end, 1, 0.25)

    	local sbIconFrame = New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.5),
    		Size = UDim2.fromOffset(15, 12),
    		BackgroundTransparency = 1,
    		Parent = sidebarToggleBtn,
    	})
    	Core.Corner(sbIconFrame, 3)
    	local sbIconStroke = Core.Stroke(sbIconFrame, function(p)
    		return if sbBtnHovered then p.Text else p.SubText
    	end, 1.3, 0.1)

    	local sbIconPane = New("Frame", {
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.new(0, 2, 0.5, 0),
    		Size = UDim2.fromOffset(3, 8),
    		Theme = {
    			BackgroundColor3 = function(p)
    				return if sidebarVisible then p.AccentBright else p.SubText
    			end,
    		},
    		Parent = sbIconFrame,
    	})
    	Core.Corner(sbIconPane, 1)

    	local function RefreshSidebarToggleBtn()
    		Theme:Refresh(sidebarToggleBtn, true)
    		Theme:Refresh(sbBtnStroke, true)
    		Theme:Refresh(sbIconStroke, true)
    		Theme:Refresh(sbIconPane, true)
    	end

    	maid:Give(sidebarToggleBtn.MouseEnter:Connect(function()
    		sbBtnHovered = true
    		RefreshSidebarToggleBtn()
    		ScheduleTooltip(sidebarToggleBtn, if sidebarVisible then "Hide Sidebar" else "Show Sidebar", 0.55, true)
    	end))
    	maid:Give(sidebarToggleBtn.MouseLeave:Connect(function()
    		sbBtnHovered = false
    		RefreshSidebarToggleBtn()
    		HideTooltip(sidebarToggleBtn)
    	end))

    	local brandBox = New("Frame", {
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.new(0, 38, 0.5, 0),
    		Size = UDim2.fromOffset(142, 38),
    		BackgroundTransparency = 1,
    		Parent = header,
    	})

    	local brandTitle = Core.Text({
    		Text = tostring(o.Title or o.Name or "Veylith"),
    		Font = Enum.Font.GothamBlack,
    		TextSize = 19,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Size = UDim2.new(1, 0, 0, 22),
    		Position = UDim2.fromOffset(0, if o.Subtitle then 1 else 8),
    		TextColor3 = Color3.fromRGB(255, 255, 255),
    		Parent = brandBox,
    	})
    	local brandGrad = New("UIGradient", {
    		Rotation = 12,
    		Parent = brandTitle,
    	})
    	Theme:BindGradient(brandGrad, function(p)
    		return ColorSequence.new({
    			ColorSequenceKeypoint.new(0, p.AccentGlow),
    			ColorSequenceKeypoint.new(0.45, p.AccentBright),
    			ColorSequenceKeypoint.new(1, p.Accent),
    		})
    	end)
    	Core.AddLivingGradient(brandGrad, "wander", 0.9, 12, 0.35)

    	if o.Subtitle and tostring(o.Subtitle) ~= "" then
    		Core.Text({
    			Text = tostring(o.Subtitle),
    			Font = Enum.Font.GothamMedium,
    			TextSize = 11,
    			TextTruncate = Enum.TextTruncate.AtEnd,
    			Position = UDim2.fromOffset(1, 23),
    			Size = UDim2.new(1, 0, 0, 14),
    			Theme = { TextColor3 = "SubText" },
    			Parent = brandBox,
    		})
    	end

    	-- Center: Search Components Bar (auto-adapts cleanly down to 420px width!)
    	local searchFocused, searchHovered = false, false
    	local searchWrap = New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.new(0.48, 0, 0.5, 0),
    		Size = UDim2.fromOffset(236, 34),
    		Theme = { BackgroundColor3 = "Surface" },
    		Parent = header,
    	})
    	Core.Corner(searchWrap, 9)
    	Core.Padding(searchWrap, 0, 11, 0, 11)
    	local searchStroke = Core.Stroke(searchWrap, function(p)
    		if searchFocused then return p.AccentBright end
    		return if searchHovered then p.StrokeHover else p.Stroke
    	end, 1, 0.2)

    	Core.Icon(searchWrap, "search", 19, "SubText", {
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.new(0, 0, 0.5, 0),
    	})

    	local searchInput = New("TextBox", {
    		Text = "",
    		PlaceholderText = "Search Components",
    		ClearTextOnFocus = false,
    		Font = Enum.Font.Gotham,
    		TextSize = 13,
    		TextXAlignment = Enum.TextXAlignment.Left,
    		ClipsDescendants = true,
    		Position = UDim2.fromOffset(29, 0),
    		Size = UDim2.new(1, -29, 1, 0),
    		BackgroundTransparency = 1,
    		Theme = { TextColor3 = "Text", PlaceholderColor3 = "SubText" },
    		Parent = searchWrap,
    	})

    	maid:Give(searchInput.MouseEnter:Connect(function()
    		searchHovered = true
    		Theme:Refresh(searchStroke, true)
    	end))
    	maid:Give(searchInput.MouseLeave:Connect(function()
    		searchHovered = false
    		Theme:Refresh(searchStroke, true)
    	end))
    	maid:Give(searchInput.Focused:Connect(function()
    		searchFocused = true
    		Theme:Refresh(searchStroke, true)
    	end))
    	maid:Give(searchInput.FocusLost:Connect(function()
    		searchFocused = false
    		Theme:Refresh(searchStroke, true)
    	end))

    	-- Right: Player Profile Pill + 32x32 Minimize & Close Buttons
    	local rightCluster = New("Frame", {
    		AnchorPoint = Vector2.new(1, 0.5),
    		Position = UDim2.new(1, 0, 0.5, 0),
    		Size = UDim2.fromOffset(0, 36),
    		AutomaticSize = Enum.AutomaticSize.X,
    		BackgroundTransparency = 1,
    		Parent = header,
    	})
    	Core.List(rightCluster, 7, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center)

    	local profilePill = New("Frame", {
    		Size = UDim2.fromOffset(168, 34),
    		LayoutOrder = 1,
    		Theme = { BackgroundColor3 = "Surface" },
    		Parent = rightCluster,
    	})
    	Core.Corner(profilePill, 9)
    	Core.Stroke(profilePill, "Stroke", 1, 0.25)
    	Core.Padding(profilePill, 0, 9, 0, 7)

    	local avatarHolder = New("Frame", {
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.new(0, 0, 0.5, 0),
    		Size = UDim2.fromOffset(24, 24),
    		ClipsDescendants = true,
    		Theme = { BackgroundColor3 = "Elevated" },
    		Parent = profilePill,
    	})
    	Core.Corner(avatarHolder, 12)
    	Core.Stroke(avatarHolder, "Accent", 1, 0.35)

    	local avatarImg = New("ImageLabel", {
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		Image = "",
    		Parent = avatarHolder,
    	})
    	Core.Corner(avatarImg, 12)

    	local lp = Players.LocalPlayer
    	local displayName = if lp then lp.DisplayName else "Player"
    	local userName = if lp then ("@" .. lp.Name) else "@player"

    	local profileDisplayLbl = Core.Text({
    		Text = displayName,
    		Font = Enum.Font.GothamBold,
    		TextSize = 12,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Position = UDim2.fromOffset(31, 3),
    		Size = UDim2.new(1, -31, 0, 14),
    		Parent = profilePill,
    	})
    	local profileUserLbl = Core.Text({
    		Text = userName,
    		Font = Enum.Font.Gotham,
    		TextSize = 11,
    		TextTruncate = Enum.TextTruncate.AtEnd,
    		Position = UDim2.fromOffset(31, 17),
    		Size = UDim2.new(1, -31, 0, 13),
    		Theme = { TextColor3 = "SubText" },
    		Parent = profilePill,
    	})

    	if lp then
    		task.spawn(function()
    			local ok, thumb = pcall(function()
    				return Players:GetUserThumbnailAsync(
    					lp.UserId,
    					Enum.ThumbnailType.HeadShot,
    					Enum.ThumbnailSize.Size100x100
    				)
    			end)
    			if ok and type(thumb) == "string" and avatarImg.Parent then
    				avatarImg.Image = thumb
    			end
    		end)
    	end

    	local function MakeHeaderIconButton(orderIdx: number, iconName: string): TextButton
    		local hovered = false
    		local btn = New("TextButton", {
    			Text = "",
    			AutoButtonColor = false,
    			Size = UDim2.fromOffset(34, 34),
    			LayoutOrder = orderIdx,
    			Theme = {
    				BackgroundColor3 = function(p)
    					return if hovered then p.SurfaceHover else p.Surface
    				end,
    			},
    			Parent = rightCluster,
    		})
    		Core.Corner(btn, 8)
    		local st = Core.Stroke(btn, function(p)
    			return if hovered then p.StrokeHover else p.Stroke
    		end, 1, 0.25)
    		local ic = Core.Icon(btn, iconName, 20, function(p)
    			return if hovered then p.Text else p.SubText
    		end, {
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Position = UDim2.fromScale(0.5, 0.5),
    		})
    		maid:Give(btn.MouseEnter:Connect(function()
    			hovered = true
    			Theme:Refresh(btn, true)
    			Theme:Refresh(st, true)
    			Core.RefreshIcon(ic, true)
    		end))
    		maid:Give(btn.MouseLeave:Connect(function()
    			hovered = false
    			Theme:Refresh(btn, true)
    			Theme:Refresh(st, true)
    			Core.RefreshIcon(ic, true)
    		end))
    		return btn
    	end

    	local minBtn = MakeHeaderIconButton(2, "minus")
    	local closeBtn = MakeHeaderIconButton(3, "cross")

    	-- Responsive Header adaptation so 420px (1-col) through 4K (4-col) NEVER overlap
    	UpdateHeaderLayout = function(mainW: number)
    		local innerW = math.max(360, mainW - 30)
    		if mainW >= 720 then
    			profilePill.Visible = true
    			profilePill.Size = UDim2.fromOffset(164, 34)
    			profileDisplayLbl.Visible = true
    			profileUserLbl.Visible = true
    			brandBox.Size = UDim2.fromOffset(142, 38)
    			local searchW = math.clamp(math.floor(innerW * 0.32), 200, 320)
    			searchWrap.AnchorPoint = Vector2.new(0.5, 0.5)
    			searchWrap.Position = UDim2.new(0.47, 0, 0.5, 0)
    			searchWrap.Size = UDim2.fromOffset(searchW, 34)
    		elseif mainW >= 540 then
    			profilePill.Visible = true
    			profilePill.Size = UDim2.fromOffset(38, 34)
    			profileDisplayLbl.Visible = false
    			profileUserLbl.Visible = false
    			brandBox.Size = UDim2.fromOffset(122, 38)
    			local rightW = 38 + 7 + 34 + 7 + 34
    			local leftEnd = 38 + 122 + 10
    			local availSearch = math.max(100, innerW - leftEnd - rightW - 12)
    			searchWrap.AnchorPoint = Vector2.new(0, 0.5)
    			searchWrap.Position = UDim2.new(0, leftEnd, 0.5, 0)
    			searchWrap.Size = UDim2.fromOffset(math.min(220, availSearch), 34)
    		else
    			profilePill.Visible = false
    			brandBox.Size = UDim2.fromOffset(102, 38)
    			local rightW = 34 + 7 + 34
    			local leftEnd = 38 + 102 + 8
    			local availSearch = math.max(88, innerW - leftEnd - rightW - 10)
    			searchWrap.AnchorPoint = Vector2.new(0, 0.5)
    			searchWrap.Position = UDim2.new(0, leftEnd, 0.5, 0)
    			searchWrap.Size = UDim2.fromOffset(availSearch, 34)
    		end
    	end
    	UpdateHeaderLayout(initMainW)

    	local headerLine = New("Frame", {
    		Position = UDim2.fromOffset(16, headerHeight - 1),
    		Size = UDim2.new(1, -32, 0, 1),
    		ZIndex = 4,
    		Theme = { BackgroundColor3 = "Stroke" },
    		Parent = mainWindow,
    	})
    	New("UIGradient", {
    		Transparency = NumberSequence.new({
    			NumberSequenceKeypoint.new(0, 0.75),
    			NumberSequenceKeypoint.new(0.25, 0.1),
    			NumberSequenceKeypoint.new(0.75, 0.1),
    			NumberSequenceKeypoint.new(1, 0.75),
    		}),
    		Parent = headerLine,
    	})

    	-- Explicit 14px bottom cushion inside MainWindow so bottom card lines never clip cleanly without any dark fade seam
    	local pagesHost = New("Frame", {
    		Name = "PagesHost",
    		Position = UDim2.fromOffset(0, headerHeight + 4),
    		Size = UDim2.new(1, 0, 1, -(headerHeight + 18)),
    		BackgroundTransparency = 1,
    		ClipsDescendants = true,
    		ZIndex = 3,
    		Parent = mainWindow,
    	})

    	-- Reusable 1..4 Column Adaptive Bento Grid Factory (shared by Tabs and GlobalSearchPage)
    	local function CreateAdaptiveGrid(parent: Frame, colGap: number)
    		local cols: { Frame } = {}
    		local lists: { UIListLayout } = {}
    		for i = 1, 4 do
    			local col = New("Frame", {
    				Name = "Col_" .. tostring(i),
    				Position = UDim2.fromScale(0, 0),
    				Size = UDim2.new(1, 0, 0, 0),
    				AutomaticSize = Enum.AutomaticSize.Y,
    				BackgroundTransparency = 1,
    				Visible = i <= currentColCount,
    				Parent = parent,
    			})
    			local list = Core.List(col, 11)
    			table.insert(cols, col)
    			table.insert(lists, list)
    		end

    		local function ApplyCols(n: number)
    			local count = math.clamp(n, 1, 4)
    			local scaleW = 1 / count
    			local totalGaps = colGap * (count - 1)
    			local offsetW = -math.round(totalGaps / count)
    			for i = 1, 4 do
    				if i <= count then
    					local k = i - 1
    					cols[i].Visible = true
    					cols[i].Position = UDim2.new(k * scaleW, math.round(k * (colGap - totalGaps / count)), 0, 0)
    					cols[i].Size = UDim2.new(scaleW, offsetW, 0, 0)
    				else
    					cols[i].Visible = false
    				end
    			end
    		end

    		local function MaxHeight(activeCols: number): number
    			local h = 0
    			for i = 1, math.clamp(activeCols, 1, 4) do
    				local ch = lists[i].AbsoluteContentSize.Y
    				if ch > h then
    					h = ch
    				end
    			end
    			return h
    		end

    		ApplyCols(currentColCount)
    		return {
    			Columns = cols,
    			Lists = lists,
    			ApplyCols = ApplyCols,
    			MaxHeight = MaxHeight,
    		}
    	end

    	-- Global Search Results Page (Adaptive 1..4 Column Bento populated with live matching sections from ALL tabs)
    	local searchResultsPage = New("Frame", {
    		Name = "GlobalSearchPage",
    		Visible = false,
    		Position = UDim2.fromOffset(0, 0),
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 1,
    		Parent = pagesHost,
    	})

    	local srScroll = New("ScrollingFrame", {
    		Position = UDim2.fromOffset(0, 0),
    		Size = UDim2.new(1, -6, 1, 0),
    		BackgroundTransparency = 1,
    		ScrollBarThickness = 3,
    		ScrollBarImageTransparency = 0.22,
    		CanvasSize = UDim2.new(),
    		AutomaticCanvasSize = Enum.AutomaticSize.Y,
    		ClipsDescendants = true,
    		Theme = { ScrollBarImageColor3 = "Accent" },
    		Parent = searchResultsPage,
    	})
    	Core.Padding(srScroll, 12, 16, 20, 14)
    	Core.List(srScroll, 10)

    	local srEmptyLabel = Core.Text({
    		Text = "No matching components found across tabs.",
    		Font = Enum.Font.GothamMedium,
    		TextSize = 13,
    		TextXAlignment = Enum.TextXAlignment.Center,
    		Size = UDim2.new(1, 0, 0, 48),
    		Visible = false,
    		LayoutOrder = 1,
    		Theme = { TextColor3 = "SubText" },
    		Parent = srScroll,
    	})

    	local srFullHolder = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 0),
    		BackgroundTransparency = 1,
    		Visible = false,
    		LayoutOrder = 2,
    		Parent = srScroll,
    	})
    	local srFullList = Core.List(srFullHolder, 10)

    	local srBentoRow = New("Frame", {
    		Size = UDim2.new(1, 0, 0, 0),
    		BackgroundTransparency = 1,
    		LayoutOrder = 3,
    		Parent = srScroll,
    	})
    	local srGrid = CreateAdaptiveGrid(srBentoRow, 12)

    	New("Frame", {
    		Name = "SearchBottomSpacer",
    		Size = UDim2.new(1, 0, 0, 10),
    		BackgroundTransparency = 1,
    		LayoutOrder = 99,
    		Parent = srScroll,
    	})

    	local function SyncSearchHeight()
    		srFullHolder.Size = UDim2.new(1, 0, 0, srFullList.AbsoluteContentSize.Y)
    		srBentoRow.Size = UDim2.new(1, 0, 0, srGrid.MaxHeight(currentColCount))
    	end
    	maid:Give(srFullList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(SyncSearchHeight))
    	for _, listObj in srGrid.Lists do
    		maid:Give(listObj:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(SyncSearchHeight))
    	end

    	------------------------------------------------------------------------------------------------
    	-- Minimized Restore Pill (Safe below TopBar, high ZIndex = 200, draggable + click to restore!)
    	------------------------------------------------------------------------------------------------

    	local restoreWrap = New("Frame", {
    		Name = "RestorePill",
    		Visible = false,
    		AnchorPoint = Vector2.new(0.5, 0),
    		Position = restoreRestPos,
    		Size = UDim2.fromOffset(224, 42),
    		BackgroundTransparency = 1,
    		ClipsDescendants = false,
    		ZIndex = 200,
    		Parent = gui,
    	})

    	local restoreHovered = false
    	local restoreBtn = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 0.02,
    		ZIndex = 201,
    		Theme = {
    			BackgroundColor3 = function(p)
    				return if restoreHovered then p.SurfaceHover else p.Elevated
    			end,
    		},
    		Parent = restoreWrap,
    	})
    	Core.Corner(restoreBtn, 11)
    	local restoreStroke = Core.CrystalStroke(restoreBtn, 1.2, 135, 0.08, 22)
    	Core.Padding(restoreBtn, 0, 14, 0, 14)

    	-- Matching small geometric ruby rhombus inside Restore pill
    	local restoreGem = New("Frame", {
    		AnchorPoint = Vector2.new(0, 0.5),
    		Position = UDim2.new(0, 2, 0.5, 0),
    		Size = UDim2.fromOffset(13, 13),
    		Rotation = 45,
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		ZIndex = 202,
    		Parent = restoreBtn,
    	})
    	Core.Corner(restoreGem, 3)
    	local restoreGemGrad = New("UIGradient", {
    		Rotation = 45,
    		Parent = restoreGem,
    	})
    	Theme:BindGradient(restoreGemGrad, function(p)
    		return Theme:AccentSequence(p)
    	end)
    	Core.AddLivingRotation(restoreGem, 18, 45)
    	Core.AddOrganicShimmer(restoreGemGrad, 45)

    	local restoreLabel = Core.Text({
    		Text = tostring(o.Title or "Veylith") .. "  -  Restore",
    		Font = Enum.Font.GothamBold,
    		TextSize = 13,
    		Position = UDim2.fromOffset(24, 0),
    		Size = UDim2.new(1, -24, 1, 0),
    		ZIndex = 202,
    		Parent = restoreBtn,
    	})

    	-- Pre-register exact rest transparencies so FadeSlideIn always restores Restore pill to 100% visibility!
    	Animations:SetRestTransparency(restoreBtn, "BackgroundTransparency", 0.02)
    	Animations:SetRestTransparency(restoreStroke, "Transparency", 0.08)
    	Animations:SetRestTransparency(restoreGem, "BackgroundTransparency", 0)
    	Animations:SetRestTransparency(restoreLabel, "TextTransparency", 0)

    	maid:Give(restoreBtn.MouseEnter:Connect(function()
    		restoreHovered = true
    		Theme:Refresh(restoreBtn, true)
    	end))
    	maid:Give(restoreBtn.MouseLeave:Connect(function()
    		restoreHovered = false
    		Theme:Refresh(restoreBtn, true)
    	end))

    	-- Draggable Restore Pill (click restores menu; drag > 6px repositions pill anywhere on screen)
    	local restoreDragging = false
    	local restoreMoved = false
    	local restoreDragStart: Vector3? = nil
    	local restoreStartPos: UDim2? = nil

    	maid:Give(restoreBtn.InputBegan:Connect(function(input)
    		if Core.IsPointer(input) then
    			restoreDragging = true
    			restoreMoved = false
    			restoreDragStart = input.Position
    			restoreStartPos = restoreWrap.Position
    		end
    	end))
    	maid:Give(UIS.InputChanged:Connect(function(input)
    		if restoreDragging and restoreDragStart and restoreStartPos
    			and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
    			local delta = input.Position - restoreDragStart
    			if delta.Magnitude >= 6 then
    				restoreMoved = true
    			end
    			if restoreMoved then
    				local view = gui.AbsoluteSize
    				local cx = view.X * restoreStartPos.X.Scale + restoreStartPos.X.Offset + delta.X
    				local cy = view.Y * restoreStartPos.Y.Scale + restoreStartPos.Y.Offset + delta.Y
    				cx = math.clamp(cx, 120, math.max(120, view.X - 120))
    				cy = math.clamp(cy, 60, math.max(60, view.Y - 54))
    				restoreRestPos = UDim2.new(
    					restoreStartPos.X.Scale,
    					math.round(cx - view.X * restoreStartPos.X.Scale),
    					restoreStartPos.Y.Scale,
    					math.round(cy - view.Y * restoreStartPos.Y.Scale)
    				)
    				restoreWrap.Position = restoreRestPos
    			end
    		end
    	end))
    	maid:Give(UIS.InputEnded:Connect(function(input)
    		if restoreDragging and Core.IsPointer(input) then
    			restoreDragging = false
    		end
    	end))

    	------------------------------------------------------------------------------------------------
    	-- Active Tab Indicator Positioning (X = 4px inside Sidebar, strict vertical center)
    	------------------------------------------------------------------------------------------------

    	local function UpdateIndicator(animate: boolean)
    		if not selectedTab or not visible or minimized or not sidebarVisible then
    			tabIndicator.Visible = false
    			return
    		end
    		local btn: TextButton = selectedTab.Button
    		if not btn.Parent or btn.AbsoluteSize.Y <= 0 then
    			return
    		end
    		local btnCenterY = btn.AbsolutePosition.Y + btn.AbsoluteSize.Y * 0.5
    		local railTop = tabRail.AbsolutePosition.Y
    		local railBottom = railTop + tabRail.AbsoluteSize.Y
    		if btnCenterY < railTop + 4 or btnCenterY > railBottom - 4 then
    			tabIndicator.Visible = false
    			return
    		end
    		-- Divide screen-pixel delta by uiScale.Scale so indicator lands on exact button center at 75%-125%!
    		local scale = math.max(0.5, uiScale.Scale)
    		local localY = math.round((btnCenterY - sidebar.AbsolutePosition.Y) / scale)
    		local targetPos = UDim2.fromOffset(4, localY)
    		if not tabIndicator.Visible or not animate then
    			Animations:Cancel(tabIndicator, "Position")
    			tabIndicator.Position = targetPos
    			tabIndicator.Visible = true
    		else
    			tabIndicator.Visible = true
    			local glideDur = if Theme.Motion.Duration <= 0 then 0 else 0.18
    			Animations:Tween(tabIndicator, { Position = targetPos }, glideDur, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    		end
    	end

    	local scaleChangeHooks: { (number) -> () } = {}
    	local sidebarStateHooks: { (boolean, boolean) -> () } = {}
    	local sidebarAnimGen = 0

    	local function ApplySidebarState(vis: boolean, exp: boolean, animate: boolean?)
    		sidebarAnimGen += 1
    		local myGen = sidebarAnimGen
    		sidebarVisible = vis == true
    		sidebarExpanded = exp == true
    		HideTooltip(nil)
    		CloseAllPopups(nil, true)
    		RefreshSidebarToggleBtn()

    		for _, t in tabs do
    			if type(t.ApplySidebarMode) == "function" then
    				t.ApplySidebarMode(sidebarExpanded)
    			end
    		end

    		local targetSideW = ActiveSidebarWidth()
    		local targetGap = ActiveGapWidth()
    		local minMainW, maxMainW, minH, maxH = ComputeMaxBounds()
    		local curMainW = math.clamp(baseMainWidth, minMainW, maxMainW)
    		local curH = math.clamp(baseHeight, minH, maxH)
    		baseMainWidth = curMainW
    		baseHeight = curH
    		mainWindow.Size = UDim2.new(0, curMainW, 1, 0)
    		UpdateHeaderLayout(curMainW)
    		if CheckColumnReflow then
    			CheckColumnReflow(curMainW)
    		end

    		local targetTotalW = targetSideW + targetGap + curMainW
    		local dur = if animate == false or Theme.Motion.Duration <= 0 then 0 else 0.18
    		Animations:Cancel(sidebar, "Size")
    		Animations:Cancel(wrapper, "Size")

    		if not sidebarVisible then
    			tabIndicator.Visible = false
    			sidebar.ClipsDescendants = true
    			layoutList.Padding = UDim.new(0, 0)
    			if dur <= 0 then
    				sidebar.Size = UDim2.new(0, 0, 1, 0)
    				sidebar.Visible = false
    				wrapper.Size = UDim2.fromOffset(targetTotalW, curH)
    			else
    				Animations:Tween(wrapper, { Size = UDim2.fromOffset(targetTotalW, curH) }, dur, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    				local tw = Animations:Tween(sidebar, { Size = UDim2.new(0, 0, 1, 0) }, dur, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    				if tw then
    					tw.Completed:Once(function(st)
    						if st == Enum.PlaybackState.Completed and sidebarAnimGen == myGen and not sidebarVisible then
    							sidebar.Visible = false
    						end
    					end)
    				else
    					sidebar.Visible = false
    				end
    			end
    		else
    			sidebar.Visible = true
    			sidebar.ClipsDescendants = true
    			layoutList.Padding = UDim.new(0, BASE_GAP_W)
    			if dur <= 0 then
    				sidebar.Size = UDim2.new(0, targetSideW, 1, 0)
    				sidebar.ClipsDescendants = false
    				wrapper.Size = UDim2.fromOffset(targetTotalW, curH)
    				task.defer(UpdateIndicator, false)
    			else
    				Animations:Tween(wrapper, { Size = UDim2.fromOffset(targetTotalW, curH) }, dur, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    				local tw = Animations:Tween(sidebar, { Size = UDim2.new(0, targetSideW, 1, 0) }, dur, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    				if tw then
    					tw.Completed:Once(function(st)
    						if st == Enum.PlaybackState.Completed and sidebarAnimGen == myGen and sidebarVisible then
    							sidebar.ClipsDescendants = false
    							UpdateIndicator(false)
    						end
    					end)
    				else
    					sidebar.ClipsDescendants = false
    					UpdateIndicator(false)
    				end
    			end
    		end

    		for _, hook in sidebarStateHooks do
    			hook(sidebarVisible, sidebarExpanded)
    		end
    	end

    	maid:Give(sidebarToggleBtn.MouseButton1Click:Connect(function()
    		ApplySidebarState(not sidebarVisible, sidebarExpanded, true)
    	end))

    	local function SetScaleInternal(newScale: number)
    		local clamped = math.clamp(tonumber(newScale) or 1, 0.75, 1.25)
    		if math.abs(clamped - currentScale) < 0.001 then
    			return
    		end
    		currentScale = clamped
    		uiScale.Scale = currentScale
    		tooltipScale.Scale = currentScale
    		CloseAllPopups(nil, true)
    		HideTooltip(nil)
    		ApplyViewportFit()
    		for _, hook in scaleChangeHooks do
    			hook(currentScale)
    		end
    		task.defer(UpdateIndicator, false)
    	end

    	maid:Give(tabRail:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
    		UpdateIndicator(false)
    	end))
    	maid:Give(sidebar:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
    		UpdateIndicator(false)
    	end))
    	maid:Give(sidebar:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    		UpdateIndicator(false)
    	end))

    	------------------------------------------------------------------------------------------------
    	-- Smooth Dragging via Header + Scale-Aware Bottom-Right Corner Resizing
    	------------------------------------------------------------------------------------------------

    	local dragging = false
    	local dragStart: Vector3? = nil
    	local startPos: UDim2? = nil

    	local resizeStartPos: Vector3? = nil
    	local resizeStartMainW = 0
    	local resizeStartH = 0
    	local resizeStartWinPos: UDim2? = nil

    	maid:Give(header.InputBegan:Connect(function(input)
    		if not IsWindowLocked() and not resizing and Core.IsPointer(input) then
    			dragging = true
    			dragStart = input.Position
    			startPos = wrapper.Position
    			HideTooltip(nil)
    		end
    	end))

    	maid:Give(resizeHandle.InputBegan:Connect(function(input)
    		if not IsWindowLocked() and Core.IsPointer(input) then
    			resizing = true
    			dragging = false
    			resizeStartPos = input.Position
    			resizeStartMainW = mainWindow.Size.X.Offset
    			resizeStartH = wrapper.Size.Y.Offset
    			resizeStartWinPos = wrapper.Position
    			CloseAllPopups(nil, true)
    			HideTooltip(nil)
    			RefreshResizeHandle()
    		end
    	end))

    	maid:Give(UIS.InputChanged:Connect(function(input)
    		if IsWindowLocked() then
    			dragging = false
    			resizing = false
    			return
    		end
    		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
    			return
    		end
    		if resizing and resizeStartPos and resizeStartWinPos then
    			local delta = input.Position - resizeStartPos
    			local scale = math.max(0.5, currentScale)
    			local minMainW, maxMainW, minH, maxH = ComputeMaxBounds()
    			local nextMainW = math.clamp(math.round(resizeStartMainW + delta.X / scale), minMainW, maxMainW)
    			local nextH = math.clamp(math.round(resizeStartH + delta.Y / scale), minH, maxH)
    			local actualDW = nextMainW - resizeStartMainW
    			local actualDH = nextH - resizeStartH

    			baseMainWidth = nextMainW
    			baseHeight = nextH
    			wrapper.Size = UDim2.fromOffset(ActiveSidebarWidth() + ActiveGapWidth() + nextMainW, nextH)
    			mainWindow.Size = UDim2.new(0, nextMainW, 1, 0)
    			UpdateHeaderLayout(nextMainW)
    			if CheckColumnReflow then
    				CheckColumnReflow(nextMainW)
    			end

    			-- Shift centered AnchorPoint (0.5, 0.5) by half the scaled delta so top-left stays pinned!
    			local view = gui.AbsoluteSize
    			local baseCx = view.X * resizeStartWinPos.X.Scale + resizeStartWinPos.X.Offset
    			local baseCy = view.Y * resizeStartWinPos.Y.Scale + resizeStartWinPos.Y.Offset
    			local newCx = baseCx + actualDW * scale * 0.5
    			local newCy = baseCy + actualDH * scale * 0.5
    			restPosition = UDim2.new(
    				resizeStartWinPos.X.Scale,
    				math.round(newCx - view.X * resizeStartWinPos.X.Scale),
    				resizeStartWinPos.Y.Scale,
    				math.round(newCy - view.Y * resizeStartWinPos.Y.Scale)
    			)
    			wrapper.Position = restPosition
    			UpdateIndicator(false)
    			return
    		end
    		if dragging and dragStart and startPos then
    			local delta = input.Position - dragStart
    			local view = gui.AbsoluteSize
    			local cx = view.X * startPos.X.Scale + startPos.X.Offset + delta.X
    			local cy = view.Y * startPos.Y.Scale + startPos.Y.Offset + delta.Y
    			cx = math.clamp(cx, 60, math.max(60, view.X - 60))
    			cy = math.clamp(cy, 40, math.max(40, view.Y - 40))
    			restPosition = UDim2.new(
    				startPos.X.Scale,
    				math.round(cx - view.X * startPos.X.Scale),
    				startPos.Y.Scale,
    				math.round(cy - view.Y * startPos.Y.Scale)
    			)
    			wrapper.Position = restPosition
    		end
    	end))
    	maid:Give(UIS.InputEnded:Connect(function(input)
    		if Core.IsPointer(input) then
    			dragging = false
    			if resizing then
    				resizing = false
    				RefreshResizeHandle()
    				UpdateIndicator(false)
    			end
    		end
    	end))

    	------------------------------------------------------------------------------------------------
    	-- Snappy Open / Close / Minimize (Force-closes all popups cleanly so Dropdowns never break!)
    	------------------------------------------------------------------------------------------------

    	local function SetVisible(state: boolean)
    		if IsWindowLocked() or introActive or state == visible then
    			return
    		end
    		visible = state
    		HideTooltip(nil)
    		if visible then
    			if minimized then
    				minimized = false
    				Animations:FadeSlideOut(restoreWrap, restoreRestPos, -8)
    			end
    			popupLayer.Visible = true
    			Animations:FadeSlideIn(wrapper, restPosition, Theme.Motion.SlideOffset)
    			task.defer(UpdateIndicator, false)
    		else
    			CloseAllPopups(nil, true)
    			popupLayer.Visible = false
    			Animations:FadeSlideOut(wrapper, restPosition, Theme.Motion.SlideOffset)
    		end
    		SyncCursorUnlock()
    	end

    	local function SetMinimized(state: boolean)
    		if IsWindowLocked() or introActive or state == minimized then
    			return
    		end
    		minimized = state
    		HideTooltip(nil)
    		if minimized then
    			visible = false
    			CloseAllPopups(nil, true)
    			popupLayer.Visible = false
    			Animations:FadeSlideOut(wrapper, restPosition, Theme.Motion.SlideOffset)
    			Animations:FadeSlideIn(restoreWrap, restoreRestPos, -8)
    		else
    			visible = true
    			popupLayer.Visible = true
    			Animations:FadeSlideOut(restoreWrap, restoreRestPos, -8)
    			Animations:FadeSlideIn(wrapper, restPosition, Theme.Motion.SlideOffset)
    			task.defer(UpdateIndicator, false)
    		end
    		SyncCursorUnlock()
    	end

    	maid:Give(minBtn.MouseButton1Click:Connect(function()
    		if not IsWindowLocked() then
    			SetMinimized(true)
    		end
    	end))
    	maid:Give(restoreBtn.MouseButton1Click:Connect(function()
    		if not restoreMoved and not IsWindowLocked() then
    			SetMinimized(false)
    		end
    	end))

    	------------------------------------------------------------------------------------------------
    	-- Floating Mobile Toggle Crystal Button (48x48, draggable, rotating ruby rhombus + mini-burst)
    	------------------------------------------------------------------------------------------------

    	local mobileEnabled: boolean
    	if type(o.MobileButton) == "boolean" then
    		mobileEnabled = o.MobileButton
    	else
    		mobileEnabled = UIS.TouchEnabled and (not UIS.KeyboardEnabled)
    	end
    	local mobileGen = 0
    	local mobileRestPos = UDim2.fromOffset(18, 176)
    	local mobileButtonHooks: { (boolean) -> () } = {}

    	local mobileWrap = New("Frame", {
    		Name = "MobileToggle",
    		Visible = false,
    		AnchorPoint = Vector2.new(0, 0),
    		Position = mobileRestPos,
    		Size = UDim2.fromOffset(48, 48),
    		BackgroundTransparency = 1,
    		ClipsDescendants = false,
    		ZIndex = 205,
    		Parent = gui,
    	})

    	local mobileHovered = false
    	local mobileBtn = New("TextButton", {
    		Text = "",
    		AutoButtonColor = false,
    		Size = UDim2.fromScale(1, 1),
    		BackgroundTransparency = 0.04,
    		ZIndex = 206,
    		Theme = {
    			BackgroundColor3 = function(p)
    				return if mobileHovered then p.SurfaceHover else p.Elevated
    			end,
    		},
    		Parent = mobileWrap,
    	})
    	Core.Corner(mobileBtn, 12)
    	Core.CrystalStroke(mobileBtn, 1.3, 135, 0.08, 22)
    	Core.AddGlassRimLight(mobileBtn, 2)

    	-- Soft breathing radial aura inside Mobile Toggle button
    	local mobileAura = Core.Glow(mobileBtn, 62, "Accent", 0.54, 206)
    	local mobAuraMin = if mobileAura:IsA("ImageLabel") then 0.48 else 0.72
    	local mobAuraMax = if mobileAura:IsA("ImageLabel") then 0.68 else 0.88
    	Core.AddBreathingGlow(mobileAura, mobAuraMin, mobAuraMax, 1.85, 0.4)

    	-- Matching animated rotating crystal rhombus (same craft as sidebar Ruby Crest)
    	local mobileGem = New("Frame", {
    		Name = "MobileRhombus",
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.5),
    		Size = UDim2.fromOffset(22, 22),
    		Rotation = 45,
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		Active = false,
    		ZIndex = 207,
    		Parent = mobileBtn,
    	})
    	Core.Corner(mobileGem, 4)
    	Core.Stroke(mobileGem, "AccentGlow", 1.1, 0.25)
    	local mobileGemGrad = New("UIGradient", {
    		Rotation = 45,
    		Parent = mobileGem,
    	})
    	Theme:BindGradient(mobileGemGrad, function(p)
    		return ColorSequence.new({
    			ColorSequenceKeypoint.new(0.00, p.AccentDark),
    			ColorSequenceKeypoint.new(0.28, p.Accent),
    			ColorSequenceKeypoint.new(0.54, p.AccentGlow),
    			ColorSequenceKeypoint.new(0.76, p.AccentBright),
    			ColorSequenceKeypoint.new(1.00, p.AccentDark),
    		})
    	end)
    	Core.AddLivingRotation(mobileGem, 16, 45)
    	Core.AddOrganicShimmer(mobileGemGrad, 45)

    	local mobileCore = New("Frame", {
    		AnchorPoint = Vector2.new(0.5, 0.5),
    		Position = UDim2.fromScale(0.5, 0.5),
    		Size = UDim2.fromOffset(10, 10),
    		BackgroundTransparency = 0.56,
    		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    		Active = false,
    		ZIndex = 208,
    		Parent = mobileGem,
    	})
    	Core.Corner(mobileCore, 2)
    	local mobileCoreGrad = New("UIGradient", {
    		Rotation = 135,
    		Parent = mobileCore,
    	})
    	Theme:BindGradient(mobileCoreGrad, function(p)
    		return ColorSequence.new({
    			ColorSequenceKeypoint.new(0, p.AccentText),
    			ColorSequenceKeypoint.new(0.5, p.AccentGlow),
    			ColorSequenceKeypoint.new(1, p.AccentBright),
    		})
    	end)
    	Core.AddOrganicShimmer(mobileCoreGrad, 135)

    	-- Pre-register exact rest transparencies so FadeSlideIn/Out always restores cleanly
    	Animations:SetRestTransparency(mobileWrap, "BackgroundTransparency", 1)
    	Animations:SetRestTransparency(mobileBtn, "BackgroundTransparency", 0.04)
    	Animations:SetRestTransparency(mobileGem, "BackgroundTransparency", 0)
    	Animations:SetRestTransparency(mobileCore, "BackgroundTransparency", 0.56)

    	maid:Give(mobileBtn.MouseEnter:Connect(function()
    		mobileHovered = true
    		Theme:Refresh(mobileBtn, true)
    	end))
    	maid:Give(mobileBtn.MouseLeave:Connect(function()
    		mobileHovered = false
    		Theme:Refresh(mobileBtn, true)
    	end))

    	-- Scale-independent screen dragging with 6px threshold (tap toggles menu + crystal mini-burst!)
    	local mobileDragging = false
    	local mobileDragMoved = false
    	local mobileStartMouse: Vector3? = nil
    	local mobileStartPos: UDim2? = nil

    	maid:Give(mobileBtn.InputBegan:Connect(function(input)
    		if Core.IsPointer(input) then
    			mobileDragging = true
    			mobileDragMoved = false
    			mobileStartMouse = input.Position
    			mobileStartPos = mobileWrap.Position
    		end
    	end))
    	maid:Give(UIS.InputChanged:Connect(function(input)
    		if mobileDragging and mobileStartMouse and mobileStartPos
    			and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
    			local delta = input.Position - mobileStartMouse
    			local dist = math.sqrt(delta.X * delta.X + delta.Y * delta.Y)
    			if dist >= 6 then
    				mobileDragMoved = true
    			end
    			if mobileDragMoved then
    				local view = gui.AbsoluteSize
    				local nx = math.clamp(mobileStartPos.X.Offset + delta.X, 8, math.max(8, view.X - 56))
    				local ny = math.clamp(mobileStartPos.Y.Offset + delta.Y, 48, math.max(48, view.Y - 56))
    				mobileRestPos = UDim2.fromOffset(math.round(nx), math.round(ny))
    				mobileWrap.Position = mobileRestPos
    			end
    		end
    	end))
    	maid:Give(UIS.InputEnded:Connect(function(input)
    		if mobileDragging and Core.IsPointer(input) then
    			mobileDragging = false
    			if not mobileDragMoved and not IsWindowLocked() and not introActive then
    				local centerPos = Vector2.new(
    					mobileWrap.AbsolutePosition.X - gui.AbsolutePosition.X + mobileWrap.AbsoluteSize.X * 0.5,
    					mobileWrap.AbsolutePosition.Y - gui.AbsolutePosition.Y + mobileWrap.AbsoluteSize.Y * 0.5
    				)
    				Animations:PlayMiniBurst(gui, centerPos, 17, 210)
    				if minimized then
    					SetMinimized(false)
    				else
    					SetVisible(not visible)
    				end
    			end
    		end
    	end))

    	local function SetMobileButtonInternal(enabled: boolean, animate: boolean?)
    		if IsWindowLocked() then
    			return
    		end
    		local nextVal = enabled == true
    		mobileEnabled = nextVal
    		mobileGen += 1
    		local myGen = mobileGen

    		if mobileEnabled then
    			local view = gui.AbsoluteSize
    			local cx = math.clamp(mobileRestPos.X.Offset, 8, math.max(8, view.X - 56))
    			local cy = math.clamp(mobileRestPos.Y.Offset, 48, math.max(48, view.Y - 56))
    			mobileRestPos = UDim2.fromOffset(math.round(cx), math.round(cy))
    			if not mobileWrap.Visible then
    				local dur = if animate == false or Theme.Motion.Duration <= 0 then 0 else 0.16
    				Animations:FadeSlideIn(mobileWrap, mobileRestPos, -6, dur)
    			end
    		else
    			Animations:Cancel(mobileWrap)
    			if not mobileWrap.Visible or animate == false or Theme.Motion.Duration <= 0 then
    				Animations:HideImmediate(mobileWrap, mobileRestPos)
    			else
    				Animations:FadeSlideOut(mobileWrap, mobileRestPos, -6, function()
    					if mobileGen == myGen and not mobileEnabled and mobileWrap.Parent then
    						mobileWrap.Visible = false
    					end
    				end, 0.14)
    			end
    		end

    		for _, hook in mobileButtonHooks do
    			hook(mobileEnabled)
    		end
    	end
    	maid:Give(closeBtn.MouseButton1Click:Connect(function()
    		if IsWindowLocked() then
    			return
    		end
    		SetVisible(false)
    		if toggleKey then
    			Notifications:Notify({
    				Title = tostring(o.Title or "Veylith") .. " Hidden",
    				Content = "Press " .. Core.KeyLabel(toggleKey) .. " to reopen the menu.",
    				Type = "Info",
    				Duration = 3.5,
    			})
    		end
    	end))
    	maid:Give(UIS.InputBegan:Connect(function(input, processed)
    		if processed or not toggleKey or introActive or IsWindowLocked() then
    			return
    		end
    		if toggleKey.EnumType == Enum.KeyCode and input.KeyCode == toggleKey then
    			if minimized then
    				SetMinimized(false)
    			else
    				SetVisible(not visible)
    			end
    		elseif toggleKey.EnumType == Enum.UserInputType and input.UserInputType == toggleKey then
    			if minimized then
    				SetMinimized(false)
    			else
    				SetVisible(not visible)
    			end
    		end
    	end))

    	------------------------------------------------------------------------------------------------
    	-- Global Live Component Search (Adaptive 1..4 Cols across ALL tabs simultaneously!)
    	------------------------------------------------------------------------------------------------

    	local isSearchActive = false

    	local function ApplySearch()
    		local query = string.lower((searchInput.Text:gsub("^%s+", ""):gsub("%s+$", "")))
    		CloseAllPopups(nil, true)

    		if query == "" then
    			if isSearchActive then
    				isSearchActive = false
    				searchResultsPage.Visible = false
    				for _, tabObj in tabs do
    					tabObj.RestoreSections()
    				end
    				if selectedTab then
    					selectedTab.Page.Visible = true
    				end
    			end
    			return
    		end

    		isSearchActive = true
    		for _, tabObj in tabs do
    			tabObj.Page.Visible = false
    		end
    		searchResultsPage.Visible = true
    		srGrid.ApplyCols(currentColCount)

    		local fullMatches = 0
    		local colMatches = 0
    		for _, tabObj in tabs do
    			if tabObj.Searchable then
    				fullMatches, colMatches = tabObj.CollectSearchMatches(query, srFullHolder, srGrid.Columns, currentColCount, fullMatches, colMatches)
    			else
    				tabObj.RestoreSections()
    			end
    		end

    		local totalMatches = fullMatches + colMatches
    		srEmptyLabel.Visible = totalMatches == 0
    		srFullHolder.Visible = fullMatches > 0
    		srBentoRow.Visible = colMatches > 0
    		srScroll.CanvasPosition = Vector2.new(0, 0)
    		task.defer(SyncSearchHeight)
    	end
    	maid:Give(searchInput:GetPropertyChangedSignal("Text"):Connect(ApplySearch))

    	-- Reflow Bento columns ONLY when the computed column count (1..4) actually changes!
    	CheckColumnReflow = function(mainW: number)
    		local nextCols = ComputeColCount(mainW)
    		if nextCols == currentColCount then
    			return
    		end
    		currentColCount = nextCols
    		srGrid.ApplyCols(currentColCount)
    		if isSearchActive then
    			ApplySearch()
    		else
    			for _, tabObj in tabs do
    				if type(tabObj.Reflow) == "function" then
    					tabObj.Reflow(currentColCount)
    				end
    			end
    		end
    	end

    	------------------------------------------------------------------------------------------------
    	-- Tab & Section Builders
    	------------------------------------------------------------------------------------------------

    	local tabCascadeGen = 0
    	local cascadeThreads: { thread } = {}

    	local function CancelCascadeThreads()
    		for _, th in cascadeThreads do
    			pcall(task.cancel, th)
    		end
    		table.clear(cascadeThreads)
    	end
    	maid:Give(CancelCascadeThreads)

    	local function ResetTabCards(tabObj: any)
    		if not tabObj or type(tabObj.Sections) ~= "table" then
    			return
    		end
    		local restBg = Theme.Current.CardTransparency or 0.02
    		for _, sec in tabObj.Sections do
    			if sec.ContentFrame and sec.ContentFrame.Parent then
    				Animations:Cancel(sec.ContentFrame)
    				sec.ContentFrame.Position = UDim2.fromOffset(0, 0)
    			end
    			if sec.Card and sec.Card.Parent then
    				Animations:Cancel(sec.Card)
    				sec.Card.BackgroundTransparency = restBg
    			end
    			if sec.Stroke and sec.Stroke.Parent then
    				Animations:Cancel(sec.Stroke)
    				sec.Stroke.Transparency = 0.22
    			end
    		end
    	end

    	local function CascadeTabCards(tabObj: any)
    		CancelCascadeThreads()
    		tabCascadeGen += 1
    		local myGen = tabCascadeGen
    		if not tabObj or type(tabObj.Sections) ~= "table" then
    			return
    		end
    		if Theme.Motion.Duration <= 0 then
    			ResetTabCards(tabObj)
    			return
    		end

    		local ordered: { any } = {}
    		for _, sec in tabObj.Sections do
    			if sec.IsFullWidth and sec.Card and sec.Card.Visible then
    				table.insert(ordered, sec)
    			end
    		end
    		for _, sec in tabObj.Sections do
    			if not sec.IsFullWidth and sec.Card and sec.Card.Visible then
    				table.insert(ordered, sec)
    			end
    		end

    		local restBg = Theme.Current.CardTransparency or 0.02
    		for idx, sec in ordered do
    			local cf: Frame? = sec.ContentFrame
    			local cd: Frame? = sec.Card
    			local st: UIStroke? = sec.Stroke
    			if cf and cd and st and cd.Parent then
    				Animations:Cancel(cf)
    				Animations:Cancel(cd)
    				Animations:Cancel(st)
    				cf.Position = UDim2.fromOffset(0, 8)
    				cd.BackgroundTransparency = 0.58
    				st.Transparency = 0.82

    				local delaySec = math.min(0.11, (idx - 1) * 0.025)
    				local function RevealOne()
    					if tabCascadeGen ~= myGen or destroyed or selectedTab ~= tabObj then
    						return
    					end
    					if cf.Parent then
    						Animations:Tween(cf, { Position = UDim2.fromOffset(0, 0) }, 0.20, Enum.EasingStyle.Quint)
    					end
    					if cd.Parent then
    						Animations:Tween(cd, { BackgroundTransparency = restBg }, 0.18, Enum.EasingStyle.Quint)
    					end
    					if st.Parent then
    						Animations:Tween(st, { Transparency = 0.22 }, 0.18, Enum.EasingStyle.Quint)
    					end
    				end

    				if delaySec <= 0 then
    					RevealOne()
    				else
    					local th = task.delay(delaySec, RevealOne)
    					table.insert(cascadeThreads, th)
    				end
    			end
    		end
    	end

    	local function SelectTabInternal(tabObj: any)
    		-- Clicking any sidebar tab exits active global search cleanly so the chosen tab is shown
    		if isSearchActive then
    			searchInput.Text = ""
    		end
    		if selectedTab == tabObj then
    			if selectedTab then
    				selectedTab.Page.Visible = true
    			end
    			return
    		end
    		CloseAllPopups(nil, true)
    		HideTooltip(nil)
    		local prev = selectedTab
    		selectedTab = tabObj

    		if prev then
    			ResetTabCards(prev)
    			prev.RefreshButton()
    			Animations:HideImmediate(prev.Page, UDim2.fromOffset(0, 0))
    		end

    		tabObj.RefreshButton()
    		if prev ~= nil then
    			Animations:FadeSlideIn(tabObj.Page, UDim2.fromOffset(0, 0), Theme.Motion.TabSlideOffset, Theme.Motion.Fast)
    			CascadeTabCards(tabObj)
    		else
    			tabObj.Page.Position = UDim2.fromOffset(0, 0)
    			tabObj.Page.Visible = true
    		end
    		task.defer(UpdateIndicator, prev ~= nil)
    	end

    	local function CreateTab(tabConfigOrName: any, iconArg: string?)
    		local tabCfg: { [string]: any }
    		if type(tabConfigOrName) == "string" then
    			tabCfg = { Name = tabConfigOrName, Icon = iconArg }
    		else
    			tabCfg = tabConfigOrName or {}
    		end

    		local tabName = tostring(tabCfg.Name or ("Tab " .. tostring(#tabs + 1)))
    		local tabIcon = tabCfg.Icon or "grid"
    		local fixedSingleCol = tabCfg.Columns == 1
    		local tabSearchable = tabCfg.Searchable ~= false

    		local hovered = false
    		local tabBtn = New("TextButton", {
    			Text = "",
    			AutoButtonColor = false,
    			Size = if sidebarExpanded then UDim2.new(1, -6, 0, 40) else UDim2.fromOffset(46, 46),
    			LayoutOrder = #tabs + 1,
    			Theme = {
    				BackgroundColor3 = function(p)
    					if selectedTab and selectedTab.Button == tabBtn then
    						return Color3.fromRGB(255, 255, 255)
    					elseif hovered then
    						return p.SurfaceHover
    					end
    					return p.Surface
    				end,
    			},
    			Parent = tabRail,
    		})
    		Core.Corner(tabBtn, 10)
    		local tabStroke = Core.Stroke(tabBtn, function(p)
    			if selectedTab and selectedTab.Button == tabBtn then
    				return p.AccentGlow
    			elseif hovered then
    				return p.StrokeHover
    			end
    			return p.Stroke
    		end, 1, 0.28)
    		local tabGrad = New("UIGradient", {
    			Rotation = 135,
    			Enabled = false,
    			Parent = tabBtn,
    		})
    		Theme:BindGradient(tabGrad, function(p)
    			return ColorSequence.new({
    				ColorSequenceKeypoint.new(0.0, p.AccentBright),
    				ColorSequenceKeypoint.new(0.55, p.Accent),
    				ColorSequenceKeypoint.new(1.0, p.AccentDark),
    			})
    		end)
    		Core.AddLivingGradient(tabGrad, "rotate", 20, 135)

    		local iconColorFn = function(p)
    			if selectedTab and selectedTab.Button == tabBtn then
    				return p.AccentText
    			elseif hovered then
    				return p.Text
    			end
    			return p.SubText
    		end

    		-- Icon container anchors BOTH the radial glow and the icon glyph together in Compact & Expanded modes
    		local iconSlot = New("Frame", {
    			Name = "IconSlot",
    			AnchorPoint = Vector2.new(0.5, 0.5),
    			Position = if sidebarExpanded then UDim2.new(0, 20, 0.5, 0) else UDim2.fromScale(0.5, 0.5),
    			Size = if sidebarExpanded then UDim2.fromOffset(22, 22) else UDim2.fromOffset(26, 26),
    			BackgroundTransparency = 1,
    			Active = false,
    			ZIndex = tabBtn.ZIndex,
    			Parent = tabBtn,
    		})
    		local tabGlow = Core.Glow(iconSlot, if sidebarExpanded then 36 else 44, "AccentGlow", 1, tabBtn.ZIndex)
    		local iconObj = Core.Icon(iconSlot, tostring(tabIcon), if sidebarExpanded then 20 else 26, iconColorFn, {
    			Position = UDim2.fromScale(0.5, 0.5),
    			ZIndex = tabBtn.ZIndex + 1,
    		})
    		local tabNameLbl = Core.Text({
    			Text = tabName,
    			Font = Enum.Font.GothamMedium,
    			TextSize = 13,
    			TextTruncate = Enum.TextTruncate.AtEnd,
    			Position = UDim2.fromOffset(38, 0),
    			Size = UDim2.new(1, -44, 1, 0),
    			Visible = sidebarExpanded,
    			ZIndex = tabBtn.ZIndex + 1,
    			Theme = { TextColor3 = iconColorFn },
    			Parent = tabBtn,
    		})

    		local function ApplySidebarMode(expanded: boolean)
    			tabBtn.Size = if expanded then UDim2.new(1, -6, 0, 40) else UDim2.fromOffset(46, 46)
    			iconSlot.Position = if expanded then UDim2.new(0, 20, 0.5, 0) else UDim2.fromScale(0.5, 0.5)
    			iconSlot.Size = if expanded then UDim2.fromOffset(22, 22) else UDim2.fromOffset(26, 26)
    			iconObj.Size = if expanded then UDim2.fromOffset(20, 20) else UDim2.fromOffset(26, 26)
    			tabGlow.Size = if expanded then UDim2.fromOffset(36, 36) else UDim2.fromOffset(44, 44)
    			tabNameLbl.Visible = expanded
    		end

    		if type(tabCfg.IconUrl) == "string" and tabCfg.IconUrl ~= "" then
    			local customIcon = New("ImageLabel", {
    				AnchorPoint = Vector2.new(0.5, 0.5),
    				Position = UDim2.fromScale(0.5, 0.5),
    				Size = UDim2.fromOffset(22, 22),
    				BackgroundTransparency = 1,
    				ScaleType = Enum.ScaleType.Fit,
    				ZIndex = tabBtn.ZIndex + 1,
    				Visible = false,
    				Parent = iconSlot,
    			})
    			Assets:ApplyAsync(customIcon, "tab_" .. tabName, tabCfg.IconUrl, function(loaded)
    				if loaded and iconObj.Parent then
    					iconObj.Visible = false
    				end
    			end)
    		end

    		local page = New("Frame", {
    			Name = "Page_" .. tabName,
    			Visible = false,
    			Position = UDim2.fromOffset(0, 0),
    			Size = UDim2.fromScale(1, 1),
    			BackgroundTransparency = 1,
    			Parent = pagesHost,
    		})

    		local scroll = New("ScrollingFrame", {
    			Position = UDim2.fromOffset(0, 0),
    			Size = UDim2.new(1, -6, 1, 0),
    			BackgroundTransparency = 1,
    			ScrollBarThickness = 3,
    			ScrollBarImageTransparency = 0.22,
    			CanvasSize = UDim2.new(),
    			AutomaticCanvasSize = Enum.AutomaticSize.Y,
    			ClipsDescendants = true,
    			Theme = { ScrollBarImageColor3 = "Accent" },
    			Parent = page,
    		})
    		-- Generous internal padding (PaddingBottom = 20 + explicit spacer) so last row never clips!
    		Core.Padding(scroll, 12, 16, 20, 14)
    		Core.List(scroll, 10)

    		local fullHolder = New("Frame", {
    			Size = UDim2.new(1, 0, 0, 0),
    			BackgroundTransparency = 1,
    			Visible = false,
    			LayoutOrder = 1,
    			Parent = scroll,
    		})
    		local fullList = Core.List(fullHolder, 10)

    		local bentoRow = New("Frame", {
    			Size = UDim2.new(1, 0, 0, 0),
    			BackgroundTransparency = 1,
    			Visible = not fixedSingleCol,
    			LayoutOrder = 2,
    			Parent = scroll,
    		})
    		local bentoGrid = CreateAdaptiveGrid(bentoRow, 12)
    		local activeTabCols = if fixedSingleCol then 1 else currentColCount
    		bentoGrid.ApplyCols(activeTabCols)

    		New("Frame", {
    			Name = "BottomSpacer",
    			Size = UDim2.new(1, 0, 0, 10),
    			BackgroundTransparency = 1,
    			LayoutOrder = 99,
    			Parent = scroll,
    		})

    		local function SyncBentoHeight()
    			fullHolder.Size = UDim2.new(1, 0, 0, fullList.AbsoluteContentSize.Y)
    			bentoRow.Size = UDim2.new(1, 0, 0, bentoGrid.MaxHeight(activeTabCols))
    		end
    		maid:Give(fullList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(SyncBentoHeight))
    		for _, listObj in bentoGrid.Lists do
    			maid:Give(listObj:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(SyncBentoHeight))
    		end

    		local sections: { any } = {}

    		local function ReflowTab(targetCols: number)
    			local effCols = if fixedSingleCol then 1 else math.clamp(targetCols, 1, 4)
    			activeTabCols = effCols
    			bentoGrid.ApplyCols(effCols)

    			local colHeights: { number } = { 0, 0, 0, 0 }
    			local hasFull = false
    			local hasCol = false

    			for _, sec in sections do
    				if sec.IsFullWidth then
    					hasFull = true
    					sec.SetHomeParent(fullHolder)
    				else
    					hasCol = true
    					local pickCol = 1
    					if effCols == 1 then
    						pickCol = 1
    					elseif effCols == 2 and sec.Side == "left" then
    						pickCol = 1
    					elseif effCols == 2 and sec.Side == "right" then
    						pickCol = 2
    					else
    						local bestIdx = 1
    						local bestH = colHeights[1]
    						for ci = 2, effCols do
    							if colHeights[ci] < bestH then
    								bestH = colHeights[ci]
    								bestIdx = ci
    							end
    						end
    						pickCol = bestIdx
    					end
    					local estH = math.max(96, sec.Card.AbsoluteSize.Y)
    					colHeights[pickCol] += estH + 11
    					sec.SetHomeParent(bentoGrid.Columns[pickCol])
    				end
    			end

    			fullHolder.Visible = hasFull
    			bentoRow.Visible = hasCol and (not fixedSingleCol)
    			task.defer(SyncBentoHeight)
    		end

    		local function RefreshTabButton()
    			local isActive = selectedTab and selectedTab.Button == tabBtn
    			local targetTrans = if isActive then 0.14 elseif hovered then 0.14 else 0.45
    			local strokeTrans = if isActive then 0.08 elseif hovered then 0.22 else 0.38
    			tabBtn.BackgroundTransparency = targetTrans
    			tabStroke.Transparency = strokeTrans
    			Animations:SetRestTransparency(tabBtn, "BackgroundTransparency", targetTrans)
    			Animations:SetRestTransparency(tabStroke, "Transparency", strokeTrans)
    			tabGrad.Enabled = isActive == true
    			Core.SetGlowTransparency(tabGlow, if isActive then 0.56 else 1, true)
    			Theme:Refresh(tabBtn, true)
    			Theme:Refresh(tabStroke, true)
    			Theme:Refresh(tabNameLbl, true)
    			Core.RefreshIcon(iconObj, true)
    		end

    		local tabInternal = {
    			Name = tabName,
    			Button = tabBtn,
    			Page = page,
    			Sections = sections,
    			Searchable = tabSearchable,
    			RefreshButton = RefreshTabButton,
    			ApplySidebarMode = ApplySidebarMode,
    			SyncHeight = SyncBentoHeight,
    			Reflow = ReflowTab,
    			RestoreSections = function()
    				for _, sec in sections do
    					sec.RestoreHome()
    				end
    				ReflowTab(currentColCount)
    			end,
    			CollectSearchMatches = function(query: string, fullTarget: Frame, colTargets: { Frame }, numCols: number, fIdx: number, cIdx: number): (number, number)
    				for _, sec in sections do
    					local matched, isFull = sec.ApplyGlobalSearch(query, fullTarget, colTargets, numCols, fIdx, cIdx)
    					if matched then
    						if isFull then
    							fIdx += 1
    						else
    							cIdx += 1
    						end
    					end
    				end
    				return fIdx, cIdx
    			end,
    		}
    		table.insert(tabs, tabInternal)

    		maid:Give(tabBtn:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
    			if selectedTab == tabInternal then
    				UpdateIndicator(false)
    			end
    		end))
    		maid:Give(tabBtn:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    			if selectedTab == tabInternal then
    				UpdateIndicator(false)
    			end
    		end))
    		maid:Give(tabBtn.MouseEnter:Connect(function()
    			hovered = true
    			RefreshTabButton()
    			if not sidebarExpanded then
    				ScheduleTooltip(tabBtn, tabName)
    			end
    		end))
    		maid:Give(tabBtn.MouseLeave:Connect(function()
    			hovered = false
    			RefreshTabButton()
    			HideTooltip(tabBtn)
    		end))
    		maid:Give(tabBtn.MouseButton1Click:Connect(function()
    			SelectTabInternal(tabInternal)
    		end))

    		-- Section Factory
    		local function CreateSection(secConfigOrName: any, secOptsArg: { [string]: any }?)
    			local sc: { [string]: any }
    			if type(secConfigOrName) == "string" then
    				sc = secOptsArg or {}
    				sc.Name = secConfigOrName
    			else
    				sc = secConfigOrName or {}
    			end

    			local secTitle = tostring(sc.Name or sc.Title or "Section")
    			local side = tostring(sc.Side or "Auto"):lower()
    			local isFullWidth = fixedSingleCol or (sc.FullWidth == true) or (sc.Span == 2) or (side == "full")
    			local homeParent: Instance = if isFullWidth then fullHolder else bentoGrid.Columns[1]
    			if isFullWidth then
    				fullHolder.Visible = true
    			end

    			local homeOrder = Core.NextOrder()
    			local userVisible = true

    			local cardHovered = false
    			-- Decoupled OuterCard + DecorLayer + ContentFrame so CRL spotlight never inflates card height!
    			local card = New("Frame", {
    				Size = UDim2.new(1, 0, 0, 56),
    				AutomaticSize = Enum.AutomaticSize.None,
    				ClipsDescendants = false,
    				LayoutOrder = homeOrder,
    				Theme = {
    					BackgroundColor3 = "Surface",
    					BackgroundTransparency = "CardTransparency",
    				},
    				Parent = homeParent,
    			})
    			Core.Corner(card, 11)
    			local cardStroke = Core.Stroke(card, function(p)
    				return if cardHovered then p.StrokeHover:Lerp(p.Accent, 0.38) else p.Stroke
    			end, 1, 0.22)
    			maid:Give(card.MouseEnter:Connect(function()
    				cardHovered = true
    				Theme:Refresh(cardStroke, true)
    				Animations:Tween(cardStroke, { Transparency = 0.06 }, "Fast", Theme.Motion.ColorStyle)
    			end))
    			maid:Give(card.MouseLeave:Connect(function()
    				cardHovered = false
    				Theme:Refresh(cardStroke, true)
    				Animations:Tween(cardStroke, { Transparency = 0.22 }, "Fast", Theme.Motion.ColorStyle)
    			end))

    			local cardDecor = New("Frame", {
    				Name = "DecorLayer",
    				Size = UDim2.fromScale(1, 1),
    				BackgroundTransparency = 1,
    				ClipsDescendants = true,
    				ZIndex = 1,
    				Parent = card,
    			})
    			Core.Corner(cardDecor, 11)

    			local function IsSectionPageVisible(): boolean
    				return isSearchActive or selectedTab == tabInternal
    			end

    			revealManager.Register(card, {
    				DecorLayer = cardDecor,
    				CornerRadius = 11,
    				SpotlightSize = 190,
    				SurfaceTransparency = 0.90,
    				BorderTransparency = 0.24,
    				Radius = 110,
    				IsVisible = IsSectionPageVisible,
    				Maid = maid,
    			})

    			local cardInner = New("Frame", {
    				Name = "ContentFrame",
    				Size = UDim2.new(1, 0, 0, 0),
    				AutomaticSize = Enum.AutomaticSize.Y,
    				BackgroundTransparency = 1,
    				ZIndex = 3,
    				Parent = card,
    			})
    			Core.Padding(cardInner, 13, 14, 14, 14)
    			local cardInnerList = Core.List(cardInner, 9)

    			local function SyncCardHeight()
    				if not card.Parent then
    					return
    				end
    				local scScale = math.max(0.5, currentScale)
    				local listH = cardInnerList.AbsoluteContentSize.Y
    				local contentH = if listH > 0 then (listH / scScale + 27) else (cardInner.AbsoluteSize.Y / scScale)
    				card.Size = UDim2.new(1, 0, 0, math.max(48, math.ceil(contentH)))
    			end
    			maid:Give(cardInner:GetPropertyChangedSignal("AbsoluteSize"):Connect(SyncCardHeight))
    			maid:Give(cardInnerList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(SyncCardHeight))
    			task.defer(SyncCardHeight)

    			local collapsed = false
    			local secHeader = New("TextButton", {
    				Text = "",
    				AutoButtonColor = false,
    				Size = UDim2.new(1, 0, 0, 24),
    				BackgroundTransparency = 1,
    				LayoutOrder = 1,
    				Parent = cardInner,
    			})

    			local accentPill = New("Frame", {
    				AnchorPoint = Vector2.new(0, 0.5),
    				Position = UDim2.new(0, 0, 0.5, 0),
    				Size = UDim2.fromOffset(3, 15),
    				Theme = { BackgroundColor3 = "AccentBright" },
    				Parent = secHeader,
    			})
    			Core.Corner(accentPill, 2)

    			local secTitleLabel = Core.Text({
    				Text = secTitle,
    				Font = Enum.Font.GothamBold,
    				TextSize = 15,
    				TextTruncate = Enum.TextTruncate.AtEnd,
    				Position = UDim2.fromOffset(11, 0),
    				Size = UDim2.new(1, if sc.Collapsible then -30 else -11, 1, 0),
    				Parent = secHeader,
    			})

    			local secDivider = New("Frame", {
    				Size = UDim2.new(1, 0, 0, 1),
    				LayoutOrder = 2,
    				Theme = { BackgroundColor3 = "Stroke" },
    				Parent = cardInner,
    			})
    			New("UIGradient", {
    				Transparency = NumberSequence.new({
    					NumberSequenceKeypoint.new(0, 0.1),
    					NumberSequenceKeypoint.new(0.55, 0.35),
    					NumberSequenceKeypoint.new(1, 0.9),
    				}),
    				Parent = secDivider,
    			})

    			local container = New("Frame", {
    				Size = UDim2.new(1, 0, 0, 0),
    				AutomaticSize = Enum.AutomaticSize.Y,
    				BackgroundTransparency = 1,
    				LayoutOrder = 3,
    				Parent = cardInner,
    			})
    			Core.List(container, 7)

    			if sc.Collapsible then
    				local chev = Core.Icon(secHeader, "chevron_down", 18, "SubText", {
    					AnchorPoint = Vector2.new(1, 0.5),
    					Position = UDim2.new(1, -2, 0.5, 0),
    				})
    				local function ApplyCollapse()
    					container.Visible = not collapsed
    					secDivider.Visible = not collapsed
    					Core.SetIcon(chev, if collapsed then "chevron_right" else "chevron_down")
    					task.defer(SyncBentoHeight)
    				end
    				maid:Give(secHeader.MouseButton1Click:Connect(function()
    					collapsed = not collapsed
    					ApplyCollapse()
    				end))
    				if sc.Collapsed then
    					collapsed = true
    					ApplyCollapse()
    				end
    			end

    			local searchEntries: { any } = {}
    			local baseTitle = secTitle
    			local sectionSearchTitle = string.lower(secTitle .. " " .. tabName)

    			local secInternal = {
    				Card = card,
    				Header = secHeader,
    				ContentFrame = cardInner,
    				Stroke = cardStroke,
    				Container = container,
    				Side = side,
    				IsFullWidth = isFullWidth,
    				SetHomeParent = function(newParent: Instance)
    					homeParent = newParent
    					if not isSearchActive and card.Parent ~= homeParent then
    						card.Parent = homeParent
    					end
    				end,
    				RestoreHome = function()
    					for _, entry in searchEntries do
    						entry.SetMatched(true)
    					end
    					secTitleLabel.Text = baseTitle
    					card.LayoutOrder = homeOrder
    					if card.Parent ~= homeParent then
    						card.Parent = homeParent
    					end
    					card.Visible = userVisible
    				end,
    				ApplyGlobalSearch = function(query: string, fullTarget: Frame, colTargets: { Frame }, numCols: number, fullIdx: number, colIdx: number): (boolean, boolean)
    					if not userVisible then
    						card.Visible = false
    						return false, isFullWidth
    					end
    					local titleMatches = string.find(sectionSearchTitle, query, 1, true) ~= nil
    					local anyVisible = false
    					for _, entry in searchEntries do
    						local match = titleMatches or entry.Matches(query)
    						entry.SetMatched(match)
    						if match and entry.IsUserVisible() then
    							anyVisible = true
    						end
    					end
    					if titleMatches or anyVisible then
    						secTitleLabel.Text = string.format("[%s] %s", tabName, baseTitle)
    						if isFullWidth then
    							card.LayoutOrder = fullIdx + 1
    							card.Parent = fullTarget
    						else
    							card.LayoutOrder = colIdx + 1
    							local targetCol = colTargets[(colIdx % math.max(1, numCols)) + 1] or colTargets[1]
    							card.Parent = targetCol
    						end
    						card.Visible = true
    						return true, isFullWidth
    					else
    						if card.Parent ~= homeParent then
    							card.Parent = homeParent
    						end
    						card.LayoutOrder = homeOrder
    						card.Visible = false
    						return false, isFullWidth
    					end
    				end,
    			}
    			table.insert(sections, secInternal)
    			ReflowTab(currentColCount)

    			local sectionCtx = {
    				Container = container,
    				WindowMaid = maid,
    				Gui = gui,
    				PopupLayer = popupLayer,
    				GetScale = function(): number
    					return currentScale
    				end,
    				IsPageVisible = function(): boolean
    					return visible and not minimized and not destroyed and IsSectionPageVisible()
    				end,
    				RegisterReveal = function(target: GuiObject, revealOpts: { [string]: any }?)
    					local rOpts = if type(revealOpts) == "table" then table.clone(revealOpts) else {}
    					if rOpts.IsVisible == nil then
    						rOpts.IsVisible = IsSectionPageVisible
    					end
    					return revealManager.Register(target, rOpts)
    				end,
    				ShowTooltip = function(target: GuiObject, text: string)
    					ScheduleTooltip(target, text, 0.55, true)
    				end,
    				HideTooltip = function(target: GuiObject?)
    					HideTooltip(target)
    				end,
    				RegisterPopup = function(inst: Instance, closeFn: (boolean?) -> ())
    					popups[inst] = closeFn
    				end,
    				UnregisterPopup = function(inst: Instance)
    					popups[inst] = nil
    				end,
    				CloseOtherPopups = function(except: Instance?)
    					CloseAllPopups(except, false)
    				end,
    				RegisterSearch = function(entry: any)
    					table.insert(searchEntries, entry)
    				end,
    				UnregisterSearch = function(entry: any)
    					local idx = table.find(searchEntries, entry)
    					if idx then
    						table.remove(searchEntries, idx)
    					end
    				end,
    			}

    			local sectionApi = Core.FreezeApi({
    				Button = function(_, cfg) return Inputs.CreateButton(sectionCtx, cfg) end,
    				Toggle = function(_, cfg) return Inputs.CreateToggle(sectionCtx, cfg) end,
    				Slider = function(_, cfg) return Inputs.CreateSlider(sectionCtx, cfg) end,
    				Input = function(_, cfg) return Inputs.CreateInput(sectionCtx, cfg) end,
    				Textbox = function(_, cfg) return Inputs.CreateInput(sectionCtx, cfg) end,
    				Dropdown = function(_, cfg) return Selection.CreateDropdown(sectionCtx, cfg) end,
    				Checklist = function(_, cfg) return Selection.CreateChecklist(sectionCtx, cfg) end,
    				Keybind = function(_, cfg) return Selection.CreateKeybind(sectionCtx, cfg) end,
    				ColorPicker = function(_, cfg) return Selection.CreateColorPicker(sectionCtx, cfg) end,
    				Label = function(_, cfg) return Display.CreateLabel(sectionCtx, cfg) end,
    				Paragraph = function(_, cfg) return Display.CreateParagraph(sectionCtx, cfg) end,
    				Divider = function(_) return Display.CreateDivider(sectionCtx) end,
    				Banner = function(_, cfg) return Display.CreateBanner(sectionCtx, cfg) end,
    				KeyValue = function(_, cfg) return Display.CreateKeyValue(sectionCtx, cfg) end,
    				ProgressBar = function(_, cfg) return Display.CreateProgressBar(sectionCtx, cfg) end,
    				Console = function(_, cfg) return Display.CreateConsole(sectionCtx, cfg) end,
    				AudioPlayer = function(_, cfg) return Display.CreateAudioPlayer(sectionCtx, cfg) end,
    				MusicPlayer = function(_, cfg) return Display.CreateAudioPlayer(sectionCtx, cfg) end,
    				PlayerProfile = function(_, cfg) return Display.CreatePlayerProfile(sectionCtx, cfg) end,
    				SetTitle = function(_, newText: string)
    					baseTitle = tostring(newText)
    					secTitleLabel.Text = if isSearchActive then string.format("[%s] %s", tabName, baseTitle) else baseTitle
    					sectionSearchTitle = string.lower(baseTitle .. " " .. tabName)
    				end,
    				SetVisible = function(_, vis: boolean)
    					userVisible = vis == true
    					card.Visible = userVisible
    					task.defer(SyncBentoHeight)
    				end,
    			})
    			task.defer(SyncBentoHeight)
    			return sectionApi
    		end

    		if not selectedTab then
    			SelectTabInternal(tabInternal)
    		else
    			RefreshTabButton()
    		end

    		return Core.FreezeApi({
    			Section = function(_, secConfigOrName, secOptsArg)
    				return CreateSection(secConfigOrName, secOptsArg)
    			end,
    			Select = function(_)
    				SelectTabInternal(tabInternal)
    			end,
    		})
    	end

    	------------------------------------------------------------------------------------------------
    	-- Built-in Settings Tab Builder
    	------------------------------------------------------------------------------------------------

    	local DestroyWindow: () -> ()

    	local function AddSettingsTab(cfg: { [string]: any }?)
    		local sc = cfg or {}
    		local tab = CreateTab({
    			Name = tostring(sc.Name or "Settings"),
    			Icon = sc.Icon or "settings",
    			Columns = 2,
    		})

    		local uiSection = tab:Section({ Name = "Interface", Side = "Left" })

    		uiSection:Keybind({
    			Name = "Toggle Menu Key",
    			Default = toggleKey or Enum.KeyCode.RightShift,
    			Hud = false,
    			ChangedCallback = function(newKey)
    				toggleKey = newKey
    				Notifications:Notify({
    					Title = "Menu Keybind Updated",
    					Content = "Press " .. Core.KeyLabel(newKey) .. " to toggle Veylith.",
    					Type = "Info",
    					Duration = 3,
    				})
    			end,
    		})

    		local customAccentPicker: any = nil
    		uiSection:Dropdown({
    			Name = "Theme Palette",
    			Options = Theme:ListPalettes(),
    			Default = Theme.PaletteName,
    			Callback = function(name)
    				if name then
    					Theme:SetPalette(name)
    					if customAccentPicker then
    						customAccentPicker:Set(Theme.Current.Accent, true)
    					end
    				end
    			end,
    		})

    		customAccentPicker = uiSection:ColorPicker({
    			Name = "Custom Accent",
    			Flag = "vlth_custom_accent",
    			Default = Theme.Current.Accent,
    			Tooltip = "Pick any live accent color (auto-derives glow, hover, and contrast text).",
    			Callback = function(col)
    				Theme:SetAccent(col)
    			end,
    		})

    		uiSection:Dropdown({
    			Name = "Theme Motif",
    			Flag = "vlth_motif",
    			Options = Theme:ListMotifs(),
    			Default = Theme:GetMotifSetting(),
    			Tooltip = "Choose background crystal ornament or None for a minimal glass look.",
    			Callback = function(motifName)
    				if motifName then
    					Theme:SetMotif(motifName)
    				end
    			end,
    		})

    		uiSection:Dropdown({
    			Name = "Motion Profile",
    			Options = Theme:ListMotions(),
    			Default = Theme.MotionName,
    			Callback = function(name)
    				if name then
    					Theme:SetMotion(name)
    				end
    			end,
    		})

    		local uiScaleSlider = uiSection:Slider({
    			Name = "UI Scale",
    			Flag = "vlth_ui_scale",
    			Min = 75,
    			Max = 125,
    			Step = 5,
    			Default = math.round(currentScale * 100),
    			Suffix = "%",
    			Callback = function(pct)
    				SetScaleInternal(pct / 100)
    			end,
    		})
    		table.insert(scaleChangeHooks, function(s: number)
    			uiScaleSlider:Set(math.round(s * 100), true)
    		end)

    		uiSection:Slider({
    			Name = "Window Opacity",
    			Flag = "vlth_window_opacity",
    			Min = 65,
    			Max = 100,
    			Step = 1,
    			Default = math.round((1 - Theme:GetWindowTransparency()) * 100),
    			Suffix = "%",
    			Tooltip = "Adjust obsidian glass opacity (100% solid -> 65% translucent glass).",
    			Callback = function(pct)
    				Theme:SetWindowTransparency(1 - pct / 100)
    			end,
    		})

    		local showSidebarToggle = uiSection:Toggle({
    			Name = "Show Sidebar",
    			Flag = "vlth_show_sidebar",
    			Default = sidebarVisible,
    			Tooltip = "Toggle the left navigation sidebar (also available via the header icon).",
    			Callback = function(vis)
    				ApplySidebarState(vis, sidebarExpanded, true)
    			end,
    		})

    		local expandSidebarToggle = uiSection:Toggle({
    			Name = "Expanded Sidebar",
    			Flag = "vlth_expand_sidebar",
    			Default = sidebarExpanded,
    			Tooltip = "Display tab names next to sidebar icons.",
    			Callback = function(exp)
    				ApplySidebarState(sidebarVisible, exp, true)
    			end,
    		})

    		table.insert(sidebarStateHooks, function(vis: boolean, exp: boolean)
    			showSidebarToggle:Set(vis, true)
    			expandSidebarToggle:Set(exp, true)
    		end)

    		local wmToggle = uiSection:Toggle({
    			Name = "Show Watermark",
    			Flag = "vlth_watermark",
    			Default = Hud.GetWatermarkEnabled(),
    			Tooltip = "Display the draggable crystal telemetry pill (Title, FPS, Ping, Time).",
    			Callback = function(enabled)
    				Hud.SetWatermark(enabled)
    			end,
    		})

    		local kbHudToggle = uiSection:Toggle({
    			Name = "Show Keybinds HUD",
    			Flag = "vlth_keybinds_hud",
    			Default = Hud.GetKeybindsVisible(),
    			Tooltip = "Display a floating HUD listing currently active keybinds.",
    			Callback = function(enabled)
    				Hud.SetKeybindsVisible(enabled)
    			end,
    		})

    		maid:Give(Hud.OnStateChanged(function()
    			wmToggle:Set(Hud.GetWatermarkEnabled(), true)
    			kbHudToggle:Set(Hud.GetKeybindsVisible(), true)
    		end))

    		local revealToggle = uiSection:Toggle({
    			Name = "Crystal Reveal Light",
    			Flag = "vlth_reveal_light",
    			Default = revealManager.IsEnabled(),
    			Tooltip = "Dynamic cursor-reactive light across crystal borders and glass surfaces.",
    			Callback = function(enabled)
    				revealManager.SetEnabled(enabled)
    			end,
    		})
    		maid:Give(revealManager.OnChanged(function(en: boolean)
    			revealToggle:Set(en, true)
    		end))

    		local mobileToggle = uiSection:Toggle({
    			Name = "Mobile Toggle Button",
    			Flag = "vlth_mobile_button",
    			Default = mobileEnabled,
    			Tooltip = "Show a draggable floating crystal button to toggle the menu.",
    			Callback = function(enabled)
    				SetMobileButtonInternal(enabled, true)
    			end,
    		})
    		table.insert(mobileButtonHooks, function(en: boolean)
    			mobileToggle:Set(en, true)
    		end)

    		local unlockCursorToggle = uiSection:Toggle({
    			Name = "Unlock Cursor",
    			Flag = "vlth_unlock_cursor",
    			Default = unlockCursorEnabled,
    			Tooltip = "Free mouse cursor and Shift-Lock automatically while the menu is open.",
    			Callback = function(enabled)
    				SetUnlockCursorInternal(enabled)
    			end,
    		})
    		table.insert(unlockCursorHooks, function(en: boolean)
    			unlockCursorToggle:Set(en, true)
    		end)

    		local cfgSection = tab:Section({ Name = "Configurations", Side = "Left" })
    		local configName = "default"
    		local savedList = Config.List()
    		local cfgDropdown: any = nil
    		local perPlaceAuto = Config.GetAutoLoad(true) ~= nil

    		local function FormatAutoLoadStatus(): string
    			local placeAuto = Config.GetAutoLoad(true)
    			local globalAuto = Config.GetAutoLoad(false)
    			if perPlaceAuto then
    				if placeAuto then
    					return placeAuto .. " (Place)"
    				end
    				return "None (Place)"
    			end
    			if globalAuto then
    				return globalAuto .. " (Global)"
    			elseif placeAuto then
    				return placeAuto .. " (Place)"
    			end
    			return "None"
    		end

    		cfgSection:Input({
    			Name = "Config Name",
    			Default = configName,
    			Placeholder = "default",
    			Callback = function(text)
    				configName = if text ~= "" then text else "default"
    			end,
    		})

    		cfgDropdown = cfgSection:Dropdown({
    			Name = "Saved Configs",
    			Options = savedList,
    			Placeholder = "No saved configs",
    			Callback = function(picked)
    				if picked then
    					configName = picked
    				end
    			end,
    		})

    		cfgSection:Button({
    			Name = "Save Config",
    			Style = "Primary",
    			Callback = function()
    				local ok, err = Config.Save(configName)
    				if ok and cfgDropdown then
    					cfgDropdown:Refresh(Config.List(), true)
    				end
    				Notifications:Notify({
    					Title = if ok then "Config Saved" else "Save Failed",
    					Content = if ok then ("Saved '" .. configName .. "'") else tostring(err),
    					Type = if ok then "Success" else "Error",
    				})
    			end,
    		})

    		cfgSection:Button({
    			Name = "Load Config",
    			Callback = function()
    				local ok, err = Config.Load(configName)
    				Notifications:Notify({
    					Title = if ok then "Config Loaded" else "Load Failed",
    					Content = if ok then ("Loaded '" .. configName .. "'") else tostring(err),
    					Type = if ok then "Success" else "Warning",
    				})
    			end,
    		})

    		cfgSection:Button({
    			Name = "Delete Config",
    			Callback = function()
    				local ok, err = Config.Delete(configName)
    				if ok and cfgDropdown then
    					cfgDropdown:Refresh(Config.List(), false)
    				end
    				Notifications:Notify({
    					Title = if ok then "Config Deleted" else "Delete Failed",
    					Content = if ok then ("Removed '" .. configName .. "'") else tostring(err),
    					Type = if ok then "Info" else "Warning",
    				})
    			end,
    		})

    		cfgSection:Divider()

    		local autoStatusRow = cfgSection:KeyValue({
    			Name = "Auto-Load",
    			Value = FormatAutoLoadStatus(),
    			ValueColor = "AccentGlow",
    		})

    		cfgSection:Toggle({
    			Name = "Per-Place Auto-Load",
    			Default = perPlaceAuto,
    			Callback = function(enabled)
    				perPlaceAuto = enabled == true
    				autoStatusRow:Set(FormatAutoLoadStatus())
    			end,
    		})

    		cfgSection:Button({
    			Name = "Set Auto-Load",
    			Callback = function()
    				local ok, err = Config.SetAutoLoad(configName, perPlaceAuto)
    				autoStatusRow:Set(FormatAutoLoadStatus())
    				local scope = if perPlaceAuto then ("Place " .. tostring(game.PlaceId)) else "Global"
    				Notifications:Notify({
    					Title = if ok then "Auto-Load Set" else "Auto-Load Failed",
    					Content = if ok then (configName .. " (" .. scope .. ")") else tostring(err),
    					Type = if ok then "Success" else "Warning",
    				})
    			end,
    		})

    		cfgSection:Button({
    			Name = "Clear Auto-Load",
    			Callback = function()
    				local ok, err = Config.SetAutoLoad(nil, perPlaceAuto)
    				autoStatusRow:Set(FormatAutoLoadStatus())
    				local scope = if perPlaceAuto then "Per-Place" else "Global"
    				Notifications:Notify({
    					Title = if ok then "Auto-Load Cleared" else "Clear Failed",
    					Content = if ok then ("Cleared " .. scope .. " auto-load.") else tostring(err),
    					Type = if ok then "Info" else "Warning",
    				})
    			end,
    		})

    		if sc.UnloadEffect ~= nil and unloadHooks then
    			unloadHooks.SetEffect(tostring(sc.UnloadEffect))
    		end

    		if sc.Music ~= false then
    			local musicCfg: { [string]: any } = if type(sc.Music) == "table" then table.clone(sc.Music) else {}
    			if musicCfg.Name == nil and musicCfg.Title == nil then
    				musicCfg.Name = "Veylith OST"
    			end
    			if musicCfg.Path == nil then
    				musicCfg.Path = "assets/sts"
    			end
    			if musicCfg.LoopMode == nil then
    				musicCfg.LoopMode = "Playlist"
    			end
    			if musicCfg.Volume == nil then
    				musicCfg.Volume = 0.5
    			end
    			if musicCfg.VolumeFlag == nil then
    				musicCfg.VolumeFlag = "vlth_music_volume"
    			end
    			if musicCfg.AutoDiscover == nil then
    				musicCfg.AutoDiscover = true
    			end
    			if musicCfg.BaseUrl == nil then
    				musicCfg.BaseUrl = o.AssetBaseUrl or Assets:GetBaseUrl()
    			end
    			local musicSection = tab:Section({
    				Name = tostring(musicCfg.SectionName or "Music Player"),
    				Side = "Right",
    			})
    			musicSection:AudioPlayer(musicCfg)
    		end

    		local dangerSection = tab:Section({ Name = "Session", Side = "Right" })
    		dangerSection:Paragraph({
    			Title = "Veylith Runtime",
    			Content = "Unloading disconnects all active RBXScriptConnections, clears cached states, and removes every UI instance cleanly.",
    		})

    		dangerSection:Dropdown({
    			Name = "Unload Effect",
    			Flag = "vlth_unload_effect",
    			Options = if unloadHooks then unloadHooks.ListEffects() else { "Random", "Thanos", "Shatter", "Implode", "Glitch", "Collapse", "Explosion", "Instant" },
    			Default = if unloadHooks then unloadHooks.GetEffect() else "Random",
    			Tooltip = "Select the visual effect played when unloading Veylith.",
    			Callback = function(choice)
    				if choice and unloadHooks then
    					unloadHooks.SetEffect(choice)
    				end
    			end,
    		})

    		dangerSection:Button({
    			Name = tostring(sc.UnloadText or "Unload Veylith"),
    			Style = "Danger",
    			Center = true,
    			Callback = function()
    				if unloadHooks and unloadHooks.IsUnloading() then
    					return
    				end
    				local proceed = Modals:Confirm({
    					Title = "Unload Interface?",
    					Content = "All active controls, listeners, and windows will be destroyed.",
    					Yes = "Unload",
    					No = "Cancel",
    					Danger = true,
    				})
    				if proceed then
    					if unloadHooks and unloadHooks.IsUnloading() then
    						return
    					end
    					-- Immediately destroy Confirm modal & all overlays before running OnUnload + UnloadAll
    					Modals:CloseAll(true)
    					if type(sc.OnUnload) == "function" then
    						Core.Fire(sc.OnUnload)
    					end
    					if onUnloadLibrary then
    						onUnloadLibrary()
    					else
    						DestroyWindow()
    					end
    				end
    			end,
    		})

    		return tab
    	end

    	------------------------------------------------------------------------------------------------
    	-- Destroy / Unload
    	------------------------------------------------------------------------------------------------

    	local function CollectUnloadSnapshot()
    		introActive = false
    		Hud.SetIntroPending(false)
    		SyncCursorUnlock()
    		CloseAllPopups(nil, true)
    		HideTooltip(nil)
    		if restoreWrap.Visible then
    			if Theme.Motion.Duration <= 0 then
    				Animations:HideImmediate(restoreWrap, restoreRestPos)
    			else
    				Animations:FadeSlideOut(restoreWrap, restoreRestPos, -8, function()
    					if restoreWrap.Parent then
    						restoreWrap.Visible = false
    					end
    				end, 0.14)
    			end
    		end
    		if mobileWrap.Visible then
    			mobileGen += 1
    			if Theme.Motion.Duration <= 0 then
    				Animations:HideImmediate(mobileWrap, mobileRestPos)
    			else
    				Animations:FadeSlideOut(mobileWrap, mobileRestPos, -6, function()
    					if mobileWrap.Parent then
    						mobileWrap.Visible = false
    					end
    				end, 0.14)
    			end
    		end
    		if destroyed or not visible or minimized or not wrapper.Visible or not gui.Parent then
    			return nil
    		end

    		local sectionRects: { { Pos: Vector2, Size: Vector2 } } = {}
    		local elements: { { Inst: GuiObject, Pos: Vector2, Size: Vector2, Color: Color3 } } = {}
    		local detachElements: { { Inst: GuiObject, Pos: Vector2, Size: Vector2, Color: Color3 } } = {}
    		local seen: { [Instance]: boolean } = {}
    		local seenDetach: { [Instance]: boolean } = {}

    		local function PushElement(inst: GuiObject?, fallbackColor: Color3?, includeDetach: boolean?)
    			if not inst or not inst.Visible then
    				return
    			end
    			local sz = inst.AbsoluteSize
    			if sz.X < 8 or sz.Y < 8 then
    				return
    			end
    			local col = if inst.BackgroundTransparency < 0.85 then inst.BackgroundColor3 else (fallbackColor or Theme.Current.Surface)
    			local entry = {
    				Inst = inst,
    				Pos = inst.AbsolutePosition,
    				Size = sz,
    				Color = col,
    			}
    			if not seen[inst] then
    				seen[inst] = true
    				table.insert(elements, entry)
    			end
    			if includeDetach and not seenDetach[inst] then
    				seenDetach[inst] = true
    				table.insert(detachElements, entry)
    			end
    		end

    		-- 1) Header controls & brand (independent non-nested elements for Detached UI Physics!)
    		PushElement(sidebarToggleBtn, Theme.Current.Surface, true)
    		PushElement(brandBox, Theme.Current.AccentBright, true)
    		PushElement(searchWrap, Theme.Current.Surface, true)
    		PushElement(profilePill, Theme.Current.Surface, true)
    		PushElement(minBtn, Theme.Current.Surface, true)
    		PushElement(closeBtn, Theme.Current.Surface, true)

    		-- 2) Sidebar crest & tab buttons
    		local hasSide = sidebarVisible and sidebar.Visible and sidebar.AbsoluteSize.X > 10
    		if hasSide then
    			PushElement(crest, Theme.Current.Accent, true)
    			for _, t in tabs do
    				local btn: GuiObject? = t.Button
    				if btn then
    					PushElement(btn, if selectedTab == t then Theme.Current.Accent else Theme.Current.Surface, true)
    				end
    			end
    		end

    		-- 3) Visible sections & visible control rows clipped to pagesHost viewport
    		local hostTop = pagesHost.AbsolutePosition.Y - 8
    		local hostBot = pagesHost.AbsolutePosition.Y + pagesHost.AbsoluteSize.Y + 8
    		local function CollectTabSections(secList: { any })
    			for _, sec in secList do
    				local cardInst: Frame? = sec.Card
    				if cardInst and cardInst.Visible and cardInst.AbsoluteSize.X > 16 and cardInst.AbsoluteSize.Y > 16 then
    					local cTop = cardInst.AbsolutePosition.Y
    					local cBot = cTop + cardInst.AbsoluteSize.Y
    					if cBot > hostTop and cTop < hostBot then
    						table.insert(sectionRects, {
    							Pos = cardInst.AbsolutePosition,
    							Size = cardInst.AbsoluteSize,
    						})
    						-- Detach section header independently (not parent cardInst, avoiding nested detachment!)
    						local hdr: GuiObject? = sec.Header
    						if hdr and hdr.Visible then
    							local hTop = hdr.AbsolutePosition.Y
    							local hBot = hTop + hdr.AbsoluteSize.Y
    							if hBot > hostTop and hTop < hostBot then
    								PushElement(hdr, Theme.Current.Surface, true)
    							end
    						end
    						-- Individual control rows inside section Container
    						local cont: Frame? = sec.Container
    						if cont and cont.Visible then
    							for _, child in cont:GetChildren() do
    								if child:IsA("GuiObject") and child.Visible then
    									local rTop = child.AbsolutePosition.Y
    									local rBot = rTop + child.AbsoluteSize.Y
    									if rBot > hostTop and rTop < hostBot and child.AbsoluteSize.X > 16 and child.AbsoluteSize.Y > 10 then
    										PushElement(child, Theme.Current.Muted, true)
    									end
    								end
    							end
    						end
    						-- Include cardInst for Thanos wave dissolution (not detached as parent of rows!)
    						PushElement(cardInst, Theme.Current.Surface, false)
    					end
    				end
    			end
    		end

    		if isSearchActive then
    			for _, t in tabs do
    				if type(t.Sections) == "table" then
    					CollectTabSections(t.Sections)
    				end
    			end
    		elseif selectedTab and type(selectedTab.Sections) == "table" then
    			CollectTabSections(selectedTab.Sections)
    		end

    		return {
    			GuiParent = gui.Parent,
    			Wrapper = wrapper,
    			WrapperScale = uiScale,
    			MainWindow = mainWindow,
    			Sidebar = if hasSide then sidebar else nil,
    			RestPos = restPosition,
    			MainPos = mainWindow.AbsolutePosition,
    			MainSize = mainWindow.AbsoluteSize,
    			SidePos = if hasSide then sidebar.AbsolutePosition else nil,
    			SideSize = if hasSide then sidebar.AbsoluteSize else nil,
    			SectionRects = sectionRects,
    			Elements = elements,
    			DetachElements = detachElements,
    		}
    	end

    	DestroyWindow = function()
    		if destroyed then
    			return
    		end
    		destroyed = true
    		introActive = false
    		Hud.SetIntroPending(false)
    		SyncCursorUnlock()
    		CloseAllPopups(nil, true)
    		HideTooltip(nil)
    		table.clear(scaleChangeHooks)
    		table.clear(sidebarStateHooks)
    		table.clear(mobileButtonHooks)
    		table.clear(unlockCursorHooks)
    		activeWindows[DestroyWindow] = nil
    		maid:Clean()
    	end

    	activeWindows[DestroyWindow] = CollectUnloadSnapshot
    	Core.RootMaid:Give(DestroyWindow)

    	wrapper.Visible = false
    	local introEnabled = o.Intro ~= false
    	local introTitle = tostring(o.IntroTitle or o.Title or o.Name or "Veylith")
    	local introDuration = tonumber(o.IntroDuration) or 1.5
    	local willPlayIntro = introEnabled and Theme.Motion.Duration > 0
    	if willPlayIntro then
    		-- Hold Watermark & Keybinds HUD synchronously until Intro morphs into the main window!
    		introActive = true
    		Hud.SetIntroPending(true)
    	end

    	local function RevealWindowNow(fromIntro: boolean)
    		introActive = false
    		if IsWindowLocked() or not visible then
    			Hud.SetIntroPending(false)
    			return
    		end
    		local slideOff = if fromIntro then 4 else Theme.Motion.SlideOffset
    		Animations:FadeSlideIn(wrapper, restPosition, slideOff)
    		if selectedTab then
    			CascadeTabCards(selectedTab)
    		end
    		if mobileEnabled then
    			SetMobileButtonInternal(true, true)
    		end
    		SyncCursorUnlock()
    		Hud.SetIntroPending(false)
    		task.defer(UpdateIndicator, false)
    	end

    	task.defer(function()
    		if IsWindowLocked() or not visible then
    			introActive = false
    			Hud.SetIntroPending(false)
    			return
    		end
    		if willPlayIntro and Theme.Motion.Duration > 0 then
    			local _tw, mw, h = ComputeWrapperDims()
    			local sideW = ActiveSidebarWidth()
    			local gapW = ActiveGapWidth()
    			local mainOffsetX = if sidebarVisible then ((sideW + gapW) * 0.5) * currentScale else 0
    			Animations:PlayIntro({
    				GuiParent = gui,
    				Title = introTitle,
    				Duration = introDuration,
    				TargetSize = Vector2.new(mw * currentScale, h * currentScale),
    				TargetOffset = Vector2.new(mainOffsetX, 0),
    				Scale = currentScale,
    				GlowUri = Assets:GetRadialGlow(),
    				Maid = maid,
    				OnRevealWindow = function()
    					RevealWindowNow(true)
    				end,
    			})
    		else
    			RevealWindowNow(false)
    		end
    	end)

    	local windowApi = Core.FreezeApi({
    		Tab = function(_, cfgOrName, iconArg)
    			return CreateTab(cfgOrName, iconArg)
    		end,
    		CreateTab = function(_, cfgOrName, iconArg)
    			return CreateTab(cfgOrName, iconArg)
    		end,
    		SelectTab = function(_, target: string | number)
    			if type(target) == "number" then
    				local t = tabs[target]
    				if t then
    					SelectTabInternal(t)
    				end
    			elseif type(target) == "string" then
    				for _, t in tabs do
    					if t.Name == target then
    						SelectTabInternal(t)
    						return
    					end
    				end
    			end
    		end,
    		AddSettingsTab = function(_, cfg)
    			return AddSettingsTab(cfg)
    		end,
    		Toggle = function(_, state: boolean?)
    			SetVisible(if state == nil then not visible else state == true)
    		end,
    		Minimize = function(_, state: boolean?)
    			SetMinimized(if state == nil then not minimized else state == true)
    		end,
    		SetToggleKey = function(_, key: any)
    			toggleKey = Core.ToKey(key)
    		end,
    		SetScale = function(_, scale: number)
    			SetScaleInternal(scale)
    		end,
    		GetScale = function(_): number
    			return currentScale
    		end,
    		SetSidebarVisible = function(_, vis: boolean)
    			ApplySidebarState(vis == true, sidebarExpanded, true)
    		end,
    		GetSidebarVisible = function(_): boolean
    			return sidebarVisible
    		end,
    		ToggleSidebar = function(_)
    			ApplySidebarState(not sidebarVisible, sidebarExpanded, true)
    		end,
    		SetSidebarExpanded = function(_, exp: boolean)
    			ApplySidebarState(sidebarVisible, exp == true, true)
    		end,
    		SetWatermark = function(_, cfg: any)
    			Hud.SetWatermark(cfg)
    		end,
    		SetKeybindsHud = function(_, enabled: boolean)
    			Hud.SetKeybindsVisible(enabled)
    		end,
    		SetRevealLight = function(_, enabled: boolean)
    			revealManager.SetEnabled(enabled == true)
    		end,
    		GetRevealLight = function(_): boolean
    			return revealManager.IsEnabled()
    		end,
    		SetMobileButton = function(_, enabled: boolean)
    			SetMobileButtonInternal(enabled == true, true)
    		end,
    		GetMobileButton = function(_): boolean
    			return mobileEnabled
    		end,
    		SetUnlockCursor = function(_, enabled: boolean)
    			SetUnlockCursorInternal(enabled == true)
    		end,
    		GetUnlockCursor = function(_): boolean
    			return unlockCursorEnabled
    		end,
    		SetTransparency = function(_, t: number?)
    			Theme:SetWindowTransparency(t)
    		end,
    		GetTransparency = function(_): number
    			return Theme:GetWindowTransparency()
    		end,
    		Destroy = function(_)
    			DestroyWindow()
    		end,
    		Unload = function(_)
    			DestroyWindow()
    		end,
    	})

    	return windowApi
    end

    function WindowModule.CollectUnloadSnapshots(): { any }
    	local out = {}
    	for _, snapFn in table.clone(activeWindows) do
    		if type(snapFn) == "function" then
    			local ok, snap = pcall(snapFn)
    			if ok and snap ~= nil then
    				table.insert(out, snap)
    			end
    		end
    	end
    	return out
    end

    function WindowModule.DestroyAll()
    	for destroyFn in table.clone(activeWindows) do
    		if type(destroyFn) == "function" then
    			pcall(destroyFn)
    		end
    	end
    	table.clear(activeWindows)
    end

    return WindowModule
  end

  -- ============================================================================
  -- Module: src/Init
  -- ============================================================================
  __vlth_modules["src/Init"] = function(...)
    -- Veylith (VLTH) :: Public Frozen Facade
    -- Anti-Spy / Anti-Tamper Design:
    --   * Zero public internal fields (.Core, .Controls, .Flags, .Import, .Notifications, .Theme)
    --   * Zero globals written to _G or getgenv()
    --   * Returned API table is frozen via table.freeze

    local Import = ...
    local Core = Import("src/Core")
    local Theme = Import("src/Theme")
    local Animations = Import("src/Animations")
    local Assets = Import("src/Assets")
    local Config = Import("src/Config")
    local Hud = Import("src/Hud")
    local Notifications = Import("src/Notifications")
    local Modals = Import("src/Modals")
    local WindowModule = Import("src/Window")

    local unloaded = false
    local isUnloading = false
    local unloadEffect = "Random"

    local UNLOAD_EFFECTS_LIST = { "Random", "Thanos", "Shatter", "Implode", "Glitch", "Collapse", "Explosion", "Instant" }
    local UNLOAD_EFFECT_MAP: { [string]: string } = {
    	random = "Random",
    	thanos = "Thanos",
    	shatter = "Shatter",
    	implode = "Implode",
    	glitch = "Glitch",
    	collapse = "Collapse",
    	explosion = "Explosion",
    	instant = "Instant",
    }

    local function NormalizeUnloadEffect(mode: any): string
    	local key = string.lower(tostring(mode or "Random"))
    	return UNLOAD_EFFECT_MAP[key] or "Random"
    end

    local function FinalizeCleanup()
    	if unloaded then
    		return
    	end
    	unloaded = true
    	isUnloading = false
    	Core.IsUnloading = true
    	Modals:CloseAll(true)
    	Notifications:DismissAll(0)
    	Hud.Destroy()
    	WindowModule.DestroyAll()
    	Core.RootMaid:Clean()
    	Animations:CancelAll()
    	Theme:Clear()
    	Config.Clear()
    	Assets:ClearMemoryCache()
    end

    local function UnloadAll(effectOverride: string?)
    	if unloaded or isUnloading then
    		return
    	end
    	isUnloading = true
    	Core.IsUnloading = true

    	local chosen = NormalizeUnloadEffect(effectOverride or unloadEffect)
    	local overlayFade = if chosen == "Instant" or Theme.Motion.Duration <= 0 then 0 else 0.16

    	-- Synchronously dismiss modals, floating HUDs, active toasts, and overlays at the start of Unload
    	Modals:CloseAll(true)
    	Hud.FadeOutAll(overlayFade)
    	Notifications:DismissAll(overlayFade)

    	local snapshots = WindowModule.CollectUnloadSnapshots()

    	if chosen == "Instant" or #snapshots == 0 then
    		FinalizeCleanup()
    		return
    	end

    	Animations:PlayUnloadEffect(chosen, snapshots, FinalizeCleanup)
    end

    local unloadHooks = {
    	GetEffect = function(): string
    		return unloadEffect
    	end,
    	SetEffect = function(mode: string)
    		unloadEffect = NormalizeUnloadEffect(mode)
    	end,
    	ListEffects = function(): { string }
    		return table.clone(UNLOAD_EFFECTS_LIST)
    	end,
    	IsUnloading = function(): boolean
    		return isUnloading or unloaded
    	end,
    }

    local Veylith = Core.FreezeApi({
    	Version = Core.Version,

    	-- Window creation
    	Window = function(_, config: { [string]: any }?)
    		assert(not unloaded and not isUnloading, "[Veylith] Library has been unloaded")
    		return WindowModule.Create(config or {}, UnloadAll, unloadHooks)
    	end,
    	CreateWindow = function(_, config: { [string]: any }?)
    		assert(not unloaded and not isUnloading, "[Veylith] Library has been unloaded")
    		return WindowModule.Create(config or {}, UnloadAll, unloadHooks)
    	end,

    	-- Notifications & Modals
    	Notify = function(_, options: any)
    		assert(not unloaded, "[Veylith] Library has been unloaded")
    		return Notifications:Notify(options)
    	end,
    	Confirm = function(_, options: { [string]: any }): boolean
    		assert(not unloaded, "[Veylith] Library has been unloaded")
    		return Modals:Confirm(options)
    	end,
    	Dialog = function(_, options: { [string]: any })
    		assert(not unloaded, "[Veylith] Library has been unloaded")
    		return Modals:Dialog(options)
    	end,

    	-- View-Only Secure KeySystem (hub owns validation & initialization in private closure)
    	KeySystem = function(_, options: { [string]: any })
    		assert(not unloaded, "[Veylith] Library has been unloaded")
    		return Modals:KeySystem(options)
    	end,

    	-- Theme & Motion API (controlled methods only, no raw mutable Theme table exposed)
    	SetPalette = function(_, name: string, keepMotion: boolean?)
    		Theme:SetPalette(name, keepMotion)
    	end,
    	GetPalette = function(_): string
    		return Theme.PaletteName
    	end,
    	ListPalettes = function(_): { string }
    		return Theme:ListPalettes()
    	end,
    	RegisterPalette = function(_, name: string, overrides: { [string]: any })
    		Theme:RegisterPalette(name, overrides)
    	end,
    	SetAccent = function(_, color: Color3?)
    		Theme:SetAccent(color)
    	end,
    	ResetAccent = function(_)
    		Theme:SetAccent(nil)
    	end,
    	SetMotif = function(_, motif: string?)
    		Theme:SetMotif(motif)
    	end,
    	ListMotifs = function(_): { string }
    		return Theme:ListMotifs()
    	end,
    	SetWindowTransparency = function(_, transparency: number?)
    		Theme:SetWindowTransparency(transparency)
    	end,
    	SetMotion = function(_, name: string)
    		Theme:SetMotion(name)
    	end,
    	GetMotion = function(_): string
    		return Theme.MotionName
    	end,
    	ListMotions = function(_): { string }
    		return Theme:ListMotions()
    	end,

    	-- Controlled Flag & Config API (flags stay private in closure)
    	GetFlag = function(_, flag: string): any
    		return Config.Get(flag)
    	end,
    	SetFlag = function(_, flag: string, value: any): boolean
    		return Config.Set(flag, value)
    	end,
    	SaveConfig = function(_, name: string): (boolean, string?)
    		return Config.Save(name)
    	end,
    	LoadConfig = function(_, name: string): (boolean, string?)
    		return Config.Load(name)
    	end,
    	DeleteConfig = function(_, name: string): (boolean, string?)
    		return Config.Delete(name)
    	end,
    	ListConfigs = function(_): { string }
    		return Config.List()
    	end,
    	SetAutoLoad = function(_, name: string?, perPlace: boolean?): (boolean, string?)
    		return Config.SetAutoLoad(name, perPlace)
    	end,
    	GetAutoLoad = function(_, perPlace: boolean?): string?
    		return Config.GetAutoLoad(perPlace)
    	end,
    	LoadAutoConfig = function(_, perPlace: boolean?): (boolean, string?)
    		return Config.LoadAutoConfig(perPlace)
    	end,

    	-- Optional External Asset & Audio Loader (PNG/WebP/MP3/OGG/WAV via GitHub Raw -> writefile -> getcustomasset)
    	SetAssetBaseUrl = function(_, baseUrl: string?)
    		Assets:SetBaseUrl(baseUrl)
    	end,
    	LoadAsset = function(_, name: string, url: string, forceRefresh: boolean?): string?
    		return Assets:Load(name, url, forceRefresh)
    	end,
    	LoadAudio = function(_, name: string, source: any, forceRefresh: boolean?): string?
    		return Assets:LoadAudio(name, source, forceRefresh)
    	end,
    	DiscoverGitHubAudio = function(_, spec: any?)
    		return Assets:DiscoverGitHubAudio(spec)
    	end,
    	PreloadAssets = function(_, assetMap: { [string]: string }, onEach: ((string, string?) -> ())?)
    		Assets:Preload(assetMap, onEach)
    	end,
    	AssetsSupported = function(_): boolean
    		return Assets:IsSupported()
    	end,
    	ListIcons = function(_): { string }
    		return Assets:ListIcons()
    	end,

    	-- Floating HUDs (Watermark & Active Keybinds HUD)
    	SetWatermark = function(_, config: any)
    		assert(not unloaded and not isUnloading, "[Veylith] Library has been unloaded")
    		Hud.SetWatermark(config)
    	end,
    	GetWatermarkEnabled = function(_): boolean
    		return Hud.GetWatermarkEnabled()
    	end,
    	SetKeybindsHud = function(_, enabled: boolean)
    		assert(not unloaded and not isUnloading, "[Veylith] Library has been unloaded")
    		Hud.SetKeybindsVisible(enabled)
    	end,
    	SetKeybindsVisible = function(_, enabled: boolean)
    		assert(not unloaded and not isUnloading, "[Veylith] Library has been unloaded")
    		Hud.SetKeybindsVisible(enabled)
    	end,
    	GetKeybindsHudEnabled = function(_): boolean
    		return Hud.GetKeybindsVisible()
    	end,

    	-- Complete Cleanup & Cinematic Unload Effects
    	SetUnloadEffect = function(_, mode: string)
    		unloadEffect = NormalizeUnloadEffect(mode)
    	end,
    	GetUnloadEffect = function(_): string
    		return unloadEffect
    	end,
    	ListUnloadEffects = function(_): { string }
    		return table.clone(UNLOAD_EFFECTS_LIST)
    	end,
    	Unload = function(_, effectOverride: string?)
    		UnloadAll(effectOverride)
    	end,
    	Destroy = function(_, effectOverride: string?)
    		UnloadAll(effectOverride)
    	end,
    })

    return Veylith
  end

  return __vlth_import("src/Init")
end)()
