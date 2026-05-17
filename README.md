Wireguard server-client configuration files for a VPN setup. Tested in a cloud environment and intended to be used
as a basic installation with client/server templates and security/autostart powershell scripts. 
This repo is only intended to provide simple documentation for future use when setting up a client-server 
connection and assumes that Wireguard has already been installed on the server as well as client machines, and that 
appropriate security settings (for instance inbound rules for AWS EC2 instances) have been implemented on the environment where the VPN will be installed. Please read through the scripts before exposing ports/enabling/disabling firewall rules


server.conf :

This file includes basic server configuration options to enable a secure connection to the WG server, check file contents 
for descriptions on all options, this file includes an [Interface] and [Peer] section in INI Format.

client.conf :

Same structure as server.conf, but to be used and configured on client device in order to establish a connection to the
Wireguard server 

**Note** the tunnel will need a name assigned to it, which will act as a network interface on your device, Default is usually used, which is wg0

autostart.ps1 :

Powershell script to run to enable wireguard to start automatically, please edit the script before use, as it needs the
"tunnel" variable to be set to your chosen tunnel name.

security.ps1 :

Best to read through this script before executing as administrator, only needed if you need your firewall configured as well as 
port forwarding enabled, to be run on your server. Make sure to edit the port that needs to be whitelisted according to the port
used in your configuration file

 

