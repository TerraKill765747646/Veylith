# Veylith (VLTH) — Полный справочник API

Все имена методов, параметры, алиасы, типы и значения по умолчанию сверены строго по исходникам в `src/`.

## Оглавление

1. [Корневой фасад `Veylith`](#1-корневой-фасад-veylith)
2. [Окно `Veylith:Window`](#2-окно-veylithwindow)
3. [Вкладки `Window:Tab`](#3-вкладки-windowtab)
4. [Секции `Tab:Section`](#4-секции-tabsection)
5. [Контролы и компоненты](#5-контролы-и-компоненты)
   - [Общие методы всех контролов](#общие-методы-всех-контролов)
   - [`Button`](#button)
   - [`Toggle`](#toggle)
   - [`Slider`](#slider)
   - [`Input` / `Textbox`](#input--textbox)
   - [`Dropdown`](#dropdown)
   - [`Checklist`](#checklist)
   - [`Keybind`](#keybind)
   - [`ColorPicker`](#colorpicker)
   - [`Label`](#label)
   - [`Paragraph`](#paragraph)
   - [`Divider`](#divider)
   - [`Banner`](#banner)
   - [`KeyValue`](#keyvalue)
   - [`ProgressBar`](#progressbar)
   - [`Console`](#console)
   - [`PlayerProfile` (3D/2D Viewport)](#playerprofile-3d2d-viewport)
6. [Блокировка контролов и `Warning`-гарды](#6-блокировка-контролов-и-warning-гарды)
7. [Глобальный поиск `Search Components`](#7-глобальный-поиск-search-components)
8. [Темы и профили анимации](#8-темы-и-профили-анимации)
9. [Уведомления, модалки и безопасный `KeySystem`](#9-уведомления-модалки-и-безопасный-keysystem)
10. [Флаги и JSON-конфиги](#10-флаги-и-json-конфиги)
11. [Загрузчик внешних ассетов](#11-загрузчик-внешних-ассетов)
12. [Жизненный цикл и `Unload`](#12-жизненный-цикл-и-unload)

---

## 1. Корневой фасад `Veylith`

Источник: `src/Init.luau`. Таблица заморожена через `table.freeze`.

| Поле / Метод | Сигнатура | Описание |
| :--- | :--- | :--- |
| `Veylith.Version` | `string` (`"1.4tH"`) | Текущая версия библиотеки (синхронизируется в корневой `version.txt`). |
| `Veylith:Window(config?)` | `-> Window` | Создаёт главное окно (алиас: `Veylith:CreateWindow(config?)`). |
| `Veylith:Notify(options)` | `-> NotifyHandle` | Показывает тост-уведомление в правом верхнем углу. |
| `Veylith:Confirm(options)` | `-> boolean` | Показывает модалку подтверждения (**yields** до ответа пользователя). |
| `Veylith:Dialog(options)` | `-> DialogHandle` | Показывает кастомное модальное окно с любым набором кнопок. |
| `Veylith:KeySystem(options)` | `-> KeySystemView` | Открывает View-only окно ввода ключа. |
| `Veylith:SetPalette(name, keepMotion?)` | `-> ()` | Переключает цветовую палитру в реальном времени. |
| `Veylith:GetPalette()` | `-> string` | Возвращает имя активной палитры (по умолчанию `"CrimsonCrystal"`). |
| `Veylith:ListPalettes()` | `-> { string }` | Возвращает отсортированный список имён всех зарегистрированных палитр. |
| `Veylith:RegisterPalette(name, overrides)` | `-> ()` | Регистрирует новую палитру на базе `CrimsonCrystal` с авто-выводом производных цветов. |
| `Veylith:SetAccent(color?)` | `-> ()` | В реальном времени задаёт кастомный акцентный цвет (`Color3`, авто-пересчёт glow/hover/контраста текста) или сбрасывает при `nil`. |
| `Veylith:ResetAccent()` | `-> ()` | Возвращает родной акцент активной палитры. |
| `Veylith:SetMotif(motif?)` | `-> ()` | Переключает фоновый узор (`"Auto"`, `"Crystal"`, `"Frost"`, `"Amethyst"`, `"Prism"`, `"Filigree"`, `"None"`) независимо от палитры. |
| `Veylith:ListMotifs()` | `-> { string }` | Возвращает список доступных режимов фонового узора. |
| `Veylith:SetWindowTransparency(t?)` | `-> ()` | Задаёт прозрачность обсидианового стекла окна (`0.00..0.35`, либо `nil` для сброса). |
| `Veylith:ListIcons()` | `-> { string }` | Возвращает отсортированный список всех 60 встроенных имён иконок атласа. |
| `Veylith:SetMotion(name)` | `-> ()` | Переключает профиль анимации (`"Crystal"`, `"Snappy"`, `"Instant"`). |
| `Veylith:GetMotion()` | `-> string` | Возвращает имя активного профиля анимации (по умолчанию `"Crystal"`). |
| `Veylith:ListMotions()` | `-> { string }` | Возвращает отсортированный список профилей анимации. |
| `Veylith:GetFlag(flag)` | `-> any` | Возвращает текущее значение приватного флага (или `nil`). |
| `Veylith:SetFlag(flag, value)` | `-> boolean` | Программно устанавливает значение контрола по его `Flag` (вызывает его `Set`). |
| `Veylith:SaveConfig(name)` | `-> (boolean, string?)` | Сохраняет все зарегистрированные флаги в JSON-файл. |
| `Veylith:LoadConfig(name)` | `-> (boolean, string?)` | Загружает JSON-конфиг и применяет значения ко всем найденным флагам. |
| `Veylith:DeleteConfig(name)` | `-> (boolean, string?)` | Удаляет JSON-файл конфига с диска. |
| `Veylith:ListConfigs()` | `-> { string }` | Возвращает отсортированный список сохранённых конфигов (без `.json`, скрывает служебные файлы вида `_autoload`). |
| `Veylith:SetAutoLoad(name?, perPlace?)` | `-> (boolean, string?)` | Назначает (или очищает при `nil`/`""`) авто-загружаемый конфиг глобально или для текущего `game.PlaceId`. |
| `Veylith:GetAutoLoad(perPlace?)` | `-> string?` | Возвращает имя авто-конфига (`perPlace = true` — для плейса, `false` — глобальный, `nil` — приоритет плейса с фоллбэком на глобальный). |
| `Veylith:LoadAutoConfig(perPlace?)` | `-> (boolean, string?)` | Загружает назначенный авто-конфиг; при успехе возвращает `true, configName`, иначе `false, err`. |
| `Veylith:SetAssetBaseUrl(baseUrl?)` | `-> ()` | Устанавливает базовый URL (например, GitHub Raw) для относительных ассетов и удалённого `icons_atlas.png`. |
| `Veylith:LoadAsset(name, url, forceRefresh?)` | `-> string?` | Скачивает/кэширует PNG/WebP и возвращает `customasset` URI или `nil`. |
| `Veylith:PreloadAssets(assetMap, onEach?)` | `-> ()` | Асинхронно предзагружает словарь `{ [name] = url }`. |
| `Veylith:AssetsSupported()` | `-> boolean` | Возвращает `true`, если экзекутор поддерживает `getcustomasset`/`getsynasset` и `writefile`. |
| `Veylith:SetWatermark(config)` | `-> ()` | Включает/настраивает плавающую пилюлю `Watermark` (`boolean` или `{ Enabled, Text, ShowFPS, ShowPing, ShowTime, ShowUser }`). |
| `Veylith:GetWatermarkEnabled()` | `-> boolean` | Возвращает, включён ли сейчас `Watermark`. |
| `Veylith:SetKeybindsHud(enabled)` | `-> ()` | Показывает/скрывает плавающий `Active Keybinds HUD` (алиас: `Veylith:SetKeybindsVisible`). |
| `Veylith:GetKeybindsHudEnabled()` | `-> boolean` | Возвращает, включён ли сейчас `Keybinds HUD`. |
| `Veylith:SetUnloadEffect(mode)` | `-> ()` | Устанавливает эффект выгрузки (`"Random"`, `"Thanos"`, `"Shatter"`, `"Implode"`, `"Glitch"`, `"Collapse"`, `"Explosion"`, `"Instant"`). |
| `Veylith:GetUnloadEffect()` | `-> string` | Возвращает текущий выбранный режим выгрузки (по умолчанию `"Random"`). |
| `Veylith:ListUnloadEffects()` | `-> { string }` | Возвращает список всех поддерживаемых режимов выгрузки. |
| `Veylith:Unload(effectOverride?)` | `-> ()` | Проигрывает анимацию выгрузки и полностью уничтожает библиотеку (алиас: `Veylith:Destroy(effectOverride?)`). |

---

## 2. Окно `Veylith:Window`

Источник: `src/Window.luau`.

### Параметры `Veylith:Window(config?)`

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Title` (алиас `Name`) | `string` | `"Veylith"` | Заголовок окна с живым рубиновым градиентом в левой части шапки. |
| `Subtitle` | `string?` | `nil` | Подзаголовок под названием в шапке. |
| `ToggleKey` | `string \| Enum.KeyCode \| Enum.UserInputType` | `"RightShift"` | Клавиша (или кнопка мыши) скрытия/открытия окна. |
| `Width` | `number` | `780` | Ширина основного окна в пикселях (минимум `420` для 1-колоночного режима, тянется до ширины экрана с авто-перестройкой `1..4` колонок). |
| `Height` | `number` | `560` | Высота окна и сайдбара в пикселях (минимум `400`, тянется синхронно при угловом ресайзе). |
| `Scale` | `number` | `1.0` | Начальный масштаб интерфейса (`0.75..1.25`). |
| `SidebarVisible` | `boolean` | `true` | Показывать ли левый сайдбар при открытии. |
| `SidebarExpanded` | `boolean` | `false` | Раскрыть ли сайдбар сразу с названиями вкладок (`164px` вместо `70px`). |
| `RevealLight` | `boolean` | `true` | Включить ли систему `Crystal Reveal Light` (живой свет от курсора по граням и стеклу). |
| `Intro` | `boolean` | `true` | Показывать ли 1.5-секундное кристальное интро-появление при запуске окна (пропускается по клику / `Space` / `Enter`, автоматически отключается в профиле `"Instant"`). |
| `IntroTitle` | `string?` | `Title` | Подпись под кристаллом во время стартового интро. |
| `IntroDuration` | `number?` | `1.5` | Длительность стартового интро в секундах (`0.7..3.2`). |
| `MobileButton` | `"Auto" \| boolean` | `"Auto"` | Плавающая мобильная кнопка-кристалл (`48×48`). `"Auto"` включает её автоматически при `TouchEnabled and not KeyboardEnabled`; `true` / `false` задаёт состояние принудительно. |
| `UnlockCursor` | `boolean` | `true` | Разблокирует видимость и доступ курсора (`Modal = true` + восстановление `MouseIconEnabled`) в играх с First-Person / Shift-Lock, пока окно открыто. |
| `UnloadEffect` | `string` | `"Random"` | Начальный эффект выгрузки (`"Random"`, `"Thanos"`, `"Shatter"`, `"Implode"`, `"Glitch"`, `"Collapse"`, `"Explosion"`, `"Instant"`). |
| `AssetBaseUrl` | `string?` | `nil` | Базовый URL для `Assets:SetBaseUrl(...)` (если нужно задать сразу при создании окна). |
| `LogoAsset` | `{ Name: string?, Url: string }?` | `nil` | Опциональный внешний PNG/WebP поверх рубинового ромба в сайдбаре. |
| `BackgroundAsset` | `{ Name: string?, Url: string, Transparency: number? }?` | `nil` | Опциональная PNG/WebP-текстура (например, кристальные осколки) на фоне `MainWindow`. По умолчанию `Transparency = 0.88`. |

> **Примечание:** палитру темы и профиль анимаций задавайте через `Veylith:SetPalette(...)` / `Veylith:SetMotion(...)` до или после создания окна (тема применяется ко всем элементам мгновенно в реальном времени).

### Методы объекта `Window`

| Метод | Описание |
| :--- | :--- |
| `Window:Tab(configOrName, icon?)` | Создаёт вкладку (алиас: `Window:CreateTab(...)`). Возвращает `Tab`. |
| `Window:SelectTab(target)` | Переключает активную вкладку по имени (`string`) или индексу (`number`, начиная с `1`). |
| `Window:AddSettingsTab(config?)` | Добавляет готовую вкладку настроек (бинд меню, палитра, анимации, слайдер `UI Scale`, переключатели сайдбара / `Watermark` / `Keybinds HUD` / `Crystal Reveal Light` / `Mobile Toggle Button`, менеджер конфигов с `Auto-Load` / `Per-Place Auto-Load`, выбор `Unload Effect` и кнопка `Unload` с подтверждением). Возвращает `Tab`. |
| `Window:Toggle(state?)` | Показывает/скрывает окно. Без аргумента инвертирует текущее состояние. |
| `Window:Minimize(state?)` | Сворачивает окно в перетаскиваемую плавающую пилюлю `Veylith - Restore` (под TopBar, `Y = 68px`) или разворачивает обратно. |
| `Window:SetToggleKey(key)` | Меняет клавишу переключения окна (`string`, `Enum.KeyCode`, `Enum.UserInputType` или `nil`/`"None"`). |
| `Window:SetScale(scale)` | Устанавливает масштаб окна (`0.75..1.25`) через `UIScale`, автоматически адаптируя координаты ресайза, `Dropdown`, тултипов и индикатора вкладок. |
| `Window:GetScale()` | Возвращает текущий коэффициент масштаба (`0.75..1.25`). |
| `Window:SetSidebarVisible(visible)` | Плавно скрывает (в `0px` вместе с отступом) или возвращает левый сайдбар. |
| `Window:GetSidebarVisible()` | Возвращает текущую видимость сайдбара (`boolean`). |
| `Window:ToggleSidebar()` | Переключает видимость сайдбара. |
| `Window:SetSidebarExpanded(expanded)` | Переключает сайдбар между компактными иконками (`70px`) и расширенным видом с подписями вкладок (`164px`). |
| `Window:SetWatermark(config)` | Удобный алиас `Veylith:SetWatermark(config)`. |
| `Window:SetKeybindsHud(enabled)` | Удобный алиас `Veylith:SetKeybindsHud(enabled)`. |
| `Window:SetRevealLight(enabled)` | Включает или выключает `Crystal Reveal Light` (живую подсветку граней и стеклянной поверхности от курсора). Синхронизируется с переключателем в `Settings -> Interface` (флаг `vlth_reveal_light`). |
| `Window:GetRevealLight()` | Возвращает текущее состояние `Crystal Reveal Light` (`boolean`). |
| `Window:SetMobileButton(enabled)` | Показывает или скрывает плавающую мобильную кнопку-кристалл (`48×48`). Синхронизируется с переключателем `Mobile Toggle Button` в `Settings -> Interface` (флаг `vlth_mobile_button`). |
| `Window:GetMobileButton()` | Возвращает текущее состояние видимости мобильной кнопки (`boolean`). |
| `Window:SetUnlockCursor(enabled)` | Включает или выключает автоматическую разблокировку курсора при открытом окне (синхронизируется с `Unlock Cursor` в `Settings -> Interface`, флаг `vlth_unlock_cursor`). |
| `Window:GetUnlockCursor()` | Возвращает текущее состояние разблокировки курсора (`boolean`). |
| `Window:SetTransparency(t?)` | Меняет прозрачность стекла окна (`0.00..0.35`, синхронно со слайдером `Window Opacity`). |
| `Window:GetTransparency()` | Возвращает текущую прозрачность стекла окна (`number`). |
| `Window:Destroy()` / `Window:Unload()` | Закрывает и уничтожает конкретное окно, отключая все его коннекшены через `Maid`. |

### Параметры `Window:AddSettingsTab(config?)`

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` | `string` | `"Settings"` | Имя вкладки (и текст тултипа). |
| `Icon` | `string` | `"settings"` | Имя иконки из атласа. |
| `UnloadText` | `string` | `"Unload Veylith"` | Текст на красной кнопке выгрузки. |
| `UnloadEffect` | `string?` | текущий (`"Random"`) | Начальное значение выпадающего списка `Unload Effect` в секции `Session`. |
| `Music` | `boolean \| table?` | `true` | Добавляет секцию `Music Player` в правую колонку `Settings`. По умолчанию автоматически ищет и крутит по очереди треки из `assets/sts/` на GitHub. Передайте `false`, чтобы скрыть, или таблицу опций `Section:AudioPlayer(...)`. |
| `OnUnload` | `() -> ()?` | `nil` | Колбэк, вызываемый после подтверждения в модалке прямо перед `Veylith:Unload()`. |

```luau
local Window = Veylith:Window({
    Title = "Veylith",
    Subtitle = "VLTH - Crimson Crystal",
    ToggleKey = "RightShift",
    Width = 780,
    Height = 560,
})

Window:AddSettingsTab({
    Name = "Settings",
    Icon = "settings",
    UnloadText = "Unload Hub",
    OnUnload = function()
        print("Cleaning up hub...")
    end,
})
```

---

## 3. Вкладки `Window:Tab`

Источник: `src/Window.luau`.

Можно вызывать двумя способами:
- `Window:Tab("Combat", "sliders")`
- `Window:Tab({ Name = "Combat", Icon = "sliders", Columns = 2 })`

### Параметры `Window:Tab(config)`

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` | `string` | `"Tab N"` | Название вкладки (показывается в тултипе с задержкой `1.15s` и в префиксе результатов глобального поиска `[Name]`). |
| `Icon` | `string` | `"grid"` | Имя или алиас иконки из PNG-атласа (см. таблицу в [README.md](../README.md#полный-список-иконок-атласа-и-алиасов)). |
| `IconUrl` | `string?` | `nil` | Опциональный внешний PNG/WebP URL для кастомной иконки вкладки (подгружается асинхронно через `Assets:ApplyAsync`). |
| `Columns` | `number` (`1 \| 2`) | `2` | Количество колонок Bento-сетки (`2` — две колонки, `1` — все секции на всю ширину). |
| `Searchable` | `boolean` | `true` | Участвует ли вкладка в глобальном поиске `Search Components`. Укажите `false`, чтобы исключить служебную вкладку из поиска. |

### Методы объекта `Tab`

| Метод | Описание |
| :--- | :--- |
| `Tab:Section(configOrName, opts?)` | Создаёт карточку-секцию внутри вкладки. Возвращает `Section`. |
| `Tab:Select()` | Делает эту вкладку активной (если был активен глобальный поиск — автоматически сбрасывает его). |

---

## 4. Секции `Tab:Section`

Источник: `src/Window.luau`.

Можно вызывать как `Tab:Section("Movement", { Side = "Left" })` или `Tab:Section({ Name = "Welcome", FullWidth = true })`.

### Параметры `Tab:Section(config)`

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` (алиас `Title`) | `string` | `"Section"` | Заголовок карточки-секции. |
| `Side` | `"Auto" \| "Left" \| "Right" \| "Full"` | `"Auto"` | Колонка размещения. `"Auto"` балансирует секции между левой и правой колонкой по количеству; `"Full"` растягивает на всю ширину. |
| `FullWidth` | `boolean` | `false` | Если `true`, секция размещается на всю ширину (`fullHolder`) над 2-колоночной Bento-сеткой. |
| `Span` | `number?` | `nil` | Если `Span == 2`, работает аналогично `FullWidth = true`. |
| `Collapsible` | `boolean` | `false` | Добавляет шеврон в заголовок секции, позволяя сворачивать/разворачивать её содержимое по клику. |
| `Collapsed` | `boolean` | `false` | Начальное свёрнутое состояние (работает при `Collapsible = true`). |

### Методы объекта `Section`

- **Создание контролов:** `:Button(cfg)`, `:Toggle(cfg)`, `:Slider(cfg)`, `:Input(cfg)`, `:Textbox(cfg)` (алиас `Input`), `:Dropdown(cfg)`, `:Checklist(cfg)`, `:Keybind(cfg)`, `:ColorPicker(cfg)`, `:Label(cfg)`, `:Paragraph(cfg)`, `:Divider()`, `:Banner(cfg)`, `:KeyValue(cfg)`, `:PlayerProfile(cfg)`.
- **Управление секцией:**
  - `Section:SetTitle(newText: string)` — обновляет заголовок секции (в том числе в активном поиске и его индексе).
  - `Section:SetVisible(visible: boolean)` — скрывает/показывает карточку целиком и пересчитывает высоту Bento-сетки.

---

## 5. Контролы и компоненты

### Общие методы всех контролов

Источник: `src/Components/Base.luau`. Каждый контрол возвращает замороженный через `table.freeze` объект, который **всегда** содержит:

| Метод | Сигнатура | Описание |
| :--- | :--- | :--- |
| `:SetTitle(text)` | `(string) -> ()` | Обновляет отображаемое название контрола и его поисковую строку. |
| `:SetVisible(visible)` | `(boolean) -> ()` | Скрывает/показывает контрол (не конфликтует с фильтрацией поиска). |
| `:SetLocked(state)` | `(boolean) -> ()` | Блокирует/разблокирует контрол (полупрозрачный щит с иконкой замка `lock`, приглушённый текст, игнорирование ввода; у `Dropdown` автоматически закрывает попап). |
| `:IsLocked()` | `() -> boolean` | Возвращает текущее состояние блокировки. |
| `:SetTooltip(text?)` | `(string?) -> ()` | Обновляет или отключает всплывающую подсказку контрола (`0.55s` задержка, `UIScale`-aware). |
| `:Destroy()` | `() -> ()` | Удаляет контрол, снимает флаг из `Config`, убирает из поиска и очищает `Maid`. |

Общие опции, поддерживаемые контролами через `Base.FinalizeControl`: `Name`, `Flag`, `Locked`, `Tooltip`.

---

### `Button`

Источник: `src/Components/Inputs.luau`.

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` | `string` | `"Button"` | Текст кнопки. |
| `Subtitle` | `string?` | `nil` | Дополнительная строка описания под заголовком (увеличивает высоту с `40px` до `50px`). |
| `Style` | `"Default" \| "Primary" \| "Danger"` | `"Default"` | Стиль оформления (`Primary` имеет живой рубиновый градиент, `Danger` — красный, `Default` — с шевроном справа). |
| `Center` | `boolean` | `false` | Центрировать текст и скрыть правый шеврон для `Default`. |
| `Locked` | `boolean` | `false` | Заблокирована ли кнопка при создании. |
| `Warning` | `WarningSpec?` | `nil` | Гард подтверждения/проверки перед вызовом `Callback` (см. раздел 6). |
| `Callback` | `() -> ()?` | `nil` | Обработчик нажатия (выполняется в отдельном потоке). |

**Возвращаемые методы:** общие методы + `:Fire()` (программный клик с проверкой `Locked` и `Warning`).

```luau
Section:Button({
    Name = "Teleport to Spawn",
    Subtitle = "Moves character safely",
    Style = "Primary",
    Callback = function()
        print("Teleported!")
    end,
})
```

---

### `Toggle`

Источник: `src/Components/Inputs.luau`.

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` | `string` | `"Toggle"` | Название переключателя. |
| `Flag` | `string?` | `nil` | Ключ для приватного хранилища и JSON-конфигов (`boolean`). |
| `Default` (алиас `CurrentValue`) | `boolean` | `false` | Начальное состояние. |
| `Locked` | `boolean` | `false` | Заблокирован ли контрол. |
| `Warning` | `WarningSpec?` | `nil` | Гард срабатывает при **включении** (`nextVal == true`). |
| `Callback` | `(value: boolean) -> ()?` | `nil` | Вызывается при изменении значения. |

**Возвращаемые методы:** общие методы +
- `:Get() -> boolean`
- `:Set(newVal: boolean, silent?: boolean)`
- `:AddColorPicker(cfg?) -> InlineColorPicker` — добавляет компактный свотч (`22×18`) прямо в строку слева от свитча (клик открывает модалку `ColorPicker` без переключения `Toggle`).
- `:AddKeybind(cfg?) -> InlineKeybind` — добавляет компактную пилюлю бинда в ту же строку слева от свитча (клик включает запись клавиши без переключения `Toggle`).

При `Toggle:SetLocked(true)` автоматически блокируются и все прикреплённые inline-подконтролы (закрываются открытые модалки `ColorPicker`, сбрасывается режим записи `Keybind`, игнорируются нажатия клавиш).

#### Параметры `Toggle:AddColorPicker(cfg?)`

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Flag` | `string?` | `nil` | Ключ флага в `Config` (`Color3`). |
| `Title` (алиас `Name`) | `string` | `"<ToggleName> Color"` | Заголовок модального окна выбора цвета. |
| `Default` (алиас `CurrentValue`) | `Color3 \| string \| table?` | `Theme.Current.Accent` | Начальный цвет (`Color3`, Hex или RGB-таблица). |
| `Rainbow` | `boolean` | `false` | Включить ли режим радуги. |
| `Callback` | `(color: Color3) -> ()?` | `nil` | Вызывается при изменении цвета. |

Методы `InlineColorPicker` (заморожен): `:Get() -> Color3`, `:Set(color, silent?)`, `:SetRainbow(enabled)`, `:GetRainbow() -> boolean`, `:Destroy()`.

#### Параметры `Toggle:AddKeybind(cfg?)`

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Flag` | `string?` | `nil` | Ключ флага в `Config` (`Enum.KeyCode \| Enum.UserInputType`). |
| `Default` (алиас `CurrentKeybind`) | `string \| Enum.KeyCode \| Enum.UserInputType?` | `nil` | Начальная клавиша. |
| `Mode` | `"Toggle" \| "Hold"` | `"Toggle"` | Режим срабатывания (`Toggle` — переключение по нажатию, `Hold` — активно пока клавиша зажата). |
| `SyncToggle` | `boolean` | `true` | Синхронно переключать родительский `Toggle` (с учётом его `Locked` и `Warning`). |
| `Callback` | `(key, active: boolean) -> ()?` | `nil` | Вызывается при активации/отпускании бинда. |
| `ChangedCallback` | `(newKey?) -> ()?` | `nil` | Вызывается при переназначении клавиши. |

Методы `InlineKeybind` (заморожен): `:Get()`, `:Set(newKey, silent?)`, `:GetMode() -> string`, `:SetMode(mode)`, `:Destroy()`.

```luau
local esp = Section:Toggle({
    Name = "Crystal ESP",
    Flag = "esp_enabled",
    Default = false,
    Callback = function(on)
        print("ESP:", on)
    end,
})

esp:AddColorPicker({
    Flag = "esp_color",
    Default = "#FF2A55",
    Callback = function(color)
        print("ESP Color:", color)
    end,
})

esp:AddKeybind({
    Flag = "esp_bind",
    Default = "V",
    Mode = "Toggle",
    SyncToggle = true,
    Callback = function(key, active)
        print("ESP Bind:", key and key.Name, active)
    end,
})
```

---

### `Slider`

Источник: `src/Components/Inputs.luau`. Поддерживает перетаскивание, клик по треку и ручной ввод числа в правом поле.

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` | `string` | `"Slider"` | Название слайдера. |
| `Flag` | `string?` | `nil` | Ключ для конфигов (`number`). |
| `Min` | `number` | `0` | Минимальное значение (альтернатива: `Range = { min, max }`). |
| `Max` | `number` | `100` | Максимальное значение (если `Max <= Min`, принудительно `Min + 1`). |
| `Range` | `{ number }?` | `nil` | Альтернативный способ задать `{ Min, Max }`. |
| `Step` (алиас `Increment`) | `number` | `1` | Шаг привязки. |
| `Decimals` | `number?` | авто по `Step` | Количество знаков после запятой при округлении и форматировании. |
| `Suffix` | `string` | `""` | Суффикс отображаемого значения (например, `" ws"`, `"%"`, `"x"`). |
| `Default` (алиас `CurrentValue`) | `number` | `Min` | Начальное значение. |
| `Locked` | `boolean` | `false` | Заблокирован ли слайдер. |
| `Callback` | `(value: number) -> ()?` | `nil` | Вызывается при изменении привязанного значения. |

**Возвращаемые методы:** общие методы + `:Get() -> number`, `:Set(newVal: number, silent?: boolean)`.

```luau
Section:Slider({
    Name = "Camera FOV",
    Flag = "cam_fov",
    Min = 50,
    Max = 120,
    Step = 0.5,
    Decimals = 1,
    Suffix = " deg",
    Default = 70,
    Callback = function(v)
        workspace.CurrentCamera.FieldOfView = v
    end,
})
```

---

### `Input` / `Textbox`

Источник: `src/Components/Inputs.luau`. `Section:Textbox(...)` — полный алиас `Section:Input(...)`.

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` | `string` | `"Input"` | Подпись над полем ввода. |
| `Flag` | `string?` | `nil` | Ключ для конфигов (`string`). |
| `Default` (алиас `CurrentValue`) | `string` | `""` | Начальный текст. |
| `Placeholder` (алиас `PlaceholderText`) | `string` | `"Enter text..."` | Подсказка в пустом поле. |
| `ClearTextOnFocus` | `boolean` | `false` | Очищать ли поле при клике. |
| `Numeric` | `boolean` | `false` | Оставлять только цифры, точку и минус при потере фокуса. |
| `Locked` | `boolean` | `false` | Заблокирован ли ввод. |
| `Callback` | `(text: string, enterPressed: boolean) -> ()?` | `nil` | Вызывается при потере фокуса (`FocusLost`). |

**Возвращаемые методы:** общие методы + `:Get() -> string`, `:Set(text: string, silent?: boolean)`.

---

### `Dropdown`

Источник: `src/Components/Selection.luau`. Рендерится в верхнем портальном слое `PopupLayer` поверх всех карточек, плавно выезжает по `Y` (`±7px`) в сторону раскрытия (`0.14s Quint Out` при открытии с поворотом шеврона `0° -> 180°`, `0.10s Quad Out` при закрытии, мгновенно при `MotionProfile == "Instant"`), автоматически переворачивается вверх у нижней границы экрана и закрывается при клике снаружи, смене вкладки или скрытии окна.

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` | `string` | `"Dropdown"` | Подпись над селектором. |
| `Flag` | `string?` | `nil` | Ключ для конфигов (`string?` в Single, `{ string }` в Multi). |
| `Options` | `{ string }` | `{}` | Список доступных вариантов. |
| `Multi` | `boolean` | `false` | Режим множественного выбора. |
| `Default` (алиас `CurrentOption`) | `string \| { string }?` | `nil` | Начально выбранный элемент (или список элементов при `Multi = true`). |
| `Placeholder` | `string` | `"Select..."` | Текст, когда ничего не выбрано. |
| `Search` | `boolean?` | `true` если `#Options >= 7` | Встроенная строка поиска внутри выпадающего списка. Укажите `false`, чтобы принудительно отключить. |
| `Locked` | `boolean` | `false` | Заблокирован ли дропдаун. |
| `Warning` | `WarningSpec?` | `nil` | Гард перед выбором элемента (`ctx = { Name, Action = "Select", Value }`). |
| `Callback` | `(value: string \| { string }) -> ()?` | `nil` | В Single передаёт `string`, в Multi — массив `{ string }` в порядке `Options`. |

**Возвращаемые методы:** общие методы +
- `:Get() -> string? | { string }`
- `:Set(val, silent?: boolean)`
- `:Refresh(newOptions: { string }, keepSelection?: boolean)` — обновляет список опций на лету; при `keepSelection = true` сохраняет текущие выборы, если они есть в новом списке.

```luau
local drop = Section:Dropdown({
    Name = "Target Priority",
    Flag = "target_prio",
    Options = { "Closest", "Lowest HP", "Crosshair", "Boss" },
    Default = "Crosshair",
    Search = true,
    Callback = function(selected)
        print("Selected:", selected)
    end,
})
```

---

### `Checklist`

Источник: `src/Components/Selection.luau`. Компактный список чекбоксов внутри карточки.

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` | `string` | `"Checklist"` | Заголовок списка. |
| `Flag` | `string?` | `nil` | Ключ для конфигов (`{ string }`). |
| `Options` | `{ string }` | `{}` | Список пунктов. |
| `Default` (алиас `CurrentValue`) | `{ string }?` | `{}` | Массив изначально отмеченных пунктов. |
| `Locked` | `boolean` | `false` | Заблокирован ли список. |
| `Callback` | `(selectedList: { string }) -> ()?` | `nil` | Вызывается при клике по пункту с массивом отмеченных имён. |

**Возвращаемые методы:** общие методы + `:Get() -> { string }`, `:Set(list: { string }, silent?: boolean)`.

---

### `Keybind`

Источник: `src/Components/Selection.luau`. Поддерживает клавиши клавиатуры (`Enum.KeyCode`) и кнопки мыши (`MouseButton2`, `MouseButton3`), автоматически игнорирует клик LMB по самой пилюле при начале записи; `Escape` — отмена записи, `Backspace`/`Delete` — сброс в `None`.

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` | `string` | `"Keybind"` | Название бинда. |
| `Flag` | `string?` | `nil` | Ключ для конфигов (`Enum.KeyCode \| Enum.UserInputType`). |
| `Default` (алиас `CurrentKeybind`) | `string \| Enum.KeyCode \| Enum.UserInputType?` | `nil` | Начальная клавиша (например `"F"`, `Enum.KeyCode.RightShift`, `"MouseButton2"`). |
| `Locked` | `boolean` | `false` | Заблокирован ли бинд (не переназначается и не срабатывает). |
| `Callback` | `(key) -> ()?` | `nil` | Вызывается при нажатии назначенной клавиши (если `not gameProcessed`). |
| `ChangedCallback` | `(newKey?) -> ()?` | `nil` | Вызывается при переназначении или сбросе клавиши. |

**Возвращаемые методы:** общие методы + `:Get() -> (Enum.KeyCode | Enum.UserInputType)?`, `:Set(newKey, silent?: boolean)`.

---

### `ColorPicker`

Источник: `src/Components/Selection.luau` + `src/Modals.luau`. Строка с Hex-кодом и образцом цвета, по клику открывает центрированное модальное окно: 2D HSV-квадрат, Hue-слайдер, поля `R`/`G`/`B`, переключатель `Rainbow Mode` и кнопку `Apply Color`.

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` | `string` | `"Color"` | Название контрола и заголовок модалки. |
| `Flag` | `string?` | `nil` | Ключ для конфигов (`Color3`). |
| `Default` (алиас `CurrentValue`) | `Color3 \| string \| table?` | `Theme.Current.Accent` | Начальный цвет: `Color3`, Hex-строка (`"#E11D48"`), `{ R, G, B }` (0..1) или `{ 225, 29, 72 }` (0..255). |
| `Rainbow` | `boolean` | `false` | Включить ли режим плавного перелива радуги сразу (продолжает работать и после закрытия модалки, отключается при `Unload`). |
| `Locked` | `boolean` | `false` | Заблокирован ли выбор цвета. |
| `Callback` | `(color: Color3) -> ()?` | `nil` | Вызывается в реальном времени при выборе цвета, вводе RGB, в Rainbow-цикле и при нажатии `Apply Color`. |

**Возвращаемые методы:** общие методы + `:Get() -> Color3`, `:Set(color, silent?: boolean)`, `:SetRainbow(enabled: boolean)`.

---

### `Label`

Источник: `src/Components/Display.luau`. Принимает строку `Section:Label("Text")` или таблицу. Поддерживает `RichText`, моноширинный шрифт, динамическую смену цвета и автообновление по таймеру через `:Bind(...)`.

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Text` (алиасы `Content`, `Name`) | `string` | `""` | Отображаемый текст с автопереносом (`TextWrapped = true`). |
| `ColorKey` (алиас `Color`) | `string \| Color3` | `"SubText"` | Ключ цвета из активной палитры (`"Text"`, `"SubText"`, `"AccentGlow"`, `"Success"`, `"Error"` и т.д.) или прямой `Color3`. |
| `RichText` | `boolean` | `false` | Включает поддержку Roblox `RichText`-разметки. |
| `Mono` | `boolean` | `false` | Использовать моноширинный шрифт `Enum.Font.Code`. |
| `TextSize` | `number` | `13` | Размер шрифта в пикселях. |

**Возвращаемые методы:** общие методы +
- `:Set(text: any, colorOrKey?: string | Color3)` — обновляет текст и опционально перекрашивает `Label` (по ключу темы или `Color3`).
- `:Get() -> string`
- `:Bind(intervalSec: number, callback: () -> (string, (string | Color3)?))` — запускает таймер автообновления текста (и опционально цвета); автоматически останавливается через `Maid` при `Destroy()` или `Veylith:Unload()`.
- `:Unbind()` — останавливает активный таймер `:Bind(...)`.

---

### `Paragraph`

Источник: `src/Components/Display.luau`. Карточка с жирным заголовком и многострочным описанием.

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Title` (алиас `Name`) | `string` | `"Info"` | Заголовок блока. |
| `Content` (алиас `Text`) | `string` | `""` | Основной текст. |
| `RichText` | `boolean` | `false` | Включает поддержку Roblox `RichText` для заголовка и текста. |

**Возвращаемые методы:** общие методы + `:Set(titleOrTable, content?)` — поддерживает `p:Set("New Title", "New body")` и `p:Set({ Title = "...", Content = "..." })`.

---

### `Divider`

Источник: `src/Components/Display.luau`. Вызывается без параметров (`Section:Divider()`), рисует тонкую градиентную линию высотой `1px` с мягким затуханием к краям. Возвращает общие методы контрола.

---

### `Banner`

Источник: `src/Components/Display.luau`. Полноширинная приветственная/статусная плашка с кристальными гранями, описанием и строкой статус-бейджей (идеально сочетается с `Tab:Section({ FullWidth = true })`).

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Title` | `string` | `"Welcome to Veylith"` | Заголовок баннера (`16px Bold`). |
| `Content` (алиас `Description`) | `string` | `""` | Текст описания. |
| `Badges` | `{ { Label: string?, Value: string, Accent: boolean?, Color: string? } }?` | `nil` | Массив бейджей внизу баннера. `Color` принимает ключ темы (`"Success"`, `"AccentGlow"`, `"Info"`, `"Warning"`, `"Error"`). |

**Возвращаемые методы:** общие методы +
- `:SetTitle(text: string)`
- `:SetContent(text: string)`
- `:SetBadge(labelKey: string, newValue: string)` — обновляет значение бейджа по его `Label` в реальном времени.

---

### `KeyValue`

Источник: `src/Components/Display.luau`. Компактная (`33px`) строка телеметрии «ключ слева — значение справа» с опциональной кнопкой копирования.

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` (алиас `Key`) | `string` | `"Metric"` | Название метрики слева. |
| `Value` | `any` | `"-"` | Значение справа. |
| `Mono` | `boolean` | `false` | Использовать моноширинный шрифт `Enum.Font.Code` (удобно для ID, FPS, Ping). |
| `ValueColor` | `string` | `"Text"` | Ключ цвета значения из палитры. |
| `Copyable` | `boolean` | `false` | Добавляет справа кнопку с иконкой `copy`, копирующую текущее значение через `setclipboard` + показывающую тост. |

**Возвращаемые методы:** общие методы + `:Set(newValue: any)`, `:Get() -> string`.

---

### `ProgressBar`

Источник: `src/Components/Display.luau`. Динамический индикатор прогресса с плавным `Tween`-заполнением по активному профилю `Motion` и переливающимся акцентным градиентом темы.

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` (алиас `Title`) | `string` | `"Progress"` | Заголовок индикатора слева. |
| `Min` | `number` | `0` | Минимальное значение диапазона. |
| `Max` | `number` | `100` | Максимальное значение диапазона. |
| `Default` | `number` | `Min` (`0`) | Начальное значение. |
| `Suffix` | `string` | `"%"` | Суффикс отображаемого значения. |
| `ShowPercent` | `boolean` | `true` | Показывать процент (`0..100%`) вместо сырого числа. |
| `ValueText` | `((value, min, max) -> string) \| string?` | `nil` | Кастомный форматтер подписи значения справа. |

**Возвращаемые методы:** общие методы +
- `:Set(value: number, customText?: string)` — плавно обновляет прогресс и опционально переопределяет подпись значения.
- `:SetRange(min: number, max: number)` — меняет границы `[Min, Max]` и пересчитывает заполнение.
- `:Get() -> number` — возвращает текущее значение.

---

### `Console`

Источник: `src/Components/Display.luau`. Встроенный терминал/логгер с кольцевым буфером строк (`MaxLines`), цветовой кодировкой уровней из `Theme`, переключением `AutoScroll`, копированием всех строк (`Copy` -> `setclipboard`) и очисткой (`Clear`).

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` (алиас `Title`) | `string` | `"Console"` | Заголовок шапки консоли. |
| `Height` | `number` | `190` | Фиксированная высота окна вывода в пикселях (минимум `96`). |
| `MaxLines` | `number` | `150` | Максимум строк в кольцевом буфере (старые строки удаляются автоматически). |
| `Timestamps` | `boolean` | `true` | Добавлять префикс времени `[HH:MM:SS]`. |
| `AutoScroll` | `boolean` | `true` | Автоматически прокручивать вниз при добавлении новых строк. |
| `RichText` | `boolean` | `false` | Включить Roblox `RichText` для строк вывода. |
| `Monospace` | `boolean` | `true` | Моноширинный шрифт `Enum.Font.Code` (`false` -> `Gotham`). |

**Возвращаемые методы:** общие методы +
- `:Log(text: any, level?: "Info" | "Success" | "Warning" | "Error" | "Debug")` — добавляет строку с цветом уровня из активной палитры.
- `:Info(text)`, `:Success(text)`, `:Warn(text)`, `:Error(text)`, `:Debug(text)` — шорткаты по уровням.
- `:Clear()` — очищает консоль.
- `:SetAutoScroll(enabled: boolean)` / `:GetAutoScroll() -> boolean` — управляет автопрокруткой.
- `:GetLines() -> { string }` — возвращает массив всех текущих строк буфера.

```luau
local console = Section:Console({ Name = "Logs", Height = 190, MaxLines = 150 })
console:Info("Hub started")
console:Success("Loaded profile")
console:Warn("Low FPS detected")
console:Error("Request timed out")
console:Debug("tick=" .. tostring(os.clock()))
```

---

### `AudioPlayer` (алиас `MusicPlayer`)

Источник: `src/Components/Display.luau`. Встроенный кристальный музыкальный плеер с живым 7-полосным эквалайзером (`PlaybackLoudness`), интерактивным скраббером, регулятором громкости + `Mute`, кнопками `Shuffle` / `Prev` / `Play` / `Next` / `Loop` (`Playlist` -> `Track` -> `Off`), раскрывающимся плейлистом и автоподгрузкой аудиофайлов из `assets/sts/` на GitHub (или локальных файлов / `rbxassetid://`).

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Name` (алиас `Title`) | `string` | `"Music Player"` | Название плеера по умолчанию (пока треки не загружены). |
| `Artist` | `string` | `"Veylith OST"` | Подпись автора по умолчанию для треков без поля `Artist`. |
| `Tracks` | `{ string \| number \| table }?` | `nil` | Ручной список треков: ID (`123456` / `"rbxassetid://..."`), путь к локальному файлу (`"music/song.mp3"`), URL/относительный путь или таблица `{ Title, Artist?, Source }`. |
| `GitHub` | `string \| table?` | `nil` | Репозиторий GitHub (`"Owner/Repo"`, `"Owner/Repo@branch"` или `{ Owner, Repo, Branch?, Path? }`). |
| `BaseUrl` | `string?` | `AssetBaseUrl` / официальный репо | Базовый Raw-URL репозитория. |
| `Path` | `string` | `"assets/sts"` | Папка с аудиофайлами (`.mp3`, `.ogg`, `.wav`, `.flac`) и опциональным `manifest.json`. |
| `AutoDiscover` | `boolean` | `true` *(если нет `Tracks`)* | Автоматически сканировать папку `Path` на GitHub и подгружать треки. |
| `AutoPlay` | `boolean` | `false` | Запустить первый трек сразу после загрузки списка. |
| `LoopMode` | `"Playlist" \| "Track" \| "Off"` | `"Playlist"` | Режим повтора (`"Playlist"` крутит все треки по очереди по кругу). |
| `Shuffle` | `boolean` | `false` | Случайный порядок переключения треков. |
| `Volume` | `number` | `0.5` | Начальная громкость (`0..1`). |
| `VolumeFlag` | `string?` | `nil` | Флаг конфига для сохранения громкости (`0..100`). |
| `ShowPlaylist` | `boolean` | `false` | Раскрыть список треков сразу при создании. |
| `OnTrackChange` | `((track, index) -> ())?` | `nil` | Колбэк при смене активного трека. |

**Возвращаемые методы:** общие методы +
- `:Play()`, `:Pause()`, `:Toggle()`, `:Stop()`, `:Next()`, `:Prev()`, `:SelectTrack(index, playNow?)`
- `:SetTracks(list, playNow?)`, `:AddTrack(track)`, `:RefreshGitHub()`
- `:SetVolume(0..1)`, `:GetVolume() -> number`, `:SetMuted(bool)`
- `:SetLoopMode("Playlist" | "Track" | "Off")`, `:GetLoopMode() -> string`, `:SetShuffle(bool)`
- `:GetCurrentTrack()`, `:GetTracks()`, `:IsPlaying() -> boolean`

```luau
local player = Section:AudioPlayer({
    Name = "Hub OST",
    Path = "assets/sts",
    LoopMode = "Playlist",
    Volume = 0.45,
})
```

---

### `PlayerProfile` (3D/2D Viewport)

Источник: `src/Components/Display.luau`. Виджет профиля игрока с живым 3D-превью, клонированным напрямую из `player.Character` в `Workspace` (без ручного пересчёта `Motor6D`/`Accessory`, поэтому все аксессуары и одежда сидят идеально).

**Возможности виджета:**
- Клонирует `player.Character` с временным `Archivable = true`, очищает скрипты/GUI/звуки/частицы/эффекты/`Tool`/`Animator`, скрывает ник/HP у `Humanoid`, якорит все `BasePart`, центрирует модель через `PivotTo` над тонким 3D рубиновым подиумом.
- Интерактивное вращение мышкой и пальцем (`yaw` 360°, `pitch` `[-25°, +35°]`) с инерцией и мягким авто-вращением в покое.
- Плавный зум колесом мыши (`[4.5, 13.5]` студов) и мини-кнопки `+` / `-` в левом нижнем углу.
- Переключатель `3D` ↔ `2D` (портрет `AvatarBust` через `GetUserThumbnailAsync`) и кнопка обновления (`refresh`) в правом верхнем углу.
- Автоматически переснимает скин при `player.CharacterAdded` (с задержкой `0.8s`), а при отсутствии `Character` автоматически переключается в `2D`.
- Под вьюпортом выводит `DisplayName`, `@Username`, `UserId` и `Account Age` (в днях).

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Player` | `Player?` | `Players.LocalPlayer` | Игрок, чей профиль отображается. |
| `ViewportHeight` | `number` | `224` | Высота 3D-вьюпорта в пикселях. |
| `UserId` | `number?` | `player.UserId` | Переопределение отображаемого UserId (и портрета 2D). |
| `DisplayName` | `string?` | `player.DisplayName` | Переопределение отображаемого имени. |
| `Username` | `string?` | `player.Name` | Переопределение `@Username`. |
| `AccountAge` | `number?` | `player.AccountAge` | Переопределение возраста аккаунта в днях. |

**Возвращаемые методы:** общие методы + `:SetMode(mode: "3D" | "2D")`.

```luau
local profile = PlayerSection:PlayerProfile({
    ViewportHeight = 224,
})
-- profile:SetMode("2D")
```

---

## 6. Блокировка контролов и `Warning`-гарды

### Блокировка контролов (`Locked`)

В `Base.luau` поддерживается опция `Locked = true` при создании контрола и методы `:SetLocked(boolean)` / `:IsLocked()`. Заблокированный контрол покрывается полупрозрачным щитом с иконкой замка `lock`, приглушает цвет заголовка (`DisabledText`) и блокирует любые клики/ввод. *(Опции `LockReason` в текущей версии нет — пояснение при необходимости можно вывести через `Subtitle` или `Label`.)*

### `Warning`-гарды (`Button`, `Toggle`, `Dropdown`)

Источник: `src/Modals.luau` (`Modals:Guard`). Передайте таблицу `Warning = { ... }` в опции `Button`, `Toggle` (срабатывает на включение) или `Dropdown` (срабатывает на выбор).

| Поле `Warning` | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Mode` | `"Before" \| "Check" \| "After"` | `"Check"` если задан `Check`, иначе `"Before"` | Режим работы гарда. |
| `Id` | `string?` | `ctx.Name` или `"guard"` | Идентификатор для `Once` и `Remember`. |
| `Title` | `string?` | зависит от `Mode` | Заголовок модалки или тоста. |
| `Content` | `string?` | `""` | Текст предупреждения. |
| `Level` | `"Info" \| "Success" \| "Warning" \| "Error" \| "Danger"` | `"Warning"` | Уровень важности и цветовая схема. |
| `When` | `(ctx) -> boolean?` | `nil` | Предикат: если возвращает `false`, гард пропускается и действие выполняется сразу. |
| `Check` | `(ctx) -> (boolean, string?)?` | `nil` | (Для `Mode = "Check"`) Функция проверки; возврат `false, "причина"` показывает тост с причиной. |
| `Block` | `boolean` | `true` | (Для `Mode = "Check"`) При `false` показывает предупреждение, но всё равно выполняет действие. |
| `Yes` / `No` | `string` | `"Continue"` / `"Cancel"` | Подписи кнопок модалки в режиме `Before`. |
| `Delay` | `number?` | `nil` | Секунды блокировки кнопки подтверждения (обратный отсчёт перед разблокировкой). |
| `Once` | `boolean` | `false` | Показать только один раз за текущую сессию. |
| `Remember` | `boolean` | `false` | (Для `Mode = "Before"`) Добавляет чекбокс «Don't ask again this session» (хранится в памяти сессии). |
| `RememberText` | `string` | `"Don't ask again this session"` | Текст чекбокса запоминания. |

```luau
Section:Toggle({
    Name = "High-Risk Module",
    Default = false,
    Warning = {
        Id = "risky_mod",
        Mode = "Before",
        Title = "Confirm Risky Feature",
        Content = "This action may be detected on strict servers.",
        Level = "Danger",
        Delay = 2,
        Remember = true,
    },
    Callback = function(on)
        print("Risky:", on)
    end,
})
```

---

## 7. Глобальный поиск `Search Components`

Источник: `src/Window.luau` + `src/Components/Base.luau`.

- Строка `Search Components` в шапке фильтрует контролы и секции **по всем вкладкам одновременно** (у которых `Searchable ~= false`).
- По умолчанию каждый контрол индексируется по:
  - `Name` / `Title`,
  - `Subtitle` / `Content`,
  - `Flag` (удобно использовать как скрытый тег для поиска!),
  - плюс заголовок секции и название вкладки (`secTitle .. " " .. tabName`).
- Найденные живые секции временно переносятся в единую страницу результатов `GlobalSearchPage` (отдельно `FullWidth`-секции наверх в `srFullHolder`, обычные — в 2-колоночный `srBentoRow`) с префиксом `[ИмяВкладки] ИмяСекции`. Все контролы внутри результатов полностью кликабельны.
- При очистке строки поиска или клике по любой вкладке сайдбара все секции возвращаются строго в исходный `HomeParent` с исходным `LayoutOrder` и заголовком.

---

## 8. Темы и профили анимации

Источник: `src/Theme.luau` и `src/Animations.luau`.

### Встроенные палитры (`Veylith:SetPalette(name, keepMotion?)`)

| Имя палитры | Мотив (`Motif`) | Описание |
| :--- | :--- | :--- |
| `CrimsonCrystal` *(по умолчанию)* | `Crystal` | Глубокий обсидиан `#0A080A` + рубиновый акцент `#E11D48` / `#FF2A55` + розовый блик `#FDA4AF`; фон с огранёнными осколками и лучами. |
| `AmethystShard` | `Amethyst` | Тёмный обсидиан-фиолет + аметистовый акцент; друза вытянутых гексагональных кристаллов. |
| `SapphireFrost` | `Frost` | Ночной синий обсидиан + ледяной сапфир; геометрическая снежинка / ледяная изморозь. |
| `EmeraldPrism` | `Prism` | Тёмно-хвойный обсидиан + изумрудный акцент; ступенчатая решётка изумрудной огранки (`emerald-cut`). |
| `ObsidianGold` | `Filigree` | Тёмный уголь + тёплое золото; арт-деко орнамент и золотая геометрия. |

### Профили анимации (`Veylith:SetMotion(name)`)

| Имя профиля | Open (`Exponential Out`) | Close (`Quint Out`) | Fast (hover / вкладки) | Сдвиг Y (окно / вкладка) |
| :--- | :--- | :--- | :--- | :--- |
| `Crystal` *(по умолчанию)* | `0.18s` | `0.13s` | `0.12s` | `10px` / `6px` |
| `Snappy` | `0.13s` | `0.09s` | `0.08s` | `8px` / `4px` |
| `Instant` | `0s` | `0s` | `0s` | `0px` / `0px` |

### Регистрация кастомной палитры

Достаточно переопределить только нужные ключи (`Color3`, а также опционально `WindowTransparency`, `CardTransparency`, `DefaultMotion`, `Motif` — одно из `"Crystal" | "Frost" | "Amethyst" | "Prism" | "Filigree"`, по умолчанию `"Crystal"`) — остальные состояния (`SurfaceHover`, `AccentHover`, `AccentActive`, `StrokeHover`, `AccentBright`, `AccentDark`, `AccentGlow`, `Disabled` и т.д.) движок выведет автоматически:

```luau
Veylith:RegisterPalette("RoseObsidian", {
    Accent = Color3.fromRGB(244, 63, 132),
    AccentBright = Color3.fromRGB(255, 102, 162),
    AccentGlow = Color3.fromRGB(255, 196, 220),
    WindowTransparency = 0.04,
    CardTransparency = 0.02,
    Motif = "Crystal",
})
Veylith:SetPalette("RoseObsidian")
```

---

## 9. Уведомления, модалки и безопасный `KeySystem`

### Тост-уведомления (`Veylith:Notify`)

Источник: `src/Notifications.luau`. Стек в правом верхнем углу (до `4` одновременно, остальные ждут в очереди). Принимает строку `Veylith:Notify("Saved")` или таблицу:

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Title` | `string` | `"Veylith"` | Заголовок уведомления. |
| `Content` | `string?` | `nil` | Описание (с переносом строк). |
| `Type` | `"Info" \| "Success" \| "Warning" \| "Error"` | `"Info"` | Цвет акцента, обводки и иконка бейджа. |
| `Duration` | `number \| false` | `4.5` | Длительность в секундах (с полосой и отсчётом). `0`, `false` или `math.huge` — sticky-уведомление до ручного закрытия. |
| `Actions` | `{ { Name: string?, Callback: (() -> ())? } }?` | `nil` | Кнопки действий внизу тоста (первая оформляется как `Primary`, клик закрывает тост). |

**Возвращаемый хэндл:** `{ Close: () -> (), IsClosed: () -> boolean }`.

### Модалки `Veylith:Confirm` и `Veylith:Dialog`

Источник: `src/Modals.luau`.

- **`Veylith:Confirm(options) -> boolean`** (**yields** до клика пользователя):
  - Параметры: `Title`, `Subtitle`, `Content`, `Level` (`"Warning"` / `"Danger"` и т.д.), `Danger` (`boolean`), `Yes` (`"Confirm"`), `No` (`"Cancel"`), `Delay` (`number?`, обратный отсчёт на кнопке подтверждения), `Checkbox` (`string?`).
- **`Veylith:Dialog(options) -> { Close: () -> (), IsChecked: () -> boolean }`**:
  - Параметры: `Title`, `Subtitle`, `Content`, `Width` (`380`), `Closable` (`true`), `Level`, `Checkbox`, `OnClose`, `Buttons = { { Name, Style ("Default"|"Primary"|"Danger"), Delay, Keep (boolean — не закрывать окно по клику), Callback(checked) } }`.

### Безопасный View-only `Veylith:KeySystem`

Источник: `src/Modals.luau`. Библиотека **не валидирует ключ сама** — она лишь рисует форму и передаёт введённый ключ + замороженный контроллер `view` в ваш приватный `OnSubmit`:

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `OnSubmit` *(обязательный)* | `(key: string, view: KeySystemView) -> ()` | — | Приватный валидатор вашего хаба. |
| `Title` | `string` | `"Veylith Access"` | Заголовок окна ключа. |
| `Subtitle` | `string` | `"Enter your license key to unlock."` | Подзаголовок. |
| `Note` | `string` | `""` | Начальный текст строки статуса. |
| `Placeholder` | `string` | `"VLTH-XXXX-XXXX-XXXX"` | Плейсхолдер поля ввода. |
| `SubmitText` | `string` | `"Verify Key"` | Текст кнопки отправки. |
| `Width` | `number` | `380` | Ширина модалки. |
| `Closable` | `boolean` | `true` | Разрешить закрытие крестиком/фоном. |
| `Links` | `{ { Name: string?, Url: string?, Callback: (() -> ())? } }?` | `nil` | Кнопки ссылок («Get Key», Discord — копируют `Url` в буфер через `setclipboard`). |
| `OnClose` | `() -> ()?` | `nil` | Вызывается, если пользователь закрыл окно до `view:Unlock()`. |

**Методы объекта `view`:**
- `view:SetStatus(text: string, level?: "Info" | "Success" | "Warning" | "Error" | "Danger")`
- `view:SetBusy(isBusy: boolean)` — блокирует повторную отправку и меняет текст кнопки на `"Verifying..."`
- `view:Shake()` — горизонтальная тряска модалки при неверном ключе
- `view:Unlock()` — закрывает окно ключа без вызова `OnClose`
- `view:Close()` — закрывает окно ключа (вызывает `OnClose`)

```luau
Veylith:KeySystem({
    Title = "MyHub Access",
    Subtitle = "License verification required.",
    SubmitText = "Authenticate",
    Links = { { Name = "Get Key", Url = "https://example.com/key" } },
    OnSubmit = function(enteredKey, view)
        view:SetBusy(true)
        view:SetStatus("Checking license...", "Info")

        -- Здесь ваша обфусцированная проверка (сервер / HWID / подпись)
        local valid = (enteredKey == "MY-SECRET-KEY")

        if valid then
            view:SetStatus("Access granted!", "Success")
            task.wait(0.25)
            view:Unlock()
            StartMyHub() -- окно хаба создаётся ТОЛЬКО здесь
        else
            view:SetBusy(false)
            view:SetStatus("Invalid key.", "Error")
            view:Shake()
        end
    end,
    OnClose = function()
        Veylith:Unload()
    end,
})
```

---

## 10. Флаги и JSON-конфиги

Источник: `src/Config.luau`.

- Флаги хранятся в приватной таблице `Flags` внутри замыкания `Config.luau` и доступны снаружи **только** через `Veylith:GetFlag(flag)` и `Veylith:SetFlag(flag, value)`.
- Файлы конфигов сохраняются в `Veylith/configs/<sanitized_name>.json` через `writefile` / `readfile` / `delfile` / `listfiles`.
- **Авто-загрузка (`Veylith/configs/_autoload.json`):** хранит глобальный авто-конфиг (`global`) и таблицу авто-конфигов по `tostring(game.PlaceId)` (`places`). Служебные файлы, начинающиеся с `_` (включая `_autoload.json`), автоматически скрыты из `Veylith:ListConfigs()` и защищены от перезаписи через `SaveConfig`/`DeleteConfig`.
- **Поддерживаемые сериализуемые типы:**
  - `boolean`, `number`, `string`,
  - таблицы и массивы (`Dropdown Multi`, `Checklist`),
  - `Color3` (сериализуется как `{ __vlth = "Color3", r, g, b }`),
  - `Enum.KeyCode` (`{ __vlth = "KeyCode", name }`),
  - `Enum.UserInputType` (`{ __vlth = "UserInputType", name }`).

```luau
local ok, err = Veylith:SaveConfig("legit")
if not ok then
    warn("Save failed:", err)
end

-- Назначить авто-загрузку для текущего PlaceId (perPlace = true) или глобально (false)
Veylith:SetAutoLoad("legit", true)
local currentAuto = Veylith:GetAutoLoad() -- приоритет PlaceId -> Global

-- Вызвать один раз после создания всех контролов хаба:
local loaded, nameOrErr = Veylith:LoadAutoConfig()
if loaded then
    print("Auto-loaded config:", nameOrErr)
end

local configs = Veylith:ListConfigs()
Veylith:LoadConfig("legit")
Veylith:DeleteConfig("old_profile")
```

---

## 11. Watermark и Active Keybinds HUD

Источник: `src/Hud.luau`. Оба виджета живут в отдельном `ScreenGui` (`DisplayOrder = 190`), свободно перетаскиваются мышкой/пальцем (не зависят от `UIScale` окна) и полностью уничтожаются через `RootMaid` при `Veylith:Unload()`.

### `Veylith:SetWatermark(config)`

Принимает `boolean` (вкл/выкл) или таблицу настроек:

| Параметр | Тип | По умолчанию | Описание |
| :--- | :--- | :--- | :--- |
| `Enabled` | `boolean` | `true` (если передана таблица) | Показывать ли пилюлю Watermark. |
| `Text` | `string?` | заголовок окна (`"Veylith"`) | Пользовательский заголовок слева. |
| `ShowFPS` | `boolean` | `true` | Показывать живой FPS (обновляется каждые `0.5s`). |
| `ShowPing` | `boolean` | `true` | Показывать пинг в `ms`. |
| `ShowTime` | `boolean` | `true` | Показывать текущее время (`HH:MM:SS`). |
| `ShowUser` | `boolean` | `false` | Показывать `DisplayName` локального игрока. |

### `Veylith:SetKeybindsHud(enabled: boolean)`

Показывает плавающее окно со списком активных биндов в реальном времени (`[Клавиша] Название | Режим`). Автоматически отслеживает все `Toggle:AddKeybind(...)` и `Section:Keybind(...)` (кроме биндов с `Hud = false`, например `Toggle Menu Key`). Переключатели `Show Watermark` и `Show Keybinds HUD` также доступны в `Window:AddSettingsTab -> Interface`.

---

## 12. Загрузчик внешних ассетов

Источник: `src/Assets.luau`.

- `Veylith:AssetsSupported() -> boolean` — проверяет наличие `getcustomasset`/`getsynasset` и `writefile`.
- `Veylith:SetAssetBaseUrl(url?)` — задаёт базовый URL для относительных путей (и опционального удалённого `icons_atlas.png`).
- `Veylith:LoadAsset(name, url, forceRefresh?) -> string?` — скачивает PNG/WebP через `request`/`http_request`/`syn.request`/`http.request`/`fluxus.request` (с фоллбэком на `game.HttpGet`), кэширует в `VeylithCache/assets/<name>_<fnv1a_hash>.<ext>` и возвращает URI `getcustomasset` (или `nil` без ошибок при сбое).
- `Veylith:LoadAudio(name, source, forceRefresh?) -> string?` — резолвит `rbxassetid://`, локальный аудиофайл (`isfile` -> `getcustomasset`) или скачивает `.mp3`/`.ogg`/`.wav`/`.flac` по URL/относительному пути в `VeylithCache/audio/` и возвращает готовый `SoundId`.
- `Veylith:DiscoverGitHubAudio(spec?) -> { { Title, Artist, Source, FileName } }` — автоматически находит аудиофайлы в папке `assets/sts/` указанного GitHub-репозитория через Contents API с фоллбэком на `manifest.json`.
- `Veylith:PreloadAssets(assetMap, onEach?)` — фоновая параллельная предзагрузка словаря `{ [name] = url }`.
- `Veylith:ListIcons() -> { string }` — возвращает отсортированный список всех **96** встроенных иконок атласа (`12×8`).

---

## 12. Жизненный цикл и `Unload`

### Режимы анимации выгрузки (`UnloadEffect`)

Перед уничтожением интерфейса `Veylith:Unload(effectOverride?)` (и кнопка `Unload` в `Settings -> Session`) проигрывает один из 8 режимов:

| Режим | Описание |
| :--- | :--- |
| `Random` *(по умолчанию)* | Каждый раз случайно выбирает один из 6 кинематографичных эффектов ниже (`Thanos`, `Shatter`, `Implode`, `Glitch`, `Collapse`, `Explosion`). |
| `Thanos` | Диагональная волна распада (правый верх -> левый низ) с растворением элементов на месте + **450–650** плотных пепельных частиц (`2×2..4×4`) и вращающихся кристальных осколков (`5×8`), анимируемых в одном лёгком `Heartbeat`-цикле без per-particle твинов. |
| `Shatter` | Короткая микро-тряска (`0.09s`) + 3 диагональных вспышки-трещины + разлёт ~35 кристальных осколков под гравитацией с вращением. |
| `Implode` | Сжатие окна в центр сингулярности вместе со сходящимися вихревыми частицами и финальной кольцевой вспышкой. |
| `Glitch` | 3 быстрых горизонтальных глитч-сдвига со сканлайнами, вертикальное схлопывание в яркую `2px` линию акцента и сжатие в точку. |
| `Collapse` | **Detached UI Physics:** 3 акцентных линии-разреза + микро-рывок окна (`0.14s`), затем реальные видимые контролы, кнопки сайдбара/шапки и 3 стеклянные полосы фона отцепляются в `FXOverlay` (с копией `UIScale`), каскадно падают вниз под 2D-гравитацией, отскакивают от нижнего края экрана (`restitution ~ 0.25`), оседают и плавно растворяются (`1.50s`). |
| `Explosion` | **Detached UI Physics:** яркая вспышка, ударная волна и 42 искры в центре (`0.06s`), затем реальные элементы интерфейса и 4 стеклянных фрагмента фона получают мощный радиальный импульс (`550..1100 px/s`) + вращение, рикошетят от левой/правой стен экрана, по дуге падают вниз и плавно растворяются (`1.55s`). |
| `Instant` | Мгновенное уничтожение без анимации (также автоматически используется при `MotionProfile == "Instant"`). |

### Гарантии безопасной очистки

При вызове `Veylith:Unload()` (или `Veylith:Destroy()`, либо нажатии кнопки `Unload` в `AddSettingsTab`):
1. Флаг `isUnloading` немедленно блокирует повторные клики и дублирующие вызовы выгрузки на время анимации.
2. Синхронно закрываются все открытые модалки (`Modals:CloseAll(true)`), попапы, тултипы, `Watermark`, `Keybinds HUD`, активные тосты, плашки `Restore` и `MobileToggle`.
3. Проигрывается выбранный эффект на временном `ScreenGui`-оверлее с жёстким страхующим таймером (`2.3s`), гарантирующим завершение даже при сильных фризах.
4. Финальный `FinalizeCleanup()` уничтожает все окна (`WindowModule.DestroyAll()`), очищает `Core.RootMaid:Clean()` (общий `Heartbeat`, все `ScreenGui`), отменяет твины и `RenderStepped`-фейды (`Animations:CancelAll()`), очищает `Theme:Clear()`, `Config.Clear()` и `Assets:ClearMemoryCache()`.
