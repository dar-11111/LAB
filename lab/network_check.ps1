$Servers = Get-Content "servers.txt"
$LogFile = "network_check_ps.log"

foreach ($Server in $Servers) {
    if (Test-Connection $Server -Count 2 -Quiet) {
        "$(Get-Date) - $Server ONLINE" | Out-File -Append $LogFile
    } else {
        "$(Get-Date) - $Server OFFLINE" | Out-File -Append $LogFile
    }
}

Write-Output "Network check completed."
