#!/bin/bash

INTERFACE="$1"
ACTION="$2"

# Only act on wg0, and only for up/down events
if [ "$INTERFACE" != "wg0" ]; then
    exit 0
fi

case "$ACTION" in
    up)
        ip -4 rule add to 172.22.0.0/24 lookup 80 priority 16384 2>/dev/null
        ip -4 rule add from 172.22.0.0/24 lookup 80 priority 16384 2>/dev/null
        ;;
    down)
        ip -4 rule del to 172.22.0.0/24 lookup 80 priority 16384 2>/dev/null
        ip -4 rule del from 172.22.0.0/24 lookup 80 priority 16384 2>/dev/null
        ;;
esac

exit 0
