#!/bin/bash
# Shell Script to Demonstrate Process Synchronization using a Semaphore Mechanism
# Usage: ./semaphore_sync.sh
# Semaphore lock file
LOCK_FILE="/tmp/my_semaphore.lock"
# Function to acquire the semaphore
acquire_semaphore() {
 echo "Trying to acquire semaphore..."
 while [ -e "$LOCK_FILE" ]; do
 echo "Semaphore is locked. Waiting..."
 sleep 1
done
 echo "Semaphore acquired."
 touch "$LOCK_FILE"
}
# Function to release the semaphore
release_semaphore() {
 if [ -e "$LOCK_FILE" ]; then
 rm "$LOCK_FILE"
 echo "Semaphore released."
 else
 echo "Semaphore was not held."
 fi
}
# Simulated critical section
critical_section() {
 echo "Entering critical section..."
 sleep 3
 echo "Exiting critical section..."
}
# Main function to simulate process work with semaphore
synchronized_process() {
 acquire_semaphore
 critical_section
 release_semaphore
 echo ""
}
# Menu
echo "Semaphore-Based Process Synchronization"
echo "1. Start synchronized process"
echo "2. Exit"
while true; do
 read -p "Select an option (1-2): " option
 case $option in
 1) synchronized_process ;;
 2) echo "Exiting Semaphore Synchronization Script. Goodbye!"; exit 0 ;;
 *) echo "Invalid option. Please select 1 or 2." ;;
 esac
 echo ""
done
