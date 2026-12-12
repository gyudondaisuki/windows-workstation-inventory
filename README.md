# Windows workstation inventory (PowerShell)

Collects a small workstation snapshot — OS build, device model, and system-drive (C:) total/free capacity — and writes it to a local CSV file.

- Hostname and serial number are **omitted by default**; pass `-IncludeIdentifiers` only when your workflow allows storing them.
- No elevation required (standard user). Works on Windows PowerShell 5.1 and PowerShell 7.x on Windows.
- Tested on Windows 11 Pro (OS build 26300) with Windows PowerShell 5.1.

## Usage

```powershell
# Default: .\inventory.csv in the current directory
.\Get-WorkstationInventory.ps1

# Custom output path
.\Get-WorkstationInventory.ps1 -OutputPath C:\Temp\inventory.csv

# Also include computer name and serial number (off by default)
.\Get-WorkstationInventory.ps1 -IncludeIdentifiers
```

Sample output (synthetic values):

```csv
"OsBuild","Model","TotalDiskGB","FreeDiskGB"
"26100","ExampleModel","500.00","45.20"
```

## License / source note

No license is claimed for this code. Adapted by Takuya W. from older samples found online long ago and edited to his preferences; the original authorship is not fully known. Shared here for reference — please respect the rights of the original authors and check before reusing or redistributing.

Also published at https://twata.netlify.app/resources/windows-workstation-inventory/
