<#
.SYNOPSIS
    Safe Windows 11 Tune-Up & Cleanup Toolkit.
.PARAMETER DryRun
    Shows what would be cleaned without deleting files or modifying memory.
#>
param(
    [switch]$DryRun
)

$ErrorActionPreference = 'SilentlyContinue'
$cBefore = [math]::Round((Get-PSDrive C).Free / 1GB, 2)
$osBefore = Get-CimInstance Win32_OperatingSystem
$ramBefore = [math]::Round($osBefore.FreePhysicalMemory / 1MB, 2)

Write-Host "=== Windows 11 Tune-Up & Cleanup Toolkit ===" -ForegroundColor Cyan
Write-Host "Before -> Free Disk: $cBefore GB | Free RAM: $ramBefore GB"

$targets = @(
    "$env:TEMP\*",
    "C:\Windows\Temp\*",
    "$env:LOCALAPPDATA\Microsoft\Edge\User Data\Default\Cache\*",
    "$env:LOCALAPPDATA\CrashDumps\*"
)

if ($DryRun) {
    Write-Host "[DryRun] Would clean:" -ForegroundColor Yellow
    $targets | ForEach-Object { Write-Host "  - $_" }
    Write-Host "[DryRun] Would empty Recycle Bin, flush DNS, run SSD ReTrim, and trim idle RAM."
    exit 0
}

foreach ($t in $targets) {
    Remove-Item $t -Recurse -Force -ErrorAction SilentlyContinue
}
Clear-RecycleBin -Force -ErrorAction SilentlyContinue
ipconfig /flushdns | Out-Null
Optimize-Volume -DriveLetter C -ReTrim -ErrorAction SilentlyContinue

Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public class MemTrim { [DllImport("psapi.dll")] public static extern bool EmptyWorkingSet(IntPtr hProcess); }'
Get-Process | ForEach-Object { try { [void][MemTrim]::EmptyWorkingSet($_.Handle) } catch {} }
Start-Sleep -Seconds 2

$cAfter = [math]::Round((Get-PSDrive C).Free / 1GB, 2)
$osAfter = Get-CimInstance Win32_OperatingSystem
$ramAfter = [math]::Round($osAfter.FreePhysicalMemory / 1MB, 2)
$def = Get-MpComputerStatus

Write-Host "After  -> Free Disk: $cAfter GB | Free RAM: $ramAfter GB" -ForegroundColor Green
Write-Host "Defender Real-Time Protection: $($def.RealTimeProtectionEnabled) | Signatures: $($def.AntivirusSignatureVersion)"
