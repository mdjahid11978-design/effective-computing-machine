#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Function to execute commands with progress message
run_command() {
    echo -e "${GREEN}Running: $1${NC}"
    eval "$1"
    if [ $? -ne 0 ]; then
        echo -e "${RED}Error executing: $1${NC}"
        exit 1
    fi
}

# Execute Digital Clock
run_command "echo 'Starting Digital Clock...' && ./digital_clock"

# Execute TLA+ Models
run_command "echo 'Running TLA+ Models...' && tla2tools.jar -check model.tla"

# Execute Scripts
for script in scripts/*.sh; do
    run_command "bash $script"
done

# Run Tests
run_command "echo 'Running Tests...' && pytest tests/"

echo -e "${GREEN}All operations completed successfully!${NC}"