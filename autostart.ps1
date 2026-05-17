$tunnel = "WireGuardTunnel$wg0"   # change $wg to tunnel name

Start-Service -Name $tunnel
Set-Service  -Name $tunnel -StartupType Automatic

Get-Service  -Name $tunnel | Select-Object Name, Status, StartType

