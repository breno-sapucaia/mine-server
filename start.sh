#!/bin/bash

# Minecraft Server Startup Script
# Adjust memory allocation as needed

# Kill any process using port 25565 (Minecraft server port)
echo "Checking for processes on port 25565..."
PID=$(lsof -ti:25565)
if [ ! -z "$PID" ]; then
    echo "Killing process $PID on port 25565..."
    kill -9 $PID
    sleep 2
    echo "Port 25565 is now free."
else
    echo "Port 25565 is free."
fi

# Set minimum and maximum memory (adjust these values based on your system)
# -Xms = initial heap size
# -Xmx = maximum heap size
# Recommended: 4GB for small servers, 6-8GB for medium, 10GB+ for large servers

echo "Starting Minecraft server..."
java -Xms4G -Xmx4G -XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=200 -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -XX:+AlwaysPreTouch -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M -XX:G1ReservePercent=20 -XX:G1HeapWastePercent=5 -XX:G1MixedGCCountTarget=4 -XX:InitiatingHeapOccupancyPercent=15 -XX:G1MixedGCLiveThresholdPercent=90 -XX:G1RSetUpdatingPauseTimePercent=5 -XX:SurvivorRatio=32 -XX:+PerfDisableSharedMem -XX:MaxTenuringThreshold=1 -Dusing.aikars.flags=https://mcflags.emc.gs -Daikars.new.flags=true -jar server.jar nogui

