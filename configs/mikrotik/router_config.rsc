
# System ID: fO9Sx72iUiL
# Date: 2026-06-29
/system identity
set name=MT-Lab-Router
# 1. Interfaces
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] arp=proxy-arp disable-running-check=no

/interface l2tp-server server
set authentication=mschap2 default-profile=vpn-profile enabled=yes use-ipsec=yes

# 2. IP Addressing
/ip address
add address=192.168.10.1/24 interface=ether2 network=192.168.10.0

# 3. DHCP Server
/ip dhcp-server
add address-pool=dhcp_pool0 interface=ether2 name=dhcp1
/ip dhcp-server network
add address=192.168.10.0/24 dns-server=192.168.10.1,8.8.8.8 gateway=192.168.10.1

# 4. --- VPN Configuration ---
/ip ipsec profile
add name=vpn-profile hash-algorithm=sha256 encryption-algorithm=aes-256 dh-group=modp2048

/ip ipsec peer
add name=vpn-peer profile=vpn-profile exchange-mode=ike2

/ip ipsec identity
add peer=vpn-peer secret="<YOUR_IPSEC_PRE_SHARED_KEY>" 

/ppp secret
add name="vpn_user" password="<YOUR_VPN_USER_PASSWORD>" service=l2tp profile=vpn-profile

# 5. Firewall & NAT
/ip firewall filter
add action=accept chain=forward
add action=accept chain=input comment="Allow L2TP/IPsec" dst-port=500,1701,4500 protocol=udp
add action=accept chain=input comment="Allow IPsec ESP" protocol=ipsec-esp

/ip firewall mangle
add action=change-ttl chain=postrouting new-ttl=set:64 out-interface=ether1
add action=change-mss chain=forward new-mss=clamp-to-pmtu protocol=tcp tcp-flags=syn

/ip firewall nat
add action=masquerade chain=srcnat
add action=masquerade chain=srcnat src-address=192.168.10.200-192.168.10.210
/ip service
set telnet disabled=yes
set ftp disabled=yes
set www disabled=yes
set api disabled=yes
set api-ssl disabled=yes