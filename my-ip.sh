#!/bin/bash

# @raycast.schemaVersion 1
# @raycast.title IP Info
# @raycast.mode silent

# @raycast.icon 🛜
# @raycast.packageName feriun.ip.info

# Arguments
# @raycast.argument1 { "type": "dropdown", "placeholder": "Mode" , "data": [{"title": "Use Proxy", "value": "on"}, {"title": "No Proxy", "value": "off"}]}

# Documentation:
# @raycast.description Shows the current IP address information.
# @raycast.author Farhad Uneci

case $1 in
    off)
        proxy_arg=""
        ;;
    on)
        proxy_arg="-x http://127.0.0.1:9090"
        ;;
    *)
        echo "Invalid argument. Use 'on' or 'off'."
        exit 1
        ;;
esac

ip_info=$(curl -s $proxy_arg http://ip-api.com/csv?fields=country,query)

if [ $? -eq 0 ]; then
    IFS=',' read -r country ip <<< "$ip_info"
    echo "$country $ip"
else
    echo "Failed to retrieve IP information."
    exit 1
fi

exit 0
