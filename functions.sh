#!/bin/bash

create_entity() {
  local option="$1"
  local source_dir="/Users/mariacipkovskaa/Projects/den/templates/$option"  # Template directory path

  # Check if the directory exists
  if [ -d "$source_dir" ]; then
    echo "Copying content from $source_dir to the current workspace..."
    cp -r "$source_dir/"* .  # Copy content to the current directory
    echo "Content successfully copied."
  else
    echo "Error: Directory '$source_dir' does not exist."
    exit 1
  fi
}

# Define the 'create' function
create() {
  local base_dir="/Users/mariacipkovskaa/Projects/den/templates"  # Change this to the directory containing the folders
  local options=($(ls -d ${base_dir}/*/ | xargs -n 1 basename))  # Dynamically get folder names
  options+=("Exit")  # Add "Exit" option
  local filtered_options=("${options[@]}")  # Initially, all options are available
  local input=""
  local char

  while true; do
    clear
    echo "Search and select an option to create (type and press Enter):"
    echo "---------------------------------------------------------"

    # Display filtered options
    for option in "${filtered_options[@]}"; do
      echo "  - $option"
    done

    # Prompt user for input
    echo
    echo "Search: $input"
    read -rsn1 char  # Read one character silently (-r), no echo (-s), only 1 character (-n1)

    # Handle Enter key (input is finalized)
    if [[ -z "$char" ]]; then
      # Check if the input matches any option exactly
      for option in "${filtered_options[@]}"; do
        if [[ "$option" == "$input" ]]; then
          echo
          echo "You selected: $option"          
          create_entity $option  # Call the function with the same name as the option

          return
        fi
      done

      # If no match, show error
      echo
      echo "Error: No matching option found for '$input'."
      return
    fi

    # Handle Backspace key (ASCII 127)
    if [[ "$char" == $'\x7f' ]]; then
      # Remove the last character from the input
      input="${input%?}"
    else
      # Append the typed character to the input
      input+="$char"
    fi

    # Filter options based on the current input
    filtered_options=()
    for option in "${options[@]}"; do
      if [[ "$option" == *"$input"* ]]; then
        filtered_options+=("$option")
      fi
    done

    # Reset filtered options if no match
    if [ ${#filtered_options[@]} -eq 0 ]; then
      filtered_options=("${options[@]}")
    fi
  done
}

# Define the 'help' function
help() {
    echo "Help Section:"
    echo "  create  - To create a new resource"
    echo "  update  - To update an existing resource"
    echo "  help    - Display this help message"
}