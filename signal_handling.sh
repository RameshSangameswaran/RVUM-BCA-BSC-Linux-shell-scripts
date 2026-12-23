#!/bin/bash
# Shell Script for Demonstrating Signal Handling in Unix Shell
# Usage: ./signal_handling.sh
# Trap SIGINT (Ctrl+C) and SIGTERM signals
trap 'echo -e "\nSIGINT (Ctrl+C) caught! Ignoring...";' SIGINT
trap 'echo -e "\nSIGTERM caught! Cleaning up before exit..."; exit 1;' SIGTERM
# Function to simulate a long-running process
long_running_task() {
 echo "Long-running process started. Press Ctrl+C to test SIGINT handling."
 for i in {1..10}; do
 echo "Working... ($i)"
sleep 1
 done
 echo "Process completed successfully."
 echo ""
}
# Function to demonstrate signal ignoring and default restoration
signal_ignore_restore() {
 echo "Ignoring SIGINT temporarily..."
 trap '' SIGINT
 echo "Press Ctrl+C now (will be ignored)..."
 sleep 5
 echo -e "\nRestoring default SIGINT behavior..."
 trap - SIGINT
 echo "Press Ctrl+C now (will terminate the script)..."
 sleep 5
 echo ""
}
# Main menu
echo "Signal Handling Manager"
echo "1. Run long process with SIGINT/SIGTERM handling"
echo "2. Ignore and restore signal behavior"
echo "3. Exit"
while true; do
 read -p "Select an option (1-3): " option
 case $option in
1) long_running_task ;;
 2) signal_ignore_restore ;;
 3) echo "Exiting Signal Handling Manager. Goodbye!"; exit 0 ;;
 *) echo "Invalid option. Please choose between 1 and 3." ;;
 esac
 echo ""
done

