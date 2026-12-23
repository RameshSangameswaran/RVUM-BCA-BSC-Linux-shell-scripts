#!/bin/bash
# Shell Script to Implement a Simple Backup Utility
# Usage: ./backup_utility.sh
# Function to perform backup
perform_backup() {
 read -p "Enter the source directory path: " src_dir
 read -p "Enter the destination backup directory path: " dest_dir
 # Check if source exists
 if [ ! -d "$src_dir" ]; then
 echo "Source directory does not exist!"
 return
fi
 # Create destination directory if not exists
 mkdir -p "$dest_dir"
 # Generate timestamp
 timestamp=$(date +"%Y%m%d_%H%M%S")
 backup_name="backup_$timestamp.tar.gz"
 # Create backup
 tar -czf "$dest_dir/$backup_name" -C "$src_dir" .

 echo "Backup of '$src_dir' created at '$dest_dir/$backup_name'"
 echo ""
}
# Function to list backups
list_backups() {
 read -p "Enter the backup directory path: " dest_dir
 if [ -d "$dest_dir" ]; then
 echo "Available backups in '$dest_dir':"
 ls "$dest_dir" | grep "backup_"
 else
 echo "Backup directory does not exist!"
fi
 echo ""
}
# Function to restore a backup
restore_backup() {
read -p "Enter the backup file path to restore: " backup_file
 read -p "Enter the target directory to restore into: " target_dir
 if [ -f "$backup_file" ]; then
 mkdir -p "$target_dir"
 tar -xzf "$backup_file" -C "$target_dir"
 echo "Backup '$backup_file' restored to '$target_dir'"
 else
 echo "Backup file does not exist!"
 fi
 echo ""
}
# Main menu
echo "Simple Backup Utility"
echo "1. Perform Backup"
echo "2. List Available Backups"
echo "3. Restore a Backup"
echo "4. Exit"
while true; do
 read -p "Select an option (1-4): " option
case $option in
 1) perform_backup ;;
 2) list_backups ;;
 3) restore_backup ;;
 4) echo "Exiting Backup Utility. Goodbye!"; exit 0 ;;
*) echo "Invalid option. Please choose between 1 and 4." ;;
 esac
 echo ""
done

