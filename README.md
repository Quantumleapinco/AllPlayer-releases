# AllPlayer

A lightweight media player for Windows. This repository holds only the released installers.

## Install

In PowerShell:

```powershell
irm https://raw.githubusercontent.com/Quantumleapinco/AllPlayer-releases/main/install.ps1 | iex
```

Or download `AllPlayer-Setup.exe` from [Releases](https://github.com/Quantumleapinco/AllPlayer-releases/releases/latest) and run it.
It installs for the current user only (no administrator rights). The installer is not code-signed, so Windows
SmartScreen may warn about it.

Uninstall from Windows Settings > Apps. Your settings and playlists are kept.

## Licences

AllPlayer is free to use. It bundles mpv (GPL) and other software: see [THIRD-PARTY.md](THIRD-PARTY.md).
