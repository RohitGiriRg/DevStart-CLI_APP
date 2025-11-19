#!/bin/bash

# Exit on error
set -e

# Ask for project name if not provided
if [ -z "$1" ]; then
  read -p "Enter project name: " PROJECT_NAME
else
  PROJECT_NAME=$1
fi

# Run the Node.js CLI to create the folder
devstart new -n "$PROJECT_NAME"

# Check if folder was created
if [ ! -d "$PROJECT_NAME" ]; then
  echo "❌ Project folder '$PROJECT_NAME' was not created."
  exit 1
fi

# cd into the folder in THIS shell
cd "$PROJECT_NAME"
echo "📁 Now in $(pwd)"

# (Optional) Run more CLI commands from here, like init templates, ask questions, etc.
# For example:
# devstart init
# devstart scaffold --template mern
