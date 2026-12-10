# Build and test SATLOOT

[Player downloads](https://github.com/q3579338/SATLOOT-WoW/releases/tag/v1.10.2) · [中文安装图解](guide.zh-CN.md) · [English guide](guide.en.md)

Run the examples in PowerShell from the root of this repository. The player add-on is Lua. Python is for packaging, the optional companion and the offline tests.

## Build a clean add-on

Use a fresh checkout with Python 3.13. The add-on packager needs only the Python standard library.

```powershell
python -B package_addon.py --client Forever
python -B package_addon.py --client all
```

Pick one command. The second writes six ZIPs to `dist`. The build names `SATLOOT-WoW-1.10.2-AddOns.zip` for Forever and `SATLOOT-WoW-1.10.2-<client>.zip` for other flavors correspond to the release names `SATLOOT-1.10.2-<client>.zip`. Renaming changes no bytes. Compare SHA-256 values using the same toolchain. Compression library versions can affect ZIP hashes.

Each archive includes one main folder with the MIT notice and 96 sibling load-on-demand modules. The packager checks the Lua and TOC version, sets the branch interface in all 97 manifests and writes an empty cache and empty module markers. It never needs a game installation or an existing market snapshot. The generated folders are not tracked in Git.

## Run the companion from source

Use a Python installation with Tcl/Tk. On Windows, the virtual environment executable can be called directly.

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe satloot_free.py
```

To request one update from the command line, replace the path below with an installed 1.10.x add-on's parent folder. This command contacts the providers and writes to that installation. Close other helpers for the same installation first.

```powershell
.\.venv\Scripts\python.exe satloot_free.py --addons "E:\World of Warcraft\_forever_\Interface\AddOns" --symbols "300750 510300 NVDA QQQ" --once
```

Use `--help` to list options. Without `--once` the CLI keeps checking until stopped. The UI and CLI share the same folder validation, selection, feed and write logic.

## Verify a change offline

```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
.\.venv\Scripts\python.exe -B -X utf8 -m unittest discover -q
```

The tests use Lua 5.1 through Lupa, stub game frames and chat events, synthetic responses and temporary add-on folders. They cover symbol conflicts, local links, opt-outs, the whisper queue, stale prices, module limits, paper accounts, locale selection and all six packages. They do not launch WoW or send real whispers. A passing test suite cannot establish compatibility with every live game branch or the availability of a provider.

For a smoke test, use a separate test installation and two consenting characters. Confirm that the first player sees a local marker, the second receives only a whisper, `STOP` persists across reloads, and a newer valid quote displays a later source time. Never commit live caches, SavedVariables, personal screenshots or logs.

## Project map

- [WoWStockVoice.lua](../WoWStockVoice/WoWStockVoice.lua) contains the UI, chat handling, local settings and simulation. [QuoteSlots.lua](../WoWStockVoice/QuoteSlots.lua) schedules in-game reads.
- [Symbols.lua](../WoWStockVoice/Symbols.lua) is the searchable directory. [world_catalog.tsv](../world_catalog.tsv) supplies the overseas symbol definitions used by the companion. The test suite checks that the Lua overseas directory agrees with this file.
- [satloot_free.py](../satloot_free.py) hosts the GUI and CLI. [public_feeds.py](../public_feeds.py) handles providers and [public_sync.py](../public_sync.py) handles local selection, validation and synchronization. [quote_slots.py](../quote_slots.py) serializes the module data.
- [locales/translations.txt](../locales/translations.txt) contains the message translations. To regenerate the embedded table on Windows, run `python -B locales/compile.py`. It uses Windows NLS for the Traditional Chinese conversion. Review changes and rerun the tests. Normal builds use the committed Lua directly.

## Optional Windows x64 application build

In the virtual environment above, the following builds the standalone GUI. For reference, the original companion used CPython 3.13.1, PyInstaller 6.22.2, certifi 2026.5.20 and tzdata 2026.2. Different builds can have different binary hashes.

```powershell
.\.venv\Scripts\python.exe -m pip install PyInstaller Pillow
.\.venv\Scripts\python.exe -m PyInstaller --onefile --windowed --name SATLOOT-Free --icon docs/images/icon.png --add-data "world_catalog.tsv:." --collect-data tzdata --collect-data certifi satloot_free.py
```

Keep the generated executable separate from the add-on. When redistributing the application, include [LICENSE](../LICENSE) and the applicable third-party notices and licenses for your actual build. The published Windows archive includes these under `licenses`. Publish checksums for the final archives.
