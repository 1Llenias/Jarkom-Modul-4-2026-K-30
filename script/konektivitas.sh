# ===== Router Cyberia =====
# eth0 = uplink ke NAT1 (DHCP), eth1 = Wired, eth2 = Switch4 (JJ & MyuMyu)
auto eth0
iface eth0 inet dhcp
    post-up iptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE

auto eth1
iface eth1 inet static
    address 192.226.16.57
    netmask 255.255.255.252

auto eth2
iface eth2 inet static
    address 192.226.14.1
    netmask 255.255.255.128

    up ip route replace 192.226.0.0/22 via 192.226.16.58
    up ip route replace 192.226.10.0/23 via 192.226.16.58
    up ip route replace 192.226.12.0/24 via 192.226.16.58
    up ip route replace 192.226.13.0/24 via 192.226.16.58
    up ip route replace 192.226.14.128/25 via 192.226.16.58
    up ip route replace 192.226.15.0/26 via 192.226.16.58
    up ip route replace 192.226.15.128/26 via 192.226.16.58
    up ip route replace 192.226.15.192/26 via 192.226.16.58
    up ip route replace 192.226.15.64/26 via 192.226.16.58
    up ip route replace 192.226.16.0/27 via 192.226.16.58
    up ip route replace 192.226.16.32/29 via 192.226.16.58
    up ip route replace 192.226.16.40/29 via 192.226.16.58
    up ip route replace 192.226.16.48/29 via 192.226.16.58
    up ip route replace 192.226.16.60/30 via 192.226.16.58
    up ip route replace 192.226.16.64/30 via 192.226.16.58
    up ip route replace 192.226.16.68/30 via 192.226.16.58
    up ip route replace 192.226.16.72/30 via 192.226.16.58
    up ip route replace 192.226.16.76/30 via 192.226.16.58
    up ip route replace 192.226.16.80/30 via 192.226.16.58
    up ip route replace 192.226.16.84/30 via 192.226.16.58
    up ip route replace 192.226.16.88/30 via 192.226.16.58
    up ip route replace 192.226.4.0/22 via 192.226.16.58
    up ip route replace 192.226.8.0/23 via 192.226.16.58
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up iptables -A FORWARD -i eth0 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth0 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth1 -j ACCEPT

# ===== Router Wired =====
auto eth0
iface eth0 inet static
    address 192.226.16.58
    netmask 255.255.255.252

auto eth1
iface eth1 inet static
    address 192.226.16.33
    netmask 255.255.255.248

auto eth2
iface eth2 inet static
    address 192.226.16.89
    netmask 255.255.255.252

auto eth3
iface eth3 inet static
    address 192.226.16.65
    netmask 255.255.255.252

    up ip route replace default via 192.226.16.57
    up ip route replace 192.226.0.0/22 via 192.226.16.34
    up ip route replace 192.226.10.0/23 via 192.226.16.66
    up ip route replace 192.226.12.0/24 via 192.226.16.90
    up ip route replace 192.226.13.0/24 via 192.226.16.90
    up ip route replace 192.226.14.0/25 via 192.226.16.57
    up ip route replace 192.226.14.128/25 via 192.226.16.66
    up ip route replace 192.226.15.0/26 via 192.226.16.66
    up ip route replace 192.226.15.128/26 via 192.226.16.66
    up ip route replace 192.226.15.192/26 via 192.226.16.35
    up ip route replace 192.226.15.64/26 via 192.226.16.90
    up ip route replace 192.226.16.0/27 via 192.226.16.66
    up ip route replace 192.226.16.40/29 via 192.226.16.36
    up ip route replace 192.226.16.48/29 via 192.226.16.66
    up ip route replace 192.226.16.60/30 via 192.226.16.36
    up ip route replace 192.226.16.68/30 via 192.226.16.66
    up ip route replace 192.226.16.72/30 via 192.226.16.66
    up ip route replace 192.226.16.76/30 via 192.226.16.66
    up ip route replace 192.226.16.80/30 via 192.226.16.66
    up ip route replace 192.226.16.84/30 via 192.226.16.66
    up ip route replace 192.226.4.0/22 via 192.226.16.36
    up ip route replace 192.226.8.0/23 via 192.226.16.35
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up iptables -A FORWARD -i eth0 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth0 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth0 -o eth3 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth3 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth3 -j ACCEPT
    post-up iptables -A FORWARD -i eth3 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth3 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth3 -o eth2 -j ACCEPT

# ===== Router Psyche =====
auto eth0
iface eth0 inet static
    address 192.226.16.34
    netmask 255.255.255.248

auto eth1
iface eth1 inet static
    address 192.226.0.1
    netmask 255.255.252.0

    up ip route replace default via 192.226.16.33
    up ip route replace 192.226.10.0/23 via 192.226.16.33
    up ip route replace 192.226.12.0/24 via 192.226.16.33
    up ip route replace 192.226.13.0/24 via 192.226.16.33
    up ip route replace 192.226.14.0/25 via 192.226.16.33
    up ip route replace 192.226.14.128/25 via 192.226.16.33
    up ip route replace 192.226.15.0/26 via 192.226.16.33
    up ip route replace 192.226.15.128/26 via 192.226.16.33
    up ip route replace 192.226.15.192/26 via 192.226.16.35
    up ip route replace 192.226.15.64/26 via 192.226.16.33
    up ip route replace 192.226.16.0/27 via 192.226.16.33
    up ip route replace 192.226.16.40/29 via 192.226.16.36
    up ip route replace 192.226.16.48/29 via 192.226.16.33
    up ip route replace 192.226.16.56/30 via 192.226.16.33
    up ip route replace 192.226.16.60/30 via 192.226.16.36
    up ip route replace 192.226.16.64/30 via 192.226.16.33
    up ip route replace 192.226.16.68/30 via 192.226.16.33
    up ip route replace 192.226.16.72/30 via 192.226.16.33
    up ip route replace 192.226.16.76/30 via 192.226.16.33
    up ip route replace 192.226.16.80/30 via 192.226.16.33
    up ip route replace 192.226.16.84/30 via 192.226.16.33
    up ip route replace 192.226.16.88/30 via 192.226.16.33
    up ip route replace 192.226.4.0/22 via 192.226.16.36
    up ip route replace 192.226.8.0/23 via 192.226.16.35
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up iptables -A FORWARD -i eth0 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT

# ===== Router Copland =====
auto eth0
iface eth0 inet static
    address 192.226.16.35
    netmask 255.255.255.248

auto eth1
iface eth1 inet static
    address 192.226.15.193
    netmask 255.255.255.192

auto eth2
iface eth2 inet static
    address 192.226.8.1
    netmask 255.255.254.0

    up ip route replace default via 192.226.16.33
    up ip route replace 192.226.0.0/22 via 192.226.16.34
    up ip route replace 192.226.10.0/23 via 192.226.16.33
    up ip route replace 192.226.12.0/24 via 192.226.16.33
    up ip route replace 192.226.13.0/24 via 192.226.16.33
    up ip route replace 192.226.14.0/25 via 192.226.16.33
    up ip route replace 192.226.14.128/25 via 192.226.16.33
    up ip route replace 192.226.15.0/26 via 192.226.16.33
    up ip route replace 192.226.15.128/26 via 192.226.16.33
    up ip route replace 192.226.15.64/26 via 192.226.16.33
    up ip route replace 192.226.16.0/27 via 192.226.16.33
    up ip route replace 192.226.16.40/29 via 192.226.16.36
    up ip route replace 192.226.16.48/29 via 192.226.16.33
    up ip route replace 192.226.16.56/30 via 192.226.16.33
    up ip route replace 192.226.16.60/30 via 192.226.16.36
    up ip route replace 192.226.16.64/30 via 192.226.16.33
    up ip route replace 192.226.16.68/30 via 192.226.16.33
    up ip route replace 192.226.16.72/30 via 192.226.16.33
    up ip route replace 192.226.16.76/30 via 192.226.16.33
    up ip route replace 192.226.16.80/30 via 192.226.16.33
    up ip route replace 192.226.16.84/30 via 192.226.16.33
    up ip route replace 192.226.16.88/30 via 192.226.16.33
    up ip route replace 192.226.4.0/22 via 192.226.16.36
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up iptables -A FORWARD -i eth0 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth0 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth1 -j ACCEPT



# ===== Router Schumann =====
auto eth0
iface eth0 inet static
    address 192.226.16.36
    netmask 255.255.255.248

auto eth1
iface eth1 inet static
    address 192.226.16.41
    netmask 255.255.255.248

auto eth2
iface eth2 inet static
    address 192.226.16.61
    netmask 255.255.255.252

    up ip route replace default via 192.226.16.33
    up ip route replace 192.226.0.0/22 via 192.226.16.34
    up ip route replace 192.226.10.0/23 via 192.226.16.33
    up ip route replace 192.226.12.0/24 via 192.226.16.33
    up ip route replace 192.226.13.0/24 via 192.226.16.33
    up ip route replace 192.226.14.0/25 via 192.226.16.33
    up ip route replace 192.226.14.128/25 via 192.226.16.33
    up ip route replace 192.226.15.0/26 via 192.226.16.33
    up ip route replace 192.226.15.128/26 via 192.226.16.33
    up ip route replace 192.226.15.192/26 via 192.226.16.35
    up ip route replace 192.226.15.64/26 via 192.226.16.33
    up ip route replace 192.226.16.0/27 via 192.226.16.33
    up ip route replace 192.226.16.48/29 via 192.226.16.33
    up ip route replace 192.226.16.56/30 via 192.226.16.33
    up ip route replace 192.226.16.64/30 via 192.226.16.33
    up ip route replace 192.226.16.68/30 via 192.226.16.33
    up ip route replace 192.226.16.72/30 via 192.226.16.33
    up ip route replace 192.226.16.76/30 via 192.226.16.33
    up ip route replace 192.226.16.80/30 via 192.226.16.33
    up ip route replace 192.226.16.84/30 via 192.226.16.33
    up ip route replace 192.226.16.88/30 via 192.226.16.33
    up ip route replace 192.226.4.0/22 via 192.226.16.62
    up ip route replace 192.226.8.0/23 via 192.226.16.35
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up iptables -A FORWARD -i eth0 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth0 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth1 -j ACCEPT



# ===== Router Accela =====
auto eth0
iface eth0 inet static
    address 192.226.16.62
    netmask 255.255.255.252

auto eth1
iface eth1 inet static
    address 192.226.4.1
    netmask 255.255.252.0

    up ip route replace default via 192.226.16.61
    up ip route replace 192.226.0.0/22 via 192.226.16.61
    up ip route replace 192.226.10.0/23 via 192.226.16.61
    up ip route replace 192.226.12.0/24 via 192.226.16.61
    up ip route replace 192.226.13.0/24 via 192.226.16.61
    up ip route replace 192.226.14.0/25 via 192.226.16.61
    up ip route replace 192.226.14.128/25 via 192.226.16.61
    up ip route replace 192.226.15.0/26 via 192.226.16.61
    up ip route replace 192.226.15.128/26 via 192.226.16.61
    up ip route replace 192.226.15.192/26 via 192.226.16.61
    up ip route replace 192.226.15.64/26 via 192.226.16.61
    up ip route replace 192.226.16.0/27 via 192.226.16.61
    up ip route replace 192.226.16.32/29 via 192.226.16.61
    up ip route replace 192.226.16.40/29 via 192.226.16.61
    up ip route replace 192.226.16.48/29 via 192.226.16.61
    up ip route replace 192.226.16.56/30 via 192.226.16.61
    up ip route replace 192.226.16.64/30 via 192.226.16.61
    up ip route replace 192.226.16.68/30 via 192.226.16.61
    up ip route replace 192.226.16.72/30 via 192.226.16.61
    up ip route replace 192.226.16.76/30 via 192.226.16.61
    up ip route replace 192.226.16.80/30 via 192.226.16.61
    up ip route replace 192.226.16.84/30 via 192.226.16.61
    up ip route replace 192.226.16.88/30 via 192.226.16.61
    up ip route replace 192.226.8.0/23 via 192.226.16.61
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up iptables -A FORWARD -i eth0 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT



# ===== Router Tachibana =====
auto eth0
iface eth0 inet static
    address 192.226.16.66
    netmask 255.255.255.252

auto eth1
iface eth1 inet static
    address 192.226.10.1
    netmask 255.255.254.0

auto eth2
iface eth2 inet static
    address 192.226.16.69
    netmask 255.255.255.252

    up ip route replace default via 192.226.16.65
    up ip route replace 192.226.0.0/22 via 192.226.16.65
    up ip route replace 192.226.12.0/24 via 192.226.16.65
    up ip route replace 192.226.13.0/24 via 192.226.16.65
    up ip route replace 192.226.14.0/25 via 192.226.16.65
    up ip route replace 192.226.14.128/25 via 192.226.16.70
    up ip route replace 192.226.15.0/26 via 192.226.16.70
    up ip route replace 192.226.15.128/26 via 192.226.16.70
    up ip route replace 192.226.15.192/26 via 192.226.16.65
    up ip route replace 192.226.15.64/26 via 192.226.16.65
    up ip route replace 192.226.16.0/27 via 192.226.16.70
    up ip route replace 192.226.16.32/29 via 192.226.16.65
    up ip route replace 192.226.16.40/29 via 192.226.16.65
    up ip route replace 192.226.16.48/29 via 192.226.16.70
    up ip route replace 192.226.16.56/30 via 192.226.16.65
    up ip route replace 192.226.16.60/30 via 192.226.16.65
    up ip route replace 192.226.16.72/30 via 192.226.16.70
    up ip route replace 192.226.16.76/30 via 192.226.16.70
    up ip route replace 192.226.16.80/30 via 192.226.16.70
    up ip route replace 192.226.16.84/30 via 192.226.16.70
    up ip route replace 192.226.16.88/30 via 192.226.16.65
    up ip route replace 192.226.4.0/22 via 192.226.16.65
    up ip route replace 192.226.8.0/23 via 192.226.16.65
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up iptables -A FORWARD -i eth0 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth0 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth1 -j ACCEPT



# ===== Router Deus =====
auto eth0
iface eth0 inet static
    address 192.226.16.70
    netmask 255.255.255.252

auto eth1
iface eth1 inet static
    address 192.226.14.129
    netmask 255.255.255.128

auto eth2
iface eth2 inet static
    address 192.226.16.73
    netmask 255.255.255.252

    up ip route replace default via 192.226.16.69
    up ip route replace 192.226.0.0/22 via 192.226.16.69
    up ip route replace 192.226.10.0/23 via 192.226.16.69
    up ip route replace 192.226.12.0/24 via 192.226.16.69
    up ip route replace 192.226.13.0/24 via 192.226.16.69
    up ip route replace 192.226.14.0/25 via 192.226.16.69
    up ip route replace 192.226.15.0/26 via 192.226.16.74
    up ip route replace 192.226.15.128/26 via 192.226.16.74
    up ip route replace 192.226.15.192/26 via 192.226.16.69
    up ip route replace 192.226.15.64/26 via 192.226.16.69
    up ip route replace 192.226.16.0/27 via 192.226.16.74
    up ip route replace 192.226.16.32/29 via 192.226.16.69
    up ip route replace 192.226.16.40/29 via 192.226.16.69
    up ip route replace 192.226.16.48/29 via 192.226.16.74
    up ip route replace 192.226.16.56/30 via 192.226.16.69
    up ip route replace 192.226.16.60/30 via 192.226.16.69
    up ip route replace 192.226.16.64/30 via 192.226.16.69
    up ip route replace 192.226.16.76/30 via 192.226.16.74
    up ip route replace 192.226.16.80/30 via 192.226.16.74
    up ip route replace 192.226.16.84/30 via 192.226.16.74
    up ip route replace 192.226.16.88/30 via 192.226.16.69
    up ip route replace 192.226.4.0/22 via 192.226.16.69
    up ip route replace 192.226.8.0/23 via 192.226.16.69
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up iptables -A FORWARD -i eth0 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth0 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth1 -j ACCEPT



# ===== Router Protocol7 =====
auto eth0
iface eth0 inet static
    address 192.226.16.74
    netmask 255.255.255.252

auto eth1
iface eth1 inet static
    address 192.226.15.129
    netmask 255.255.255.192

auto eth2
iface eth2 inet static
    address 192.226.16.77
    netmask 255.255.255.252

    up ip route replace default via 192.226.16.73
    up ip route replace 192.226.0.0/22 via 192.226.16.73
    up ip route replace 192.226.10.0/23 via 192.226.16.73
    up ip route replace 192.226.12.0/24 via 192.226.16.73
    up ip route replace 192.226.13.0/24 via 192.226.16.73
    up ip route replace 192.226.14.0/25 via 192.226.16.73
    up ip route replace 192.226.14.128/25 via 192.226.16.73
    up ip route replace 192.226.15.0/26 via 192.226.16.78
    up ip route replace 192.226.15.192/26 via 192.226.16.73
    up ip route replace 192.226.15.64/26 via 192.226.16.73
    up ip route replace 192.226.16.0/27 via 192.226.16.78
    up ip route replace 192.226.16.32/29 via 192.226.16.73
    up ip route replace 192.226.16.40/29 via 192.226.16.73
    up ip route replace 192.226.16.48/29 via 192.226.16.78
    up ip route replace 192.226.16.56/30 via 192.226.16.73
    up ip route replace 192.226.16.60/30 via 192.226.16.73
    up ip route replace 192.226.16.64/30 via 192.226.16.73
    up ip route replace 192.226.16.68/30 via 192.226.16.73
    up ip route replace 192.226.16.80/30 via 192.226.16.78
    up ip route replace 192.226.16.84/30 via 192.226.16.78
    up ip route replace 192.226.16.88/30 via 192.226.16.73
    up ip route replace 192.226.4.0/22 via 192.226.16.73
    up ip route replace 192.226.8.0/23 via 192.226.16.73
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up iptables -A FORWARD -i eth0 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth0 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth1 -j ACCEPT



# ===== Router Knights =====
auto eth0
iface eth0 inet static
    address 192.226.16.78
    netmask 255.255.255.252

auto eth1
iface eth1 inet static
    address 192.226.16.81
    netmask 255.255.255.252

auto eth2
iface eth2 inet static
    address 192.226.16.49
    netmask 255.255.255.248

    up ip route replace default via 192.226.16.77
    up ip route replace 192.226.0.0/22 via 192.226.16.77
    up ip route replace 192.226.10.0/23 via 192.226.16.77
    up ip route replace 192.226.12.0/24 via 192.226.16.77
    up ip route replace 192.226.13.0/24 via 192.226.16.77
    up ip route replace 192.226.14.0/25 via 192.226.16.77
    up ip route replace 192.226.14.128/25 via 192.226.16.77
    up ip route replace 192.226.15.0/26 via 192.226.16.82
    up ip route replace 192.226.15.128/26 via 192.226.16.77
    up ip route replace 192.226.15.192/26 via 192.226.16.77
    up ip route replace 192.226.15.64/26 via 192.226.16.77
    up ip route replace 192.226.16.0/27 via 192.226.16.82
    up ip route replace 192.226.16.32/29 via 192.226.16.77
    up ip route replace 192.226.16.40/29 via 192.226.16.77
    up ip route replace 192.226.16.56/30 via 192.226.16.77
    up ip route replace 192.226.16.60/30 via 192.226.16.77
    up ip route replace 192.226.16.64/30 via 192.226.16.77
    up ip route replace 192.226.16.68/30 via 192.226.16.77
    up ip route replace 192.226.16.72/30 via 192.226.16.77
    up ip route replace 192.226.16.84/30 via 192.226.16.82
    up ip route replace 192.226.16.88/30 via 192.226.16.77
    up ip route replace 192.226.4.0/22 via 192.226.16.77
    up ip route replace 192.226.8.0/23 via 192.226.16.77
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up iptables -A FORWARD -i eth0 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth0 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth1 -j ACCEPT



# ===== Router Phantoma =====
auto eth0
iface eth0 inet static
    address 192.226.16.82
    netmask 255.255.255.252

auto eth1
iface eth1 inet static
    address 192.226.16.1
    netmask 255.255.255.224

auto eth2
iface eth2 inet static
    address 192.226.16.85
    netmask 255.255.255.252

    up ip route replace default via 192.226.16.81
    up ip route replace 192.226.0.0/22 via 192.226.16.81
    up ip route replace 192.226.10.0/23 via 192.226.16.81
    up ip route replace 192.226.12.0/24 via 192.226.16.81
    up ip route replace 192.226.13.0/24 via 192.226.16.81
    up ip route replace 192.226.14.0/25 via 192.226.16.81
    up ip route replace 192.226.14.128/25 via 192.226.16.81
    up ip route replace 192.226.15.0/26 via 192.226.16.86
    up ip route replace 192.226.15.128/26 via 192.226.16.81
    up ip route replace 192.226.15.192/26 via 192.226.16.81
    up ip route replace 192.226.15.64/26 via 192.226.16.81
    up ip route replace 192.226.16.32/29 via 192.226.16.81
    up ip route replace 192.226.16.40/29 via 192.226.16.81
    up ip route replace 192.226.16.48/29 via 192.226.16.81
    up ip route replace 192.226.16.56/30 via 192.226.16.81
    up ip route replace 192.226.16.60/30 via 192.226.16.81
    up ip route replace 192.226.16.64/30 via 192.226.16.81
    up ip route replace 192.226.16.68/30 via 192.226.16.81
    up ip route replace 192.226.16.72/30 via 192.226.16.81
    up ip route replace 192.226.16.76/30 via 192.226.16.81
    up ip route replace 192.226.16.88/30 via 192.226.16.81
    up ip route replace 192.226.4.0/22 via 192.226.16.81
    up ip route replace 192.226.8.0/23 via 192.226.16.81
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up iptables -A FORWARD -i eth0 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth0 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth1 -j ACCEPT



# ===== Router Shibuya =====
auto eth0
iface eth0 inet static
    address 192.226.16.86
    netmask 255.255.255.252

auto eth1
iface eth1 inet static
    address 192.226.15.1
    netmask 255.255.255.192

    up ip route replace default via 192.226.16.85
    up ip route replace 192.226.0.0/22 via 192.226.16.85
    up ip route replace 192.226.10.0/23 via 192.226.16.85
    up ip route replace 192.226.12.0/24 via 192.226.16.85
    up ip route replace 192.226.13.0/24 via 192.226.16.85
    up ip route replace 192.226.14.0/25 via 192.226.16.85
    up ip route replace 192.226.14.128/25 via 192.226.16.85
    up ip route replace 192.226.15.128/26 via 192.226.16.85
    up ip route replace 192.226.15.192/26 via 192.226.16.85
    up ip route replace 192.226.15.64/26 via 192.226.16.85
    up ip route replace 192.226.16.0/27 via 192.226.16.85
    up ip route replace 192.226.16.32/29 via 192.226.16.85
    up ip route replace 192.226.16.40/29 via 192.226.16.85
    up ip route replace 192.226.16.48/29 via 192.226.16.85
    up ip route replace 192.226.16.56/30 via 192.226.16.85
    up ip route replace 192.226.16.60/30 via 192.226.16.85
    up ip route replace 192.226.16.64/30 via 192.226.16.85
    up ip route replace 192.226.16.68/30 via 192.226.16.85
    up ip route replace 192.226.16.72/30 via 192.226.16.85
    up ip route replace 192.226.16.76/30 via 192.226.16.85
    up ip route replace 192.226.16.80/30 via 192.226.16.85
    up ip route replace 192.226.16.88/30 via 192.226.16.85
    up ip route replace 192.226.4.0/22 via 192.226.16.85
    up ip route replace 192.226.8.0/23 via 192.226.16.85
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up iptables -A FORWARD -i eth0 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT



# ===== Router Navi =====
auto eth0
iface eth0 inet static
    address 192.226.16.90
    netmask 255.255.255.252

auto eth1
iface eth1 inet static
    address 192.226.12.1
    netmask 255.255.255.0

auto eth2
iface eth2 inet static
    address 192.226.15.65
    netmask 255.255.255.192

auto eth3
iface eth3 inet static
    address 192.226.13.1
    netmask 255.255.255.0

    up ip route replace default via 192.226.16.89
    up ip route replace 192.226.0.0/22 via 192.226.16.89
    up ip route replace 192.226.10.0/23 via 192.226.16.89
    up ip route replace 192.226.14.0/25 via 192.226.16.89
    up ip route replace 192.226.14.128/25 via 192.226.16.89
    up ip route replace 192.226.15.0/26 via 192.226.16.89
    up ip route replace 192.226.15.128/26 via 192.226.16.89
    up ip route replace 192.226.15.192/26 via 192.226.16.89
    up ip route replace 192.226.16.0/27 via 192.226.16.89
    up ip route replace 192.226.16.32/29 via 192.226.16.89
    up ip route replace 192.226.16.40/29 via 192.226.16.89
    up ip route replace 192.226.16.48/29 via 192.226.16.89
    up ip route replace 192.226.16.56/30 via 192.226.16.89
    up ip route replace 192.226.16.60/30 via 192.226.16.89
    up ip route replace 192.226.16.64/30 via 192.226.16.89
    up ip route replace 192.226.16.68/30 via 192.226.16.89
    up ip route replace 192.226.16.72/30 via 192.226.16.89
    up ip route replace 192.226.16.76/30 via 192.226.16.89
    up ip route replace 192.226.16.80/30 via 192.226.16.89
    up ip route replace 192.226.16.84/30 via 192.226.16.89
    up ip route replace 192.226.4.0/22 via 192.226.16.89
    up ip route replace 192.226.8.0/23 via 192.226.16.89
    post-up sysctl -w net.ipv4.ip_forward=1
    post-up iptables -A FORWARD -i eth0 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth0 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth0 -o eth3 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth2 -j ACCEPT
    post-up iptables -A FORWARD -i eth1 -o eth3 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth2 -o eth3 -j ACCEPT
    post-up iptables -A FORWARD -i eth3 -o eth0 -j ACCEPT
    post-up iptables -A FORWARD -i eth3 -o eth1 -j ACCEPT
    post-up iptables -A FORWARD -i eth3 -o eth2 -j ACCEPT



# ===== End device JJ (Switch4) =====
auto eth0
iface eth0 inet static
    address 192.226.14.96
    netmask 255.255.255.128
    gateway 192.226.14.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device MyuMyu (Switch4) =====
auto eth0
iface eth0 inet static
    address 192.226.14.126
    netmask 255.255.255.128
    gateway 192.226.14.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Karl (Switch1) =====
auto eth0
iface eth0 inet static
    address 192.226.2.189
    netmask 255.255.252.0
    gateway 192.226.0.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Lin (Switch1) =====
auto eth0
iface eth0 inet static
    address 192.226.3.113
    netmask 255.255.252.0
    gateway 192.226.0.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Juri (LAN-Copland-Juri) =====
auto eth0
iface eth0 inet static
    address 192.226.15.224
    netmask 255.255.255.192
    gateway 192.226.15.193

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Masayuki (Switch8) =====
auto eth0
iface eth0 inet static
    address 192.226.9.45
    netmask 255.255.254.0
    gateway 192.226.8.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Akashic (LAN-Schumann-Akashic) =====
auto eth0
iface eth0 inet static
    address 192.226.16.44
    netmask 255.255.255.248
    gateway 192.226.16.41

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Omniprescence (Switch3) =====
auto eth0
iface eth0 inet static
    address 192.226.5.255
    netmask 255.255.252.0
    gateway 192.226.4.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Denpa (Switch3) =====
auto eth0
iface eth0 inet static
    address 192.226.6.2
    netmask 255.255.252.0
    gateway 192.226.4.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Collective (Switch9) =====
auto eth0
iface eth0 inet static
    address 192.226.11.5
    netmask 255.255.254.0
    gateway 192.226.10.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Ghost (Switch9) =====
auto eth0
iface eth0 inet static
    address 192.226.11.11
    netmask 255.255.254.0
    gateway 192.226.10.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Lilith (Switch10) =====
auto eth0
iface eth0 inet static
    address 192.226.14.206
    netmask 255.255.255.128
    gateway 192.226.14.129

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Specter (Switch10) =====
auto eth0
iface eth0 inet static
    address 192.226.14.227
    netmask 255.255.255.128
    gateway 192.226.14.129

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Chisa (Switch11) =====
auto eth0
iface eth0 inet static
    address 192.226.15.152
    netmask 255.255.255.192
    gateway 192.226.15.129

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Hodgeson (Switch11) =====
auto eth0
iface eth0 inet static
    address 192.226.15.161
    netmask 255.255.255.192
    gateway 192.226.15.129

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Eri (LAN-Knights-Eri) =====
auto eth0
iface eth0 inet static
    address 192.226.16.51
    netmask 255.255.255.248
    gateway 192.226.16.49

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Semi (Switch12) =====
auto eth0
iface eth0 inet static
    address 192.226.16.15
    netmask 255.255.255.224
    gateway 192.226.16.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Lain (Switch14) =====
auto eth0
iface eth0 inet static
    address 192.226.15.58
    netmask 255.255.255.192
    gateway 192.226.15.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Mika (Switch14) =====
auto eth0
iface eth0 inet static
    address 192.226.15.62
    netmask 255.255.255.192
    gateway 192.226.15.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Alice (Switch5) =====
auto eth0
iface eth0 inet static
    address 192.226.12.209
    netmask 255.255.255.0
    gateway 192.226.12.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Reika (Switch5) =====
auto eth0
iface eth0 inet static
    address 192.226.12.254
    netmask 255.255.255.0
    gateway 192.226.12.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Taro (Switch6) =====
auto eth0
iface eth0 inet static
    address 192.226.15.122
    netmask 255.255.255.192
    gateway 192.226.15.65

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Yasuo (Switch7) =====
auto eth0
iface eth0 inet static
    address 192.226.13.121
    netmask 255.255.255.0
    gateway 192.226.13.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Miho (Switch7) =====
auto eth0
iface eth0 inet static
    address 192.226.13.139
    netmask 255.255.255.0
    gateway 192.226.13.1

# DNS opsional:
# dns-nameservers 8.8.8.8

# ===== End device Kuma (Switch7) =====
auto eth0
iface eth0 inet static
    address 192.226.13.143
    netmask 255.255.255.0
    gateway 192.226.13.1

# DNS opsional:
# dns-nameservers 8.8.8.8