$target = "TARGET_IP"
$start_port = 130
$end_port = 140

$start_port..$end_port | ForEach-Object {

    $port = $_

    $result = Test-NetConnection -ComputerName $target -Port $port -InformationLevel Quiet

    if ($result) {
        Write-Host "$port open."
    }
    else {
        Write-Host "....."
    }
}
