#!/bin/bash

SERVER_EXECUTABLE="/home/steam/server-files/TerrariaServer"

# Download server files if needed.
if [ ! -f $SERVER_EXECUTABLE ]; then
  # Grab steam login information.
  sleep 1
  echo "Setting up SteamCMD..."
  read -p "Username:" username
  read -p "Password:" password
  echo "Downloading server files..."

  # Download server files.
  bash /home/steam/steamcmd/steamcmd.sh \
    +force_install_dir /home/steam/server-files \
    +login ${username} ${password} \
    +app_update 105600 validate \
    +quit

  chmod 700 ${SERVER_EXECUTABLE}
fi

# Start the server.
bash $SERVER_EXECUTABLE