#!/bin/bash
source /Users/mariacipkovskaa/Projects/den/functions.sh

# Check if the first parameter is provided
if [ -z "$1" ]; then
  echo "Error: No command provided."
  echo "Usage: $0 {create|help}"
  exit 1
fi

# Validate the first parameter
case "$1" in
  create)
    create
    ;;
  help)
    help
    ;;
  *)
    echo "Error: Invalid command '$1'."
    echo "Usage: $0 {create|update|help}"
    exit 1
    ;;
esac
