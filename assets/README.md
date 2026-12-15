# Veylith Icon Atlas & External Assets (PNG / WebP)

Veylith ships with a **unified monochrome white Lucide-style PNG sprite atlas** ([icons_atlas.png](file:///c:/Users/Lebowski/Desktop/Veylith/assets/icons_atlas.png), `256x256`, 16 crisp `64x64` icons generated with 4x supersampling + `LANCZOS` via [generate_atlas.py](file:///c:/Users/Lebowski/Desktop/Veylith/tools/generate_atlas.py)).

### Built-in Offline Atlas Loading (Default)
- The atlas PNG bytes are embedded as Base64 inside `src/IconAtlasData.luau` and bundled into `dist/Veylith.luau`.
- On startup, `Assets:GetIconAtlas()` decodes the PNG once, caches it by SHA-256 hash to `VeylithCache/assets/icons_atlas_<hash>.png` via `writefile`, and loads it via `getcustomasset` (or `getsynasset`).
- Every icon renders as an `ImageLabel` with `ImageRectSize = Vector2.new(64, 64)`, `ImageRectOffset`, and `ImageColor3` dynamically tinted to the active theme palette.
- Zero `rbxassetid://` IDs and zero HTTP requests required.
- On environments without `getcustomasset` (such as Roblox Studio), `Core.Icon` falls back safely under `pcall` to minimal Unicode glyphs so the UI never errors.

### Optional Remote Override (`AssetBaseUrl` / Custom PNG & WebP)
```lua
-- Optionally override the icon atlas or relative asset paths from your GitHub Raw repo:
Veylith:SetAssetBaseUrl("https://raw.githubusercontent.com/<user>/<repo>/main/assets/")

-- Or attach custom PNG/WebP logo & crystal shard textures to a Window:
local Window = Veylith:Window({
	Title = "Veylith",
	LogoAsset = {
		Name = "crest",
		Url = "https://raw.githubusercontent.com/<user>/<repo>/main/assets/crest.png",
	},
	BackgroundAsset = {
		Name = "shards",
		Url = "https://raw.githubusercontent.com/<user>/<repo>/main/assets/shards.webp",
		Transparency = 0.88,
	},
})
```
