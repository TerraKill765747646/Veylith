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
    -- Veylith (VLTH) :: Unified 5x4 PNG Icon Atlas & Optional External Asset Loader
    -- * build.py automatically embeds assets/icons_atlas.png (320x256, 20 icons @ 64x64) as Base64 directly below
    -- * Captures chunk fenv directly at load time (`getfenv()`) so executor functions (getcustomasset, writefile,
    --   makefolder, isfolder, isfile, request) ALWAYS resolve reliably on Zenith, Wave, Solara, Swift, SynZ, etc.

    local Assets: { [string]: any } = {}

    local CACHE_ROOT = "VeylithCache"
    local ASSETS_DIR = CACHE_ROOT .. "/assets"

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
    	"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",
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
    local ATLAS_HASH = "b8e99b442e"
    local ATLAS_BASE64 = table.concat({
    	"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",
    	"MN7lCwCcJiIveSXn8jmnx1dWnwp4OaYNphVVKGuT5Hgl+U8jeSPJmzQp5B9Kal2ghNobNct5kiv5NRhLKg3SPu48gKcGEp2OqlJC",
    	"zR13VOC4U3NvQ96y4MHUrObCivLMaoOfM1nwR+djsW6P4Bo6572QkE1u1S6WasLIxr6yQv5mB8/k+H1T29JJS5w+GAeWkfhIKo8z",
    	"xmUEhiRibEm8HPz1VB8/ymiHumz841IAwOMCxx2VTzp5y0D2p2SpRGUHQeBqSs3YYEV59nY4QUiO8zJ8+72Q8OUe8CvmwG9wegAn",
    	"BuL/uw/2wWV4k463WKgivVH0tZfy1jNGr0ByrCedcpfznoSMmjluTOC4sd3Qs8tb3tADHMsO8zdze9w8ENzYs3H3BUSjc2fHIF9V",
    	"TVHX+nNOz2dF/Oi+IHDeQwZP0pXq5x2l28gUVXIaOi5vectbR5LdclDSIiCYYOPyd7yCTZArqc5UPsHlbVD2cdSZjd/ocXnLW97y",
    	"1ote1W56VnPDmg39oFzEN2+DFQQ6w1ZJq/vW6HF5y1ve8jaYbWPecj5J3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb",
    	"3vKWt7zlLW95y1ve8pa3vOUtb3nLW97ylre85S1vectb3vKWt7zlLW95y1veBnvLM1Dzhg6mvdstuJvb8rT4vOUtb3nLW95yAJi3",
    	"3hW8LCigqzRQNk8ARCIS5W8zb3nLW97ylrccAPaS16tQr1fL85ZFveQNs89sgRvJ4QDWAbAGgA8A+KC+F9cPnwbwTwAvAviHiCz2",
    	"gGTPvYu85S1vectb3nIAuAJV+NAf3wVWDJCh79Wq8TcHqpDliiF+RROS4wFsC2AfAFsCWAvL1M+TWgXAcwDuBfBHAPNE5NGka/Qg",
    	"MHZjzvdqFkwYPAe6ecuqXWMG5qx8fPSOvWtFy793yhKa9b4naVPYz3mv6BmM5X4/mEJ7+tzLeflIrgJgPIA3ATwjIq97BtU9f8ED",
    	"TqMBvA/AygAeFZHXfO9glt6dfXaSQwDsDWAKgL0ADPEHc6Bf2L7hG41+ANcBmAXgTyLSn8V3UCsMLiLlOo8rZT387ZUzYl7OcPBS",
    	"ObLWD0lKDgqyaxda/W3y752+rGw9gFnaGfarAyz2NMK3BpLkHgAOBbA2gPUBjFGw8wqAvwF4HMCPRWS+Re0kNwbwTQAbAPgIgNX0",
    	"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",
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
    	players = "user",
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
    }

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
    		else
    			pcall(makefolder, CACHE_ROOT)
    			pcall(makefolder, ASSETS_DIR)
    		end
    	end)
    	return ok
    end

    local function DownloadBinary(url: string): (boolean, string?)
    	local req = GetRequestFn()
    	if req then
    		local ok, res = pcall(req, {
    			Url = url,
    			Method = "GET",
    			Headers = {
    				["Accept"] = "image/png,image/webp,image/*,*/*;q=0.8",
    			},
    		})
    		if ok and type(res) == "table" then
    			local code = res.StatusCode or res.status_code or res.Status or 200
    			local body = res.Body or res.body
    			if type(code) == "number" and code >= 200 and code < 300 and type(body) == "string" and #body > 16 then
    				return true, body
    			end
    		end
    		return false, nil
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

    function Assets:ClearMemoryCache()
    	table.clear(MemoryCache)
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
    -- Label, Paragraph, Divider, Banner, KeyValue, ProgressBar, Console, and Interactive 3D/2D PlayerProfile Viewport

    local Import = ...
    local Core = Import("src/Core")
    local Base = Import("src/Components/Base")
    local Notifications = Import("src/Notifications")
    local Theme = Core.Theme
    local Animations = Core.Animations
    local New = Core.New
    local Players = Core.Players
    local RunService = Core.RunService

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

    	-- Optional External Asset Loader (PNG/WebP via GitHub Raw -> writefile -> getcustomasset)
    	SetAssetBaseUrl = function(_, baseUrl: string?)
    		Assets:SetBaseUrl(baseUrl)
    	end,
    	LoadAsset = function(_, name: string, url: string, forceRefresh: boolean?): string?
    		return Assets:Load(name, url, forceRefresh)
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
