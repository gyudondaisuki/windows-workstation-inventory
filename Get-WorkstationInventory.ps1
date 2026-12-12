<#
.SYNOPSIS
    Collects a small workstation inventory snapshot and writes it to a CSV file.

.DESCRIPTION
    Reads the OS build, device model, and system-drive capacity from the local
    machine (via CIM/WMI) and exports one row to a CSV file. Hostname and
    serial number are omitted unless -IncludeIdentifiers is specified.

.PARAMETER OutputPath
    Path of the CSV file to write. Defaults to .\inventory.csv in the current
    directory. An existing file is overwritten.

.PARAMETER IncludeIdentifiers
    Also include the computer name and hardware serial number. Off by default;
    only use this when your workflow allows storing those identifiers.

.EXAMPLE
    .\Get-WorkstationInventory.ps1

.EXAMPLE
    .\Get-WorkstationInventory.ps1 -OutputPath C:\Temp\inventory.csv

.NOTES
    Requires Windows PowerShell 5.1 or PowerShell 7.x on Windows.
    No elevation required (standard user).
#>
[CmdletBinding()]
param(
    [string]$OutputPath = ".\inventory.csv",
    [switch]$IncludeIdentifiers
)

$ErrorActionPreference = 'Stop'

$os     = Get-CimInstance -ClassName Win32_OperatingSystem
$cs     = Get-CimInstance -ClassName Win32_ComputerSystem
$disk   = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DeviceID='C:'"

$row = [PSCustomObject]@{
    OsBuild     = $os.BuildNumber
    Model       = $cs.Model
    TotalDiskGB = [math]::Round($disk.Size / 1GB, 2)
    FreeDiskGB  = [math]::Round($disk.FreeSpace / 1GB, 2)
}

if ($IncludeIdentifiers) {
    $bios = Get-CimInstance -ClassName Win32_BIOS
    $row | Add-Member -NotePropertyName ComputerName -NotePropertyValue $env:COMPUTERNAME
    $row | Add-Member -NotePropertyName SerialNumber -NotePropertyValue $bios.SerialNumber
}

$row | Export-Csv -Path $OutputPath -NoTypeInformation -Encoding UTF8

Write-Host "Inventory written to $OutputPath"
$row | Format-List
