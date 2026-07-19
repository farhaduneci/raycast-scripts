#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title Proxy Pilot
# @raycast.mode compact

# @raycast.icon 🧑🏻‍✈️
# @raycast.packageName feriun.proxy-pilot

# Arguments
# @raycast.argument1 { "type": "dropdown", "placeholder": "Action" , "data": [{"title": "Start", "value": "on"}, {"title": "Stop", "value": "off"}]}
# @raycast.argument2 { "type": "text", "placeholder": "Socks Port", "optional": true }
# @raycast.argument3 { "type": "text", "placeholder": "HTTP Port", "optional": true }

# Documentation:
# @raycast.description Set system proxy configurations
# @raycast.author Farhad Uneci

DEFAULT_SERVER="127.0.0.1"

DEFAULT_SOCKS_PORT="8585"
DEFAULT_HTTP_PORT="9090"

set_proxies() {
    local socks_port="${1:-$DEFAULT_SOCKS_PORT}"
    local http_port="${2:-$DEFAULT_HTTP_PORT}"
    local server="${3:-$DEFAULT_SERVER}"
    
    sudo networksetup -setwebproxy "Wi-Fi" "$server" "$http_port"
    sudo networksetup -setsecurewebproxy "Wi-Fi" "$server" "$http_port"
    sudo networksetup -setsocksfirewallproxy "Wi-Fi" "$server" "$socks_port"
    
    echo "Proxies are set. 🛫"
}

unset_proxies() {
    sudo networksetup -setwebproxystate "Wi-Fi" off
    sudo networksetup -setsecurewebproxystate "Wi-Fi" off
    sudo networksetup -setsocksfirewallproxystate "Wi-Fi" off
    
    echo "Proxies have been turned off. 🛬"
}

if [ $# -lt 1 ]; then
    echo "Error: Missing arguments"
    exit 1
fi

case $1 in
    off)
        unset_proxies
    ;;
    on)
        set_proxies "$2" "$3" "$4"
    ;;
esac

exit 0
