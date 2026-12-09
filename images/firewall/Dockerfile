FROM arsipro/openwrt-kathara:wireguard
COPY rc.local /etc/rc.local
RUN chmod 755 /etc/rc.local

# Leave Docker eth1 untouched until the lab configures its static WAN.
COPY network /etc/config/network
