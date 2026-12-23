#!/bin/bash
# Shell Script for Demonstrating Command Piping in Unix Shell
# Usage: ./command_piping.sh
# Function to count number of lines, words, and characters in a file using piping
pipe_wc() {
 read -p "Enter the file name: " file_name
 if [ -f "$file_name" ]; then
 echo "Lines, Words, and Characters in '$file_name':"
 cat "$file_name" | wc
 else
 echo "File '$file_name' does not exist."
fi
 echo ""
}
# Function to sort a file and remove duplicates using piping
pipe_sort_unique() {
 read -p "Enter the file name to sort and remove duplicates: " file_name
 if [ -f "$file_name" ]; then
 echo "Sorted unique lines in '$file_name':"
 cat "$file_name" | sort | uniq
 else
 echo "File '$file_name' does not exist."
 fi
 echo ""
}
# Function to search for a pattern in a file using grep and piping
pipe_search_pattern() {
 read -p "Enter the file name: " file_name
 read -p "Enter the search pattern: " pattern
 if [ -f "$file_name" ]; then
 echo "Lines containing '$pattern' in '$file_name':"
 cat "$file_name" | grep "$pattern"
 else
 echo "File '$file_name' does not exist."
fi
 echo ""
}
# Function to list files, filter by type, and count using piping
pipe_list_count_files() {
 echo "Counting number of directories and files:"
 echo "Directories:"
 ls -l | grep "^d" | wc -l
 echo "Files:"
 ls -l | grep "^-" | wc -l
 echo ""
}
# Main menu
echo "Command Piping Manager"
echo "1. Count lines, words, and characters using piping"
echo "2. Sort file and remove duplicates using piping"
echo "3. Search for pattern using piping"
echo "4. Count files and directories using piping"
echo "5. Exit"
while true; do
 read -p "Select an option (1-5): " option
case $option in
 1) pipe_wc ;;
 2) pipe_sort_unique ;;
 3) pipe_search_pattern ;;
4) pipe_list_count_files ;;
 5) echo "Exiting the Command Piping Manager. Goodbye!"; exit 0 ;;
 *) echo "Invalid option. Please select 1-5." ;;
 esac
 echo ""
done

