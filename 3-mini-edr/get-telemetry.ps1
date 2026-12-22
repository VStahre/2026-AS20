# get-telemetry.ps1 - Hamtar Windows Defender-handelser (Event ID 1116/1117)

$events = Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-Windows Defender/Operational'
    Id      = 1116, 1117
} -MaxEvents 4 -ErrorAction SilentlyContinue

if ($events) {
    foreach ($e in $events) {
        Write-Host "----------------------------------------"
        Write-Host "Tid:         $($e.TimeCreated)"
        Write-Host "Handelse-ID: $($e.Id)"
        Write-Host "Meddelande:  $($e.Message)"
    }
} else {
    Write-Host "Inga Defender-handelser (1116/1117) hittades."
}