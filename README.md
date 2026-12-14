# Windows 11 Tune-Up & Cleanup Toolkit

A lightweight, safe PowerShell toolkit for keeping Windows 11 laptops (especially 4 GB RAM / small-SSD systems) fast, clean, and up to date.

## Features
- **Safe Cache & Temp Cleanup**: Clears user temp, Windows temp, Microsoft Edge cache, crash dumps, and Recycle Bin.
- **Network & SSD Maintenance**: Flushes the DNS resolver cache and runs SSD `ReTrim` on `C:`.
- **Low-RAM Optimization**: Trims idle process working sets without closing open apps or browser tabs.
- **Health Report**: Displays free RAM, free disk space, Windows Defender status, and pending reboot state.
- **Dry-Run Mode**: Preview what will be cleaned before making any changes.

## Usage
Open PowerShell (Run as Administrator for full system cleanup):

```powershell
# Preview cleanup targets without deleting anything
.\tuneup.ps1 -DryRun

# Run full tune-up and cleanup
.\tuneup.ps1
```

## License
MIT
