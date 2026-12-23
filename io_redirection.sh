#!/bin/bash
# Shell Script for Demonstrating I/O Redirection in Unix Shell
# Usage: ./io_redirection.sh
# Function to display current content of a file
display_file_content() {
 read -p "Enter the file name to display: " file_name
 if [ -f "$file_name" ]; then
 echo "Content of $file_name:"
 cat "$file_name"
else
 echo "File '$file_name' does not exist."
 fi
 echo ""
}
# Function to write data to a file
write_to_file() {
 read -p "Enter the file name to write to: " file_name
 echo "Type your content below (Press CTRL+D to save):"
 cat > "$file_name"
 echo "Content written to '$file_name'."
 echo ""
}
# Function to append data to a file
append_to_file() {
 read -p "Enter the file name to append to: " file_name
 echo "Type your content below to append (Press CTRL+D to save):"
 cat >> "$file_name"
 echo "Content appended to '$file_name'."
 echo ""
}
# Function to demonstrate input redirection
input_redirection() {
 read -p "Enter the input file name: " file_name
 if [ -f "$file_name" ]; then
 echo "Reading data from '$file_name' and displaying it:"
 while read line; do
 echo "$line"
 done < "$file_name"
 else
 echo "File '$file_name' does not exist."
 fi
 echo ""
}
# Function to demonstrate output redirection
output_redirection() {
 read -p "Enter the command to execute: " command
 read -p "Enter the output file name to save the result: " file_name
 $command > "$file_name"
 echo "Command output saved to '$file_name'."
 echo ""
}
# Main menu for user interaction
echo "I/O Redirection Manager"
echo "1. Display content of a file"
echo "2. Write data to a file"
echo "3. Append data to a file"
echo "4. Demonstrate input redirection"
echo "5. Demonstrate output redirection"
echo "6. Exit"
# Loop until the user chooses to exit
while true; do
 read -p "Select an option (1-6): " option
 case $option in
 1) # Display content of a file
 display_file_content
 ;;
 2) # Write data to a file
 write_to_file
 ;;
 3) # Append data to a file
 append_to_file
 ;;
 4) # Demonstrate input redirection
 input_redirection
 ;;
 5) # Demonstrate output redirection
output_redirection
;;
 6) # Exit the script
 echo "Exiting the I/O Redirection Manager. Goodbye!"
 exit 0
 ;;
 *) # Invalid option
 echo "Invalid option. Please select 1-6."
 ;;
 esac
 echo "" # Print a newline for better readability
done
