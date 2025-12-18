$LogDir = "C:\Logs"
$LogFile = "$LogDir\CPU_Usage.txt"

if (!(Test-Path $LogDir)) {
    New-Item -ItemType Directory -Path $LogDir
}

while ($true) {
    $Time = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $CPU = Get-WmiObject Win32_Processor | Measure-Object -Property LoadPercentage -Average | Select-Object -ExpandProperty Average

    "$Time - CPU Usage: $CPU%" | Out-File -Append $LogFile
    Start-Sleep -Seconds 5
}
