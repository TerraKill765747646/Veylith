# Veylith (VLTH) — Roblox Luau UI Library

**Veylith (VLTH)** — современная, автономная и безопасная под обфускацию UI-библиотека для Roblox (Luau) в стиле **Crimson Crystal** (плотное обсидиановое стекло, рубиново-красные кристальные грани, живые переливы обводок и анимированный геометрический ромб).

> Полный справочник по каждому методу, параметру и значению по умолчанию вынесен в [docs/API.md](docs/API.md).

---

## Оглавление

1. [Обзор и архитектура безопасности](#1-обзор-и-архитектура-безопасности)
2. [Быстрый старт и способы подключения](#2-быстрый-старт-и-способы-подключения)
3. [Структура проекта и сборка (`build.py`)](#3-структура-проекта-и-сборка-buildpy)
4. [Иконки и загрузчик ассетов (`Assets.luau`)](#4-иконки-и-загрузчик-ассетов-assetsluau)
5. [Обзор ключевых подсистем](#5-обзор-ключевых-подсистем)
6. [Best Practices и Troubleshooting](#6-best-practices-и-troubleshooting)
7. [Минимальный чистый шаблон хаба](#7-минимальный-чистый-шаблон-хаба)

---

## 1. Обзор и архитектура безопасности

Большинство Roblox UI-библиотек ломаются или легко обходятся после обфускации из-за подгрузки модулей по HTTP, открытых таблиц `Library.Flags`/`Library.Core` и примитивной проверки ключа вида `if Library:KeySystem() then`. **Veylith** спроектирован с нуля под боевые хабы:

- **100% автономный бандл (`dist/Veylith.luau`):** сборщик `build.py` объединяет все модули `src/` в один файл через локальные функции-обёртки (`__vlth_modules` / `__vlth_import`) **без `loadstring` и без рантайм-`HttpGet` кода**. Библиотеку можно напрямую вшивать в хаб перед прогоном через **Luraph / MoonSec / Prometheus**.
- **Замороженный фасад (`table.freeze`):** объект `Veylith`, а также все возвращаемые объекты (`Window`, `Tab`, `Section`, контролы, `Notify`-хэндл, `Dialog`-хэндл, `KeySystem`-view) заморожены через `table.freeze` — снаружи невозможно подменить методы.
- **Приватное состояние в замыканиях:** в возвращаемой таблице `Veylith` **нет** открытых полей `.Core`, `.Controls`, `.Flags`, `.Import`, `.Notifications`, `.Theme`, `.Warnings` или `.Maid`. Все `Callback`-функции, реестр флагов (`src/Config.luau`) и ссылки на инстансы GUI хранятся исключительно в приватных локальных замыканиях.
- **Безопасный `ScreenGui` без глобального мусора:**
  - Ничего не записывается в `_G` или `getgenv()`.
  - Каждому `ScreenGui` назначается случайное 16-символьное имя (`Core.RandomId(16)`), при наличии вызывается `syn.protect_gui`.
  - Родитель выбирается безопасно по цепочке: `gethui()` -> `pcall(CoreGui)` -> `Players.LocalPlayer:WaitForChild("PlayerGui")`.
  - Все `ScreenGui` автоматически регистрируются в корневом `Core.RootMaid`, что гарантирует мгновенное и полное удаление всех слоёв и коннекшенов при `Veylith:Unload()`.
- **View-only `KeySystem`:** библиотека не проверяет ключи сама и не возвращает простой `boolean`. Форма лишь передаёт введённый текст и контроллер вида `view` в приватный `OnSubmit(key, view)` хаба — решение о запуске хаба остаётся строго внутри обфусцированного кода.
- **Чистый рендер без багов `CanvasGroup`:** анимации открытия, закрытия, сворачивания и переключения вкладок работают через `Position`-слайд + интерполяцию кэшированных прозрачностей на одном `RenderStepped` (без `CanvasGroup` и без изменения `Size` скруглённых рамок). Масштабирование `UI Scale` (`75%–125%`) выполняется через `UIScale` на корневом контейнере окна с коррекцией координат драга, углового ресайза, `Dropdown` и тултипов. Шрифты остаются резкими, а 1px `UIStroke` никогда не обрезается.

---

## 2. Быстрый старт и способы подключения

### Вариант A: Закрытые / обфусцированные хабы (Luraph / MoonSec / Prometheus)

> **Важно по безопасности:** для приватных и обфусцированных хабов используйте **только** прямое встраивание `dist/Veylith.luau` без `Loader.luau` и без внешнего `HttpGet`. Внешний загрузчик позволяет перехватить или подменить библиотеку на стороне клиента, тогда как встроенный бандл остаётся полностью внутри обфусцированного чанка с замороженным фасадом.

Вставьте содержимое `dist/Veylith.luau` прямо в исходник вашего хаба (или склейте на этапе сборки) **до** обфускации:

```luau
local Veylith = (function()
    -- вставьте сюда содержимое dist/Veylith.luau (убрав верхний `return` или вызвав как выражение)
end)()

local Window = Veylith:Window({
    Title = "MyHub",
    Subtitle = "v1.0",
    ToggleKey = "RightShift",
})
```

> В `dist/Veylith.luau` корневая конструкция — `return (function() ... end)()`, поэтому в сборщике хаба достаточно заменить `return (function()` на `local Veylith = (function()`.

### Вариант B: Публичные скрипты — кэширующий `Loader.luau`

Для открытых и публичных скриптов в корне репозитория есть готовый умный загрузчик [`Loader.luau`](Loader.luau), который кэширует бандл в `VeylithCache/loader/`, сверяет удалённый `version.txt`, проверяет код через `loadstring` до записи на диск (защита от кэширования 404/HTML) и тихо работает из локального кэша при недоступности GitHub.

**Запуск в 1 строку (укажите ваш репозиторий / ветку):**

```luau
local Veylith = loadstring(game:HttpGet("https://raw.githubusercontent.com/YOUR_USERNAME/Veylith/main/Loader.luau"))()
```

**Компактный встраиваемый сниппет (если нужно положить лоадер прямо в начало публичного скрипта):**

```luau
local Veylith = (function(base)
    local env = getfenv()
    local isf, rf, wf, isd, mkd = env.isfile, env.readfile, env.writefile, env.isfolder, env.makefolder
    local hasFs = type(isf) == "function" and type(rf) == "function" and type(wf) == "function"
    local dir, cFile, vFile = "VeylithCache/loader", "VeylithCache/loader/Veylith.luau", "VeylithCache/loader/version.txt"
    if hasFs and type(isd) == "function" and type(mkd) == "function" then
        if not select(2, pcall(isd, "VeylithCache")) then pcall(mkd, "VeylithCache") end
        if not select(2, pcall(isd, dir)) then pcall(mkd, dir) end
    end
    local function get(u) local ok, b = pcall(function() return game:HttpGet(u) end) return if ok and type(b) == "string" and #b > 0 then b else nil end
    local function compile(c) if type(c) ~= "string" or #c < 256 or c:lower():find("^%s*<") then return nil end local fn = loadstring(c) return if type(fn) == "function" then fn else nil end
    local locV = if hasFs and select(2, pcall(isf, vFile)) then (select(2, pcall(rf, vFile)) or ""):match("^%s*(.-)%s*$") else ""
    local cached = if hasFs and select(2, pcall(isf, cFile)) then select(2, pcall(rf, cFile)) else nil
    local remV = (get(base .. "version.txt?t=" .. tostring(os.time())) or ""):match("^%s*([%w%.%-_]+)%s*$") or ""
    if cached and (remV == "" or remV == locV) then local fn = compile(cached) if fn then return fn() end end
    local q = if remV ~= "" then ("?v=" .. remV) else ("?t=" .. tostring(os.time()))
    local fresh = get(base .. "dist/Veylith.luau" .. q)
    local fn = compile(fresh)
    if fn then
        if hasFs then pcall(wf, cFile, fresh) if remV ~= "" then pcall(wf, vFile, remV) end end
        return fn()
    end
    local fallback = compile(cached)
    assert(fallback, "[Veylith] Failed to download bundle and no valid cache found.")
    return fallback()
end)("https://raw.githubusercontent.com/YOUR_USERNAME/Veylith/main/")
```

### Вариант C: Локальный запуск в экзекуторе (`loadfile` / `readfile`)

Скопируйте `dist/Veylith.luau` (и при желании `Example.luau`) в папку `workspace/Veylith/` вашего экзекутора:

```luau
-- Через loadfile (если поддерживается экзекутором)
local Veylith = loadfile("Veylith/dist/Veylith.luau")()

-- Либо через readfile + loadstring с выводом ошибки компиляции
local loader, err = loadstring(readfile("Veylith/dist/Veylith.luau"))
assert(loader, "Compile error: " .. tostring(err))
local Veylith = loader()
```

### Вариант D: Тестирование в Roblox Studio (`ModuleScript`)

1. Создайте `ModuleScript` (например, `ReplicatedStorage.Veylith`) и вставьте в него содержимое `dist/Veylith.luau` целиком.
2. В `LocalScript` (в `StarterPlayerScripts` или `StarterGui`) подключите библиотеку:

```luau
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Veylith = require(ReplicatedStorage:WaitForChild("Veylith"))

local Window = Veylith:Window({ Title = "Studio Test" })
```

> В Roblox Studio нет `getcustomasset` и `writefile` — библиотека автоматически переключится на встроенный геометрический фоллбэк иконок (без эмодзи и без ошибок), а файловые операции конфигов корректно вернут `false, "Executor does not support ..."`.

---

## 3. Структура проекта и сборка (`build.py`)

```text
Veylith/
├── assets/
│   ├── icons_atlas.png        # 10x6 монохромный белый PNG-атлас (640x384, 60 иконок 64x64)
│   ├── glow_radial.png        # 64x64 мягкое радиальное свечение (вшивается в Assets.luau)
│   ├── motifs_atlas.png       # 3x2 атлас тематических фоновых мотивов (768x512, ячейки 256x256)
│   └── README.md              # Справка по внешним PNG/WebP ассетам
├── docs/
│   └── API.md                 # Полный справочник API с таблицами параметров и примерами
├── src/
│   ├── Theme.luau             # Палитры (CrimsonCrystal + 4 встроенных) и профили анимаций
│   ├── Animations.luau        # Position-слайд + постоянный кэш прозрачностей (PermanentRest)
│   ├── Assets.luau            # Вшитый Base64 PNG-атлас + внешний загрузчик PNG/WebP
│   ├── Core.luau              # Maid, безопасный ScreenGui, живые градиенты, ромб, Core.Icon
│   ├── Config.luau            # Приватное хранилище флагов, JSON-конфиги и Auto-Load
│   ├── Hud.luau               # Плавающие кристальные Watermark и Active Keybinds HUD
│   ├── Notifications.luau     # Тост-уведомления (правый верхний угол, стек до 4, очередь)
│   ├── Modals.luau            # Dialog, Confirm, Guard (Before/Check/After), KeySystem, ColorPicker
│   ├── Window.luau            # Окно 780x560, сайдбар 70px, Bento-сетка, глобальный поиск, Settings
│   ├── Init.luau              # Замороженный публичный фасад Veylith
│   └── Components/
│       ├── Base.luau          # Общая обёртка контрола, hover/press, Locked-щит, поиск
│       ├── Inputs.luau        # Button, Toggle, Slider, Input / Textbox
│       ├── Selection.luau     # Dropdown (Single/Multi + поиск), Checklist, Keybind, ColorPicker
│       └── Display.luau       # Label (+Bind), Paragraph, Divider, Banner, KeyValue, ProgressBar, Console, PlayerProfile (3D/2D)
├── tools/
│   └── generate_atlas.py      # Генератор assets/icons_atlas.png на Pillow (4x суперсэмплинг)
├── dist/
│   └── Veylith.luau           # Готовый автономный файл (генерируется build.py)
├── build.py                   # Сборщик, генератор version.txt и статический валидатор
├── Loader.luau                # Публичный кэширующий лоадер (VeylithCache/loader/)
├── version.txt                # Актуальная версия (автоматически синхронизируется build.py)
├── Example.luau               # Полный демонстрационный скрипт
└── README.md                  # Эта документация
```

### Команда сборки

После любых правок в `src/` или `assets/icons_atlas.png` запустите:

```bash
python build.py
```

Если меняли векторные иконки в `tools/generate_atlas.py`, сначала перегенерируйте PNG-атлас (требуется `Pillow`):

```bash
python tools/generate_atlas.py
python build.py
```

### Что автоматически делает и проверяет `build.py`

1. **Проверка и вшивание ассетов:** валидирует PNG-заголовок и размеры `assets/icons_atlas.png` (`768×512`, 96 иконок `@ 64×64`), `assets/glow_radial.png` (`64×64`) и `assets/motifs_atlas.png` (`768×512`, сетка `3×2`, 5 тематических мотивов `@ 256×256`; при отсутствии запускает `tools/generate_atlas.py`), кодирует все 3 PNG в Base64 + SHA-256 хэш и обновляет блоки `-- [[VLTH_ATLAS_BEGIN]]`, `-- [[VLTH_GLOW_BEGIN]]` и `-- [[VLTH_MOTIFS_BEGIN]]` прямо внутри `src/Assets.luau`.
2. **Синхронизация `version.txt`:** автоматически извлекает `Core.Version` из `src/Core.luau` и обновляет корневой `version.txt` для кэширующего `Loader.luau`.
3. **Топологическая сортировка:** сканирует `Import("...")` во всех модулях `src/**/*.luau`, выстраивает порядок загрузки и гарантирует отсутствие циклических зависимостей.
4. **Баланс синтаксиса Luau (`check_luau_balance`):** проверяет парность `()`, `[]`, `{}`, блоков `function`/`if`/`do`/`repeat`..`end`/`until` (с поддержкой выражений `if ... then ... else`) во всех `src/*`, `Example.luau`, `Loader.luau` и `dist/Veylith.luau`.
5. **Защита от `Ambiguous syntax` (`check_no_leading_paren`):** запрещает строки, начинающиеся с `(`, чтобы скомпилированный файл гарантированно проходил `loadstring` в Luau.
6. **Запрет Unicode-эмодзи (`check_no_emoji`):** не пропускает эмодзи и tofu-символы (`▯`).
7. **Security-аудит (`security_audit`):** проверяет отсутствие `loadstring`, `_G`, `getgenv` в `dist/Veylith.luau`, наличие `Core.FreezeApi` в `src/Init.luau`, отсутствие открытых полей `Core`/`Controls`/`Flags`/`Import`/`Notifications`/`Theme`/`Warnings`/`Maid` в публичном фасаде и фактическое присутствие хэшей вшитых PNG-атласов (`ATLAS_HASH`, `MOTIFS_HASH`) в бандле.

---

## 4. Иконки и загрузчик ассетов (`Assets.luau`)

### Как работает встроенный PNG-атлас

- Все **96** системных, боевых, медиа- и игровых иконок хранятся в едином белом монохромном спрайтшите `assets/icons_atlas.png` (`768×512`, сетка `12×8`, ячейка `64×64`), вшитом в `src/Assets.luau` в виде Base64. Полный список также доступен в рантайме через `Veylith:ListIcons()`.
- При первом вызове `Core.Icon(...)`:
  1. `Assets:GetIconAtlas()` ищет `getcustomasset` (или `getsynasset`) и `writefile` через окружение чанка (`getfenv()`, фоллбэк `getfenv(0)`).
  2. Создаёт папки `VeylithCache/assets` через `isfolder` + `makefolder` (если папки не создаются — падает на плоский файл `veylith_icons_<hash>.png` в корне воркспейса).
  3. Если файла `VeylithCache/assets/icons_atlas_<hash>.png` ещё нет на диске, декодирует Base64 чистым Luau-декодером и сохраняет PNG через `writefile`.
  4. Получает URI через `getcustomasset(path)` и кэширует в памяти.
  5. Создаёт `ImageLabel` с `ImageRectSize = Vector2.new(64, 64)`, `ImageRectOffset`, `ScaleType = Enum.ScaleType.Stretch` и `ImageColor3`, привязанным к `Theme`.
- Если в `Core.Icon` передано неизвестное имя, в консоль один раз выводится `warn("[Veylith] Unknown icon name '...'")`, и используется иконка `grid`.
- В среде без `getcustomasset` (например, Roblox Studio) включается чистый геометрический фоллбэк из тонких `Frame`-линий и рамок.

### Crystal Reveal Light (CRL) и тематические фоновые мотивы (`ThemeMotifs`)

- **Crystal Reveal Light (CRL):** лёгкий `Maid`-менеджер на одном `RenderStepped` (активен только пока окно открыто и видимо; учитывает `UIScale` и `GuiService:GetGuiInset()`). Проверяет видимые `MainWindow`, `Sidebar`, `Banner`, `Section`-карточки и `Button`-кнопки в AABB-радиусе ~`110px`:
  - **Border Reveal:** динамически ориентирует и смещает `UIGradient` грани к ближайшей к курсору точке края/угла.
  - **Surface Reveal Spotlight:** плавно ведёт радиальное свечение (`glow_radial.png`) внутри изолированного `DecorLayer` (`ClipsDescendants = true`, `UICorner`) с деликатной прозрачностью `0.87..0.92`.
  - Управляется переключателем **Crystal Reveal Light** в `Settings -> Interface` (флаг `vlth_reveal_light`, включён по умолчанию) и методами `Window:SetRevealLight(enabled)` / `Window:GetRevealLight()`.
- **Тематические мотивы (`assets/motifs_atlas.png`):** 5 монохромных белых мотивов (`256×256` в сетке `3×2` `768×512` с 4x суперсэмплингом), автоматически переключаемых по полю `Motif` активной палитры на `MainWindow`, `Sidebar`, `Banner` (`Welcome`) и фоне 3D-вьюпорта `PlayerProfile`:
  - `CrimsonCrystal` → `Crystal` (рубиновые огранённые осколки, лучи преломления и всплывающие искорки),
  - `SapphireFrost` → `Frost` (геометрическая кристаллическая снежинка и падающий иней),
  - `AmethystShard` → `Amethyst` (друза вытянутых гексагональных кристаллов и пульсирующие блики),
  - `EmeraldPrism` → `Prism` (ступенчатая решётка изумрудной огранки и вспыхивающие грани),
  - `ObsidianGold` → `Filigree` (арт-деко орнамент, золотые линии и парящая золотая пыль).
- **Кристальное интро (`Intro`) и каскад карточек:** при создании окна по умолчанию проигрывается 1.5-секундная заставка (`Intro = true`, опционально `IntroTitle` и `IntroDuration`, пропуск по клику / `Space` / `Enter`, отключается при `MotionProfile == "Instant"`): появление рубинового кристалла → ускорение вращения с притяжением искр → ударная волна с 60 физическими осколками и морф стеклянной оболочки в главное окно. При открытии и переключении вкладок секции-карточки появляются с мягкой микро-лесенкой (`0 / 25 / 50 / 75ms`, максимум `110ms`).
- **Плавающая мобильная кнопка-кристалл (`MobileButton`):** компактная (`48×48`) перетаскиваемая кнопка с вращающимся кристальным ромбом, `Glow` и порогом драга `6px`; при нажатии переключает окно и запускает компактный мини-всплеск из 17 кристальных частиц (`~0.40s`). В режиме `"Auto"` (по умолчанию) включается автоматически на сенсорных устройствах без клавиатуры, а также управляется из `Settings -> Interface -> Mobile Toggle Button` и методом `Window:SetMobileButton(enabled)`.
- **6 кинематографичных эффектов выгрузки (`UnloadEffect`):** `Thanos`, `Shatter`, `Implode`, `Glitch`, а также два эффекта с реальной **Detached UI Physics** — **`Collapse`** (линии-разрезы + падение реальных контролов под 2D-гравитацией с отскоком от низа экрана) и **`Explosion`** (вспышка, 42 искры и радиальный взрыв реальных контролов с отскоками от стен и пола). Все 6 входят в пул `Random` (плюс режим `Instant`).

### Опциональная загрузка с GitHub Raw

Можно переопределить базовый URL (включая удалённый `icons_atlas.png`) или подгружать собственные PNG/WebP (логотип, фон окна, кастомные иконки вкладок):

```luau
Veylith:SetAssetBaseUrl("https://raw.githubusercontent.com/<user>/<repo>/main/assets/")

local uri = Veylith:LoadAsset("custom_bg", "shards.webp")
Veylith:PreloadAssets({
    badge = "https://raw.githubusercontent.com/<user>/<repo>/main/assets/badge.png",
})
```

### Встроенный музыкальный плеер (`AudioPlayer`) и официальный OST хаба (`assets/sts/`)

- В правой колонке вкладки **`Settings`** автоматически размещается секция **`Music Player`** с живым 7-полосным эквалайзером (`PlaybackLoudness`), скраббером времени, громкостью (`Mute` + ползунок), кнопками `Shuffle` / `Prev` / `Play` / `Next` / `Loop` (`Playlist` -> `Track` -> `Off`) и раскрывающимся плейлистом.
- **Автоподгрузка с GitHub (`assets/sts/`):** достаточно залить `.mp3` / `.ogg` / `.wav` / `.flac` файлы в папку `assets/sts/` вашего репозитория — плеер сам найдёт их через GitHub Contents API (с резервным чтением `assets/sts/manifest.json`), закэширует в `VeylithCache/audio/` через `writefile` + `getcustomasset` и будет крутить треки по очереди.
- Вы также можете добавить плеер в любую свою секцию через `Section:AudioPlayer(...)` (алиас `Section:MusicPlayer(...)`) или загрузить аудио вручную через `Veylith:LoadAudio(name, source)` (поддерживает `rbxassetid://`, локальный файл в воркспейсе экзекутора и URL/относительный путь с GitHub). При `Veylith:Unload()` звук мгновенно останавливается и уничтожается через `Maid`.

### Полный список 96 иконок атласа и алиасов

Регистр имени не важен (`"Settings"`, `"settings"`, `"COG"` работают одинаково). Также можно получить список в коде через `Veylith:ListIcons()`.

| Категория | Основные имена (`64×64`) | Популярные алиасы |
| :--- | :--- | :--- |
| **Навигация и UI** | `home`, `sliders`, `eye`, `settings`, `grid`, `search`, `refresh`, `check`, `cross`, `minus`, `plus`, `edit`, `filter`, `copy`, `chevron_right`, `chevron_down`, `info`, `alert`, `lock`, `server`, `user`, `panel_left`, `maximize` | `main`, `dashboard`, `controls`, `visuals`, `esp`, `cog`, `gear`, `config`, `close`, `minimize`, `add`, `new`, `pencil`, `rename`, `sort`, `clipboard`, `reload`, `sync`, `player`, `profile`, `session`, `warning`, `error`, `danger`, `success`, `sidebar`, `dock`, `fullscreen`, `expand` |
| **Аудио и медиа** | `music`, `headphones`, `volume`, `volume_x`, `play`, `pause`, `skip_back`, `skip_forward`, `repeat`, `shuffle`, `mic` | `audio`, `song`, `track`, `ost`, `playlist`, `headset`, `sound`, `speaker`, `unmute`, `mute`, `muted`, `start`, `run`, `stop`, `prev`, `previous`, `next`, `skip`, `loop`, `cycle`, `random`, `voice`, `microphone` |
| **Бой и геймплей** | `crystal`, `sword`, `crosshair`, `skull`, `flame`, `shield`, `bolt`, `crown`, `sparkles`, `magnet`, `radar`, `compass`, `ghost`, `rocket`, `heart`, `star`, `wand`, `activity`, `footprints`, `feather`, `anchor`, `hand`, `bomb`, `trophy`, `flag`, `gamepad` | `ruby`, `diamond`, `gem`, `combat`, `weapon`, `aim`, `aimbot`, `target`, `kill`, `fire`, `security`, `misc`, `movement`, `zap`, `vip`, `premium`, `palette`, `theme`, `magic`, `pull`, `bring`, `scan`, `stealth`, `noclip`, `speed`, `fly`, `boost`, `hp`, `favorite`, `pulse`, `stats`, `walk`, `steps`, `gravity`, `glide`, `freeze`, `grab`, `explode`, `tnt`, `win`, `rank`, `checkpoint`, `controller` |
| **Социальные и модерация** | `users`, `message`, `link`, `share`, `ban`, `tag` | `players`, `team`, `party`, `friends`, `chat`, `comment`, `url`, `webhook`, `invite`, `export`, `block`, `blacklist`, `kick`, `label`, `badge` |
| **Мир и 3D** | `map`, `pin`, `globe`, `box`, `layers`, `camera`, `sun`, `moon` | `minimap`, `teleport`, `tp`, `waypoint`, `location`, `world`, `network`, `cube`, `esp3d`, `stack`, `cam`, `light`, `day`, `dark`, `night` |
| **Автоматизация, фарм и Dev** | `bot`, `cpu`, `terminal`, `code`, `wrench`, `hammer`, `package`, `coins`, `gift`, `clock`, `bell`, `database`, `bug`, `wifi`, `keyboard`, `mouse`, `download`, `upload`, `save`, `folder`, `trash`, `key` | `auto`, `autofarm`, `macro`, `perf`, `performance`, `system`, `console`, `logs`, `script`, `dev`, `tools`, `fix`, `build`, `craft`, `inventory`, `backpack`, `items`, `farm`, `money`, `shop`, `reward`, `loot`, `timer`, `time`, `notify`, `db`, `storage`, `debug`, `ping`, `internet`, `keys`, `keybinds`, `cursor`, `pointer`, `import`, `files`, `configs`, `delete`, `remove`, `license`, `auth` |

---

## 5. Обзор ключевых подсистем

Подробные таблицы параметров, возвращаемых методов и примеры для каждой подсистемы находятся в [docs/API.md](docs/API.md).

- **Окно, сайдбар и адаптивная Bento-сетка `1..4` колонки ([docs/API.md#window](docs/API.md#2-окно-veylithwindow)):** размер по умолчанию `780×560`, угловой ресайз от `420px` до всей ширины экрана (сетка автоматически перестраивается: `< 560px` — 1 колонка, `560..839px` — 2, `840..1119px` — 3, `>= 1120px` — 4, в том числе в глобальном поиске), скрываемый/раскрываемый сайдбар (кнопка в шапке, `Window:SetSidebarVisible` / `ToggleSidebar` / `SetSidebarExpanded`), `UI Scale` (`75%–125%`), драг за шапку, плавающая пилюля `Restore`, встроенная вкладка `Window:AddSettingsTab(...)`.
- **Плавающие `Watermark` и `Active Keybinds HUD` ([docs/API.md#hud](docs/API.md#11-watermark-и-active-keybinds-hud)):** перетаскиваемая стеклянная пилюля телеметрии (`Title | FPS | Ping | Time`) и живое окно активных биндов (подхватывает `Toggle:AddKeybind` и `Section:Keybind`), переключатели в `Settings -> Interface` и гарантированная очистка через `RootMaid` при `Unload`.
- **2-колоночный Bento + `FullWidth` ([docs/API.md#section](docs/API.md#4-секции-tabsection)):** секции автоматически распределяются по колонкам (`Auto`, `Left`, `Right`) либо растягиваются на обе колонки через `FullWidth = true` / `Span = 2` (как баннер `Welcome`).
- **Глобальный поиск `Search Components` ([docs/API.md#search](docs/API.md#7-глобальный-поиск-search-components)):** фильтрует контролы и секции сразу по **всем** вкладкам с `Searchable ~= false` (включая `FullWidth`-секции), временно переносит живые кликабельные секции в общий экран результатов с пометкой `[ИмяВкладки] ИмяСекции` и точно возвращает их на исходные места при очистке поиска.
- **14 типов контролов + inline-подконтролы и тултипы ([docs/API.md#controls](docs/API.md#5-контролы-и-компоненты)):** `Button`, `Toggle` (с поддержкой inline `:AddColorPicker` и `:AddKeybind` в стиле Obsidian), `Slider`, `Input`/`Textbox`, `Dropdown` (Single & Multi + поиск + плавное выездное раскрытие в направлении открытия), `Checklist`, `Keybind`, `ColorPicker` (2D HSV, Hue, RGB, Rainbow), `Label`, `Paragraph`, `Divider`, `Banner`, `KeyValue` (с кнопкой копирования), `PlayerProfile` (3D-клон `player.Character` с вращением мышкой/пальцем, зумом колесом/`+`/`−`, кнопкой обновления, переключением `3D/2D` и фоллбэком на 2D-портрет). Любой контрол поддерживает опциональный `Tooltip = "..."` (`0.55s`, с учётом `UIScale`), а карточки и строки подсвечивают грань (`Hover Rim Glow`) при наведении.
- **Эффектные анимации выгрузки `UnloadEffect` ([docs/API.md#unload](docs/API.md#12-жизненный-цикл-и-unload)):** 6 режимов (`Random`, `Thanos`, `Shatter`, `Implode`, `Glitch`, `Instant`) с защитой от повторных кликов `isUnloading`, страхующим таймером очистки и выбором прямо во вкладке `Settings -> Session`.
- **Блокировка и `Warning`-гарды ([docs/API.md#warnings](docs/API.md#6-блокировка-контролов-и-warning-гарды)):** `Locked = true` / `:SetLocked(bool)` (у `Toggle` автоматически блокирует и inline-подконтролы) и гарды `Before` (модалка подтверждения с `Delay` и `Remember`), `Check` (проверка условия перед действием) и `After` (уведомление после выполнения).
- **Темы и анимации ([docs/API.md#themes](docs/API.md#8-темы-и-профили-анимации)):** 5 встроенных кристальных палитр (`CrimsonCrystal`, `AmethystShard`, `SapphireFrost`, `EmeraldPrism`, `ObsidianGold`), регистрация своих палитр `Veylith:RegisterPalette(...)` с авто-выводом производных токенов, 3 профиля движения (`Crystal`, `Snappy`, `Instant`).
- **Уведомления, модалки и безопасный `KeySystem` ([docs/API.md#subsystems](docs/API.md#9-уведомления-модалки-и-безопасный-keysystem)):** стековые тосты (`Info`/`Success`/`Warning`/`Error`, sticky, экшн-кнопки), `Confirm`/`Dialog` с таймером `Delay` и View-only `KeySystem`.
- **Приватные флаги, JSON-конфиги и Auto-Load ([docs/API.md#config](docs/API.md#10-флаги-и-json-конфиги)):** `GetFlag`/`SetFlag`, `SaveConfig`/`LoadConfig`/`DeleteConfig`/`ListConfigs` и авто-загрузка `SetAutoLoad`/`GetAutoLoad`/`LoadAutoConfig` (глобально или по `game.PlaceId` через `Veylith/configs/_autoload.json`).

---

## 6. Best Practices и Troubleshooting

### Рекомендации для боевых хабов

1. **Храните логику авторизации внутри `OnSubmit` хаба:** никогда не выносите проверку ключа в открытый флаг. Создавайте `Veylith:Window(...)` только внутри успешной ветки `OnSubmit` после вызова `view:Unlock()`.
2. **Освобождайте свои соединения в `OnUnload`:** Veylith сам очищает все свои `RBXScriptConnection`, `Tween`, `RenderStepped`/`Heartbeat` и `ScreenGui` при `Veylith:Unload()`. Ваши собственные циклы (ESP, автофарм, `RunService`) отключайте в колбэке `OnUnload` у `Window:AddSettingsTab({ OnUnload = ... })`.
3. **Указывайте уникальные `Flag` для всех сохраняемых настроек:** контролы без `Flag` работают нормально, но не попадают в JSON-конфиги `SaveConfig`/`LoadConfig`.
4. **Используйте `Veylith:Confirm` внутри колбэков кнопок (или `task.spawn`):** `Veylith:Confirm(...)` использует `coroutine.yield()` до ответа пользователя. Все колбэки контролов Veylith уже запускает в отдельном потоке через `task.spawn`, поэтому вызывать `Confirm` прямо внутри `Callback` кнопки безопасно.

### Частые проблемы и решения

| Проблема | Причина и решение |
| :--- | :--- |
| В Roblox Studio не видны PNG-иконки | В Studio нет `getcustomasset` / `writefile` — автоматически включается чистый геометрический фоллбэк. На экзекуторах PNG-атлас распаковывается в `VeylithCache/assets/` автоматически. |
| Конфиги возвращают `"Executor does not support writefile/readfile"` | Экзекутор или Studio не предоставляет файловый API. Проверяйте `local ok, err = Veylith:SaveConfig(name)`. |
| `Veylith:KeySystem` ругается `requires an OnSubmit(key, view) callback` | `KeySystem` в Veylith — View-only: обязательно передайте функцию `OnSubmit = function(key, view) ... end`. |
| При ручном `loadstring` появляется `Ambiguous syntax` | Всегда собирайте `dist/Veylith.luau` через `python build.py` — валидатор `check_no_leading_paren` не позволит собрать файл с опасными переносами на `(`. |
| После `Veylith:Unload()` вызов `Veylith:Window()` кидает ошибку | Это ожидаемо: после выгрузки фасад помечается как `unloaded`, чтобы исключить зомби-окна. Для повторного запуска загрузите бандл заново. |
| В 3D `PlayerProfile` скин застыл в падении/прыжке | Нажмите компактную кнопку обновления (`refresh`) в правом верхнем углу вьюпорта, когда персонаж стоит ровно, либо переключитесь в `2D`. |

---

## 7. Минимальный чистый шаблон хаба

Готовый минимальный каркас для быстрого старта без лишнего демонстрационного кода:

```luau
-- 1. Подключение собранного бандла (в продакшне вшейте dist/Veylith.luau напрямую перед обфускацией)
local loader, compileErr = loadstring(readfile("Veylith/dist/Veylith.luau"))
assert(loader, "[Hub] Compile error: " .. tostring(compileErr))
local Veylith = loader()

local hubConns: { RBXScriptConnection } = {}

local function CleanupHub()
    for i = #hubConns, 1, -1 do
        pcall(hubConns[i].Disconnect, hubConns[i])
        hubConns[i] = nil
    end
end

-- 2. Создание окна
local Window = Veylith:Window({
    Title = "MyHub",
    Subtitle = "v1.0 - Release",
    ToggleKey = "RightShift",
})

-- 3. Основная вкладка
local Main = Window:Tab({ Name = "Main", Icon = "sliders", Columns = 2 })

local Left = Main:Section({ Name = "Movement", Side = "Left" })
Left:Toggle({
    Name = "Speed Boost",
    Flag = "speed_enabled",
    Default = false,
    Callback = function(enabled)
        print("Speed Boost:", enabled)
    end,
})

Left:Slider({
    Name = "WalkSpeed",
    Flag = "walk_speed",
    Min = 16,
    Max = 120,
    Step = 1,
    Suffix = " ws",
    Default = 32,
    Callback = function(val)
        local char = game:GetService("Players").LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = val
        end
    end,
})

local Right = Main:Section({ Name = "Actions", Side = "Right" })
Right:Button({
    Name = "Test Notification",
    Style = "Primary",
    Callback = function()
        Veylith:Notify({
            Title = "MyHub",
            Content = "Everything is running smoothly.",
            Type = "Success",
            Duration = 3,
        })
    end,
})

-- 4. Встроенная вкладка настроек (бинд, темы, анимации, конфиги, кнопка Unload)
Window:AddSettingsTab({
    Name = "Settings",
    Icon = "settings",
    UnloadText = "Unload MyHub",
    OnUnload = CleanupHub,
})

Window:SelectTab("Main")
```
