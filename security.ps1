Set-NetIPInterface -Forwarding Enabled

New-NetFirewallRule -DisplayName "WireGuard VPN" `
    -Direction Inbound `
    -Protocol UDP `
    -LocalPort 51820 `
    -Action Allow
