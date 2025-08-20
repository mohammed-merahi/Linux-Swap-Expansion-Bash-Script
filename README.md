# 🧠 Linux Swap Expansion Script

This Bash script safely expands swap space using a swap file — no repartitioning, no downtime. Perfect for Oracle DB setups, automation-heavy environments, or low-RAM VMs.

## 🚀 Features
- Detects and disables existing swap
- Creates a secure swap file with custom size
- Formats, activates, and persists swap across reboots
- Verifies swap usage with `swapon` and `free -h`

## 📦 Requirements
- Bash shell
- Root privileges
- Linux system with available disk space

## 🛠️ Usage

```bash
sudo bash swap_expansion.sh

