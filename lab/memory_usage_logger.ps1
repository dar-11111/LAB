$LogDir = "C:\Logs"
$LogFile = "$LogDir\Memory_Usage.txt"

# Create directory if missing
if (!(Test-Path $LogDir)) {
    New-Item -ItemType Directory -Path $LogDir
}

while ($true) {
    $Time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $OS = Get-CimInstance Win32_OperatingSystem
    $TotalMem = [math]::Round($OS.TotalVisibleMemorySize / 1MB, 2)
    $FreeMem = [math]::Round($OS.FreePhysicalMemory / 1MB, 2)
    $UsedMem = $TotalMem - $FreeMem

    "$Time - Used Memory: $UsedMem GB" | Out-File -Append $LogFile

    Start-Sleep -Seconds 5
}
