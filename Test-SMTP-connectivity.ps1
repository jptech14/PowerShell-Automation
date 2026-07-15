# Test the Network Connection to smtp.office365.com on Port 587 and log the results to a file.
$LogFile = "C:\Temp\SMTPO365-Port587.log"

1..100 | ForEach-Object {

    $Result = Test-NetConnection smtp.office -Port 587 -WarningAction SilentlyContinue

    "{0}, {1}, {2}, {3}" -f `
        (Get-Date -Format "yyyy-MM-dd HH:mm:ss"),
        $Result.ComputerName,
        $Result.RemotePort,
        $Result.TcpTestSucceeded |
    Out-File $LogFile -Append

    Start-Sleep -Seconds 5
}
