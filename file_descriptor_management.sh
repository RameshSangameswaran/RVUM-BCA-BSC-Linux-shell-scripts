#!/bin/bash
# Shell Script for Demonstrating File Descriptor Management in Unix Shell
# Usage: ./file_descriptor_management.sh
# Function to demonstrate standard output and standard error handling
demo_stdout_stderr() {
 read -p "Enter a valid command: " valid_command
 read -p "Enter an invalid command: " invalid_command
 echo "Executing valid command and redirecting output:"
 $valid_command 1>output.txt
 echo "Output saved to output.txt"
 echo "Executing invalid command and redirecting error:"
$invalid_command 2>error.txt
 echo "Error saved to error.txt"
 echo ""
}
# Function to redirect both stdout and stderr to the same file
redirect_both() {
 read -p "Enter a command to execute (valid or invalid): " command
 read -p "Enter a file name to store both output and error: " file_name
 $command > "$file_name" 2>&1
 echo "Both output and error saved to '$file_name'"
 echo ""
}
# Function to close stdout temporarily
close_stdout() {
 echo "This message will be visible"
 exec 1>/dev/null # Close stdout
 echo "This message will NOT be visible"
 exec 1>&1 # Restore stdout
 echo "Stdout restored"
 echo ""
}
# Function to demonstrate file descriptor duplication
duplicate_fd() {
 echo "Duplicating stdout to file descriptor 3"
 exec 3>&1
echo "Message through original stdout"
 echo "Message through duplicated fd" >&3
 exec 3>&- # Close fd 3
 echo "Duplicated file descriptor closed"
 echo ""
}
# Main menu
echo "File Descriptor Management Menu"
echo "1. Demonstrate stdout and stderr redirection"
echo "2. Redirect both stdout and stderr to the same file"
echo "3. Close and restore stdout"
echo "4. Duplicate file descriptor"
echo "5. Exit"
while true; do
 read -p "Select an option (1-5): " option
 case $option in
 1) demo_stdout_stderr ;;
 2) redirect_both ;;
 3) close_stdout ;;
 4) duplicate_fd ;;
 5) echo "Exiting File Descriptor Manager. Goodbye!"; exit 0 ;;
 *) echo "Invalid option. Please choose between 1 and 5." ;;
 esac
 echo ""
done

