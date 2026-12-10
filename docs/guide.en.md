# SATLOOT Markets · Player guide

[Home](../README.md) · [Download 1.10.2](https://github.com/q3579338/SATLOOT-WoW/releases/tag/v1.10.2) · [中文教程](guide.zh-CN.md)

Use an in-game watchlist and local chat links without signing up for a service. Add the optional Windows companion to fetch prices for your selected symbols. Private replies are off on a fresh install. You can stop after step 3 for personal use.

## 01　Pick one client

Exit WoW completely. If upgrading, stop the companion and back up the existing add-on folders and `WTF`. The clean package replaces the quote cache. Preserve your saved variables to keep settings, watchlists and opt-outs.

- [WoW Forever 1.60.1](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-1.10.2-Forever.zip) · [Classic Era 1.15.9](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-1.10.2-ClassicEra.zip) · [Anniversary 2.5.6](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-1.10.2-Anniversary.zip)
- [Titan 3.80.2](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-1.10.2-Titan.zip) · [MoP Classic 5.5.4](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-1.10.2-MoPClassic.zip) · [Retail 12.1.7](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-1.10.2-Retail.zip)

These are interface targets. The archives have been checked offline. Live behavior may vary by branch and client restrictions. On the release page, choose the named ZIP under **Assets**. The automatically generated source archive omits the 96 generated modules.

![Which files should I download?](images/download-en.svg)

![The main add-on and all 96 data folders sit directly in AddOns](images/install-en.svg)

Extract all 97 folders directly into your client's `Interface\AddOns` folder. The example shows `_forever_`. Use your actual client folder. You should find `AddOns\WoWStockVoice\WoWStockVoice.toc` with no extra nesting. Enable SATLOOT and its data modules at character selection. Restart the entire game after adding new folders.

## 02　Fetch your first quotes

Download [SATLOOT Free 1.10.1 for Windows x64](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SATLOOT-Free-1.10.1-Windows-x64.zip). It works with the 1.10.2 add-on. The executable is unsigned. Check the ZIP against [SHA256SUMS.txt](https://github.com/q3579338/SATLOOT-WoW/releases/download/v1.10.2/SHA256SUMS.txt) or [run the source](build.md). In PowerShell, run the following in the download folder and compare the hash for the same file name.

```powershell
Get-FileHash .\SATLOOT-Free-1.10.1-Windows-x64.zip -Algorithm SHA256
```

Extract the companion **outside the game directory** and run `SATLOOT-Free.exe`. No administrator rights or SATLOOT credentials are required.

![English Windows companion showing an example directory, four symbols and the synchronization controls](images/companion-en.png)

1. Browse to the same `AddOns` folder as above. Start with a short list such as `300750 510300 NVDA QQQ`. Enter symbols separated by spaces. A market checkbox requests a whole group.
2. The arrow in each feed selector indicates fallback order for missing data. Click **Sync once**. Check the received count at the bottom. Partial results can leave some entries missing or stale.
3. For ongoing checks, click **Sync every 3 min** and minimize. Closing the window stops the job. No service or login task is installed. Next time, open the companion and start syncing again.

The companion only requests the symbols or groups you select in its own window. It does not read your in-game watchlist. Include any new symbols in both places and retain your previous selections when restarting synchronization.

## 03　Open your watchlist

- Type `/wst status` to check the version, snapshot, last read and module count. Try `/wst NVDA` for a local lookup. The quote timestamp may differ from the snapshot time.
- Open `/wst` and search by code or name. Verify the exchange, select **Watch**, then open your watchlist. Some names remain in their original language. Use `SH000001` for the Shanghai Composite and `SZ000001` for Ping An Bank. Use `$ARM` or `US:ARM` for ambiguous short tickers.
- Hover over the red orb to preview the list. Right-click it to pin or unpin. Shift-drag the window to move it. Use `/wst reset` to bring it back. Shift-click a local quote link in chat to add its symbol.

![Search by code and add a matching result to the watchlist](images/watchlist-en.svg)

## 04　Optional whispers

Use only with player consent and permission to share the data. Type `/wst chat`. The left column controls links only you see. The right column selects where to accept queries. Each response goes by whisper to the person who asked. Your own messages do not trigger replies.

![Local links and private reply controls are separate](images/whispers-en.svg)

1. Enable direct whispers with `/wst whisper on`. A friend can whisper `HELP` for examples, wait 12 seconds, then whisper a synced ticker such as `NVDA`. They need no add-on.
2. `/wst private on` enables guild, party and raid requests together. It leaves direct whispers unchanged. Use `/wst guild on`, `/wst party on` or `/wst raid on` separately. Replace `on` with `off` to disable a source. Numbered public channels only receive local links.
3. A player can whisper `STOP` to opt their character out of all four sources, including help. Whispering `START` reverses it. The preference survives ordinary UI reloads and upgrades if saved variables are preserved. The owner can use `/wst auto off` to stop all replies and clear the queue.

There is a 12-second global interval and a 60-second cooldown per player and instrument. The waiting queue holds three requests. Check the last result in `/wst chat`. If the client blocks a whisper, nothing is posted back to the channel. `/wst reply` prepares a draft to review before sending.

## More commands and troubleshooting

- `/wst help` opens the command list. `/wstock` and `/satloot` are aliases. `/wst lang` selects a language, `/wst lang enUS` selects English and `/wst lang auto` follows the client. Supported interfaces include Chinese (Simplified and Traditional), English, German, French, Spanish, Portuguese, Italian, Russian and Korean.
- `/wst add NVDA` and `/wst del NVDA` edit your list. `/wst us` opens the overseas directory. `/wst pin on` and `/wst pin off` control the floating view.
- A blank price can mean the helper has not synced that symbol, a feed has no data, or a module is unavailable. A successful write counts separately from an in-game read. After the first sync, securities are checked about every three minutes near regular sessions. Daily FX and Treasury observations change less often. Check the timestamp on the individual quote.
- Each UI session has 96 on-demand module loads. Multiple symbols share a load. A visible watchlist or a query can trigger a scheduled read. Combat may defer a read. `/wst refresh` attempts another local read and may use a slot. At `96/96`, reload the UI or log in again. An initial install requires a full game restart.
- `/wst az` shows ten fictional factions. `/wst sim` opens a local paper account with 100,000 simulated coins per character, no fees and a 0.2% spread. **The public companion supplies no faction prices.** Orders stay locked without a valid daily fixing. Previous prices expire at 08:00 Beijing time. No real orders or game gold transfers are possible. `/wst travel` changes auto-open preferences. Flight paths are enabled by default.
- For an upgrade or uninstall, exit WoW and stop the companion first. Back up your settings. Remove only the main add-on and its 96 sibling modules when uninstalling. Keep `WTF` if you want to restore preferences.

[Data & privacy](data.md) · [Build and test](build.md) · [Report an issue](https://github.com/q3579338/SATLOOT-WoW/issues). Please remove player names, chat logs and personal paths from reports.
