# ESXi 8.0U3 Custom ISO with Realtek Driver

PowerCLI script to create a custom ESXi 8.0U3 ISO that includes the Realtek Network Driver Fling (supports RTL8111, RTL8125, RTL8126, RTL8127).

## Requirements
- PowerShell 7
- VMware PowerCLI
- Python 3.7.1 – 3.12 (with modules: `six`, `lxml`, `psutil`, `pyopenssl`)
- ESXi 8.0U3 offline depot ZIP
- Realtek driver ZIP (`VMware-Re-Driver_1.101.01-...zip`)

## Usage
1. Place the ESXi depot ZIP and Realtek driver ZIP in the same folder as the script (or update the paths inside the script).
2. Run the script in PowerShell 7:

```powershell
.\Create-ESXi-Realtek.ps1
```

The output ISO will be named `ESXi-8.0U3-24022510-Realtek.iso`.

## Notes
- Update the file paths at the top of the script if needed.
- This is for homelab / testing use. Realtek NICs are not officially supported by VMware.
