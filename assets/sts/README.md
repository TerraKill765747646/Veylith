# Veylith Official Hub Music (`assets/sts/`)

Сюда складывается официальный набор треков хаба для встроенного плеера **Veylith AudioPlayer** (в правой колонке вкладки `Settings -> Music Player` или в любой секции через `Section:AudioPlayer(...)`).

## Как добавить музыку (0 строк кода!)

1. Загрузите аудиофайлы (`.mp3`, `.ogg`, `.wav` или `.flac`) прямо в эту папку `assets/sts/` вашего репозитория на GitHub.
   - Совет: для точного порядка воспроизведения используйте числовые префиксы:
     - `01_Crimson_Horizon.mp3`
     - `02_Obsidian_Drift.mp3`
     - `03_Frost_Pulse.ogg`
   - Плеер автоматически очищает имя файла (`01_Crimson_Horizon.mp3` -> `Crimson Horizon`), сортирует треки по порядку и крутит их по кругу (`LoopMode = "Playlist"`).
2. После загрузки в `Settings -> Music Player` треки подхватятся автоматически через GitHub Contents API и закэшируются на диске в `VeylithCache/audio/`.

## Защита от лимита GitHub API (`manifest.json`)

Если пользователи массово запускают скрипт и упираются в лимит анонимных запросов GitHub API (60 запросов/час на IP), плеер автоматически переходит на чтение `assets/sts/manifest.json` с `raw.githubusercontent.com` (у которого нет этого лимита!).

Вы можете опционально перечислить треки в `assets/sts/manifest.json`:

```json
{
	"Playlist": "Veylith Official OST",
	"Tracks": [
		{ "Title": "Crimson Horizon", "Artist": "Veylith OST", "File": "01_Crimson_Horizon.mp3" },
		{ "Title": "Obsidian Drift", "Artist": "Veylith OST", "File": "02_Obsidian_Drift.mp3" }
	]
}
```
