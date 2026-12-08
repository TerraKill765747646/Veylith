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

    function Theme:SetPalette(name: string, keepMotion: boolean?)
    	local palette = self.Palettes[name]
    	if not palette then
    		error("[Veylith] Unknown palette: " .. tostring(name), 2)
    	end
    	self.Current = palette
    	self.PaletteName = name
    	if not keepMotion and palette.DefaultMotion and self.Motions[palette.DefaultMotion] then
    		self:SetMotion(palette.DefaultMotion)
    	end
    	for inst in table.clone(Bindings) do
    		if inst.Parent then
    			self:Refresh(inst, true)
    		else
    			self:Refresh(inst, false)
    		end
    	end
    	for grad, builderFn in table.clone(GradientBindings) do
    		local ok, seq = pcall(builderFn, palette)
    		if ok and typeof(seq) == "ColorSequence" then
    			grad.Color = seq
    		end
    	end
    	Emit("Palette", name)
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
    local ATLAS_HASH = "a4d278bf8a"
    local ATLAS_BASE64 = table.concat({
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
    	-- Row 1 (Y = 64)
    	search = Vector2.new(0, 64),
    	check = Vector2.new(64, 64),
    	cross = Vector2.new(128, 64),
    	minus = Vector2.new(192, 64),
    	copy = Vector2.new(256, 64),
    	-- Row 2 (Y = 128)
    	chevron_right = Vector2.new(0, 128),
    	chevron_down = Vector2.new(64, 128),
    	shield = Vector2.new(128, 128),
    	bolt = Vector2.new(192, 128),
    	user = Vector2.new(256, 128),
    	-- Row 3 (Y = 192)
    	grid = Vector2.new(0, 192),
    	info = Vector2.new(64, 192),
    	alert = Vector2.new(128, 192),
    	lock = Vector2.new(192, 192),
    	server = Vector2.new(256, 192),
    }

    local ICON_ALIASES: { [string]: string } = {
    	ruby = "crystal",
    	diamond = "crystal",
    	gem = "crystal",
    	main = "home",
    	dashboard = "home",
    	controls = "sliders",
    	combat = "sliders",
    	palette = "eye",
    	visuals = "eye",
    	theme = "eye",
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
    	misc = "bolt",
    	movement = "bolt",
    	player = "user",
    	profile = "user",
    	players = "user",
    	session = "server",
    	list = "grid",
    	warning = "alert",
    	error = "alert",
    	danger = "alert",
    	success = "check",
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
    		local rectOffset, rectSize = Assets:GetMotifRect(Theme.Current.Motif)
    		local img = Core.New("ImageLabel", {
    			Name = "ThemeMotif",
    			AnchorPoint = anchor,
    			Position = pos,
    			Size = size,
    			Rotation = rot,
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
    			local nextOffset, nextSize = Assets:GetMotifRect(Theme.Current.Motif)
    			img.ImageRectOffset = nextOffset
    			img.ImageRectSize = nextSize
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
    		return locked or destroyed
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

    function Hud.SetWatermark(config: any)
    	local wasEnabled = wmEnabled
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
    			if not wasEnabled or not targetFrame.Visible then
    				local dur = if Theme.Motion.Duration <= 0 then 0 else 0.16
    				Animations:FadeSlideIn(targetFrame, wmPos, -6, dur)
    			end
    		else
    			Animations:Cancel(targetFrame)
    			if not targetFrame.Visible or Theme.Motion.Duration <= 0 then
    				Animations:HideImmediate(targetFrame, wmPos)
    			else
    				Animations:FadeSlideOut(targetFrame, wmPos, -6, function()
    					if wmGen == myGen and not wmEnabled and targetFrame.Parent then
    						targetFrame.Visible = false
    					end
    				end, 0.14)
    			end
    		end
    	end
    	NotifyListeners()
    end

    function Hud.GetWatermarkEnabled(): boolean
    	return wmEnabled
    end

    function Hud.SetKeybindsVisible(enabled: boolean)
    	local wasEnabled = kbEnabled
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
    			if not wasEnabled or not targetFrame.Visible then
    				local dur = if Theme.Motion.Duration <= 0 then 0 else 0.16
    				Animations:FadeSlideIn(targetFrame, kbPos, -6, dur)
    			end
    		else
    			Animations:Cancel(targetFrame)
    			if not targetFrame.Visible or Theme.Motion.Duration <= 0 then
    				Animations:HideImmediate(targetFrame, kbPos)
    			else
    				Animations:FadeSlideOut(targetFrame, kbPos, -6, function()
    					if kbGen == myGen and not kbEnabled and targetFrame.Parent then
    						targetFrame.Visible = false
    					end
    				end, 0.14)
    			end
    		end
    	end
    	NotifyListeners()
    end

    function Hud.GetKeybindsVisible(): boolean
    	return kbEnabled
    end

    function Hud.FadeOutAll(dur: number?)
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
    			if subDestroyed or isBlocked() then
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
    			if subDestroyed or mode ~= "Hold" or not holding then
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
    		if isBlocked() then return end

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
    		if mode ~= "Hold" or not bindActive or not currentKey then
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
    	local toggleKey: (Enum.KeyCode | Enum.UserInputType)? = Core.ToKey(o.ToggleKey or "RightShift")
    	local destroyed = false
    	local restPosition = UDim2.fromScale(0.5, 0.5)
    	-- Positioned safely below Roblox's 58px TopBar so the Restore pill is always visible
    	local restoreRestPos = UDim2.new(0.5, 0, 0, 68)

    	-- Private registries inside this Window closure
    	local popups: { [Instance]: (boolean?) -> () } = {}
    	local tabs: { any } = {}
    	local selectedTab: any = nil

    	-- Crystal Reveal Light (CRL) :: cursor-reactive border + glass surface spotlight manager
    	local revealManager = Core.CreateRevealManager({
    		IsActive = function(): boolean
    			return visible and not minimized and not destroyed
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
    		if not resizing and Core.IsPointer(input) then
    			dragging = true
    			dragStart = input.Position
    			startPos = wrapper.Position
    			HideTooltip(nil)
    		end
    	end))

    	maid:Give(resizeHandle.InputBegan:Connect(function(input)
    		if Core.IsPointer(input) then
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
    		if destroyed or state == visible then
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
    	end

    	local function SetMinimized(state: boolean)
    		if destroyed or state == minimized then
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
    	end

    	maid:Give(minBtn.MouseButton1Click:Connect(function()
    		SetMinimized(true)
    	end))
    	maid:Give(restoreBtn.MouseButton1Click:Connect(function()
    		if not restoreMoved then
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
    			if not mobileDragMoved and not destroyed then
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
    		if processed or not toggleKey then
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

    		uiSection:Dropdown({
    			Name = "Theme Palette",
    			Options = Theme:ListPalettes(),
    			Default = Theme.PaletteName,
    			Callback = function(name)
    				if name then
    					Theme:SetPalette(name)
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
    		CloseAllPopups(nil, true)
    		HideTooltip(nil)
    		table.clear(scaleChangeHooks)
    		table.clear(sidebarStateHooks)
    		table.clear(mobileButtonHooks)
    		activeWindows[DestroyWindow] = nil
    		maid:Clean()
    	end

    	activeWindows[DestroyWindow] = CollectUnloadSnapshot
    	Core.RootMaid:Give(DestroyWindow)

    	wrapper.Visible = false
    	local introEnabled = o.Intro ~= false
    	local introTitle = tostring(o.IntroTitle or o.Title or o.Name or "Veylith")
    	local introDuration = tonumber(o.IntroDuration) or 1.5

    	local function RevealWindowNow(fromIntro: boolean)
    		if destroyed or not visible then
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
    		task.defer(UpdateIndicator, false)
    	end

    	task.defer(function()
    		if destroyed or not visible then
    			return
    		end
    		if introEnabled and Theme.Motion.Duration > 0 then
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
