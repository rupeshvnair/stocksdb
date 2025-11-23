#!/bin/bash
PI_MAC="2c:cf:67:6a:ab:9d"
PI_IP="192.168.29.126"

echo "🔌 Sending wake signal to Pi..."
wakeonlan $PI_MAC

echo "⏳ Waiting for Pi to boot (60 seconds)..."
sleep 60

# Verify Pi is up
for i in {1..10}; do
    if ping -c 1 $PI_IP &> /dev/null; then
        echo "✓ Pi is online!"
        ssh pi@$PI_IP "echo '✓ SSH connection verified'" && exit 0
    fi
    echo "⏳ Waiting... attempt $i/10"
    sleep 5
done

echo "✗ Pi did not respond. Check if it's plugged in."
exit 1
EOF