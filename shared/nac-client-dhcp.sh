#!/bin/bash
# Poll actual wired supplicant authorization; do not rely on Wi-Fi CONNECTED event.
set -u
AUTH=0
while true; do
    if wpa_cli -i eth0 status 2>/dev/null | grep -qi '^suppPortStatus=Authorized$'; then
        if [ "$AUTH" -eq 0 ] || ! ip -4 addr show dev eth0 scope global | grep -q "inet "; then
            # Wait briefly for switch's authorization gate.
            sleep 2
            # Retry after a slow router boot instead of sleeping indefinitely.
            dhclient -r eth0 2>/dev/null || true
            if timeout 30 dhclient -1 -v eth0; then
                AUTH=1
            else
                AUTH=0
            fi
        fi
    elif [ "$AUTH" -eq 1 ]; then
        dhclient -r eth0 2>/dev/null || true
        ip -4 addr flush dev eth0
        AUTH=0
    fi
    sleep 2
done
