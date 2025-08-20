#!/bin/bash

# ┌────────────────────────────────────────────┐
# │ Bash Script: Increase Swap Size on Linux   │
# │ Author: Mohammed Merahi                    │
# │ Purpose: Create or resize swap file safely │
# └────────────────────────────────────────────┘

# === CONFIGURATION ===
SWAPFILE="/swapfile"
SWAPSIZE="8G"  # Change this to your desired size (e.g., 8G, 2G)

echo "🔧 Requested swap size: $SWAPSIZE"

# === CHECK EXISTING SWAP ===
echo "🔍 Checking current swap usage..."
swapon --show
free -h

# === DISABLE EXISTING SWAP ===
if grep -q "$SWAPFILE" /etc/fstab; then
    echo "⚠️ Disabling existing swap file..."
    sudo swapoff "$SWAPFILE"
    sudo rm -f "$SWAPFILE"
fi

# === CREATE NEW SWAP FILE ===
echo "📦 Creating new swap file of size $SWAPSIZE..."
sudo fallocate -l "$SWAPSIZE" "$SWAPFILE" || sudo dd if=/dev/zero of="$SWAPFILE" bs=1M count=$(echo "$SWAPSIZE" | sed 's/G/*1024/' | bc)

# === SET PERMISSIONS ===
echo "🔐 Securing swap file permissions..."
sudo chmod 600 "$SWAPFILE"

# === FORMAT AS SWAP ===
echo "🧪 Formatting file as swap..."
sudo mkswap "$SWAPFILE"

# === ENABLE SWAP ===
echo "🚀 Enabling swap..."
sudo swapon "$SWAPFILE"

# === PERSIST CONFIGURATION ===
echo "🔄 Making swap persistent across reboots..."
if ! grep -q "$SWAPFILE" /etc/fstab; then
    echo "$SWAPFILE none swap sw 0 0" | sudo tee -a /etc/fstab
fi

# === VERIFY ===
echo "✅ Swap setup complete. Verifying..."
swapon --show
free -h

