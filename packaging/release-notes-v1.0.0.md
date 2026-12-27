## Rokh رخ v1.0.0

Fork of Kestrel Launcher by praetor-git (MIT), rebranded and redesigned as Rokh.

### What's new

- Neo-brutalist UI across all 12 themes and components
- Rokh Dark / Rokh Light: neutral backgrounds, bright red primary (#FF3131)
- Muse-style icon rail sidebar, clean header, new Rokh logo/icon

### Download & install (Windows)

1. Download **`Rokh-Launcher-Setup-1.0.0.exe`** below and run it.
   It installs per-user (no admin prompt), adds a Start Menu shortcut,
   and includes an uninstaller. Desktop shortcut is optional.
2. Launch **Rokh Launcher** — no separate Python installation needed.
3. Optional: verify the download against `Rokh-Launcher-Setup-1.0.0.exe.sha256`.

**Requirements:** Windows 10/11 (64-bit) and the
[Microsoft Edge WebView2 Runtime](https://developer.microsoft.com/en-us/microsoft-edge/webview2/)
(pre-installed on Windows 11 and most Windows 10 systems).

> The installer is not code-signed yet, so Windows SmartScreen may show a
> warning on first run: choose **More info → Run anyway**.

User data is stored separately in `%LOCALAPPDATA%\Kestrel Launcher\data`
(internal folder name kept from upstream for compatibility), so updates
and uninstalls never delete your library, covers, or settings.

### Run from source

Windows 10/11 + Edge WebView2 + Python 3.10+. Download the source zip,
`pip install -r requirements.txt`, then run `Kestrel.pyw`
(or double-click `Launch Kestrel.bat`).

Credit: original Kestrel Launcher by praetor-git, MIT.
