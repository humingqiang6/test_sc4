#!/bin/bash

# Get the public IP (in a real scenario, this might come from terraform output command)
# For this example, we'll use a default value or allow it to be passed as an argument
PUBLIC_IP="${1:-1.2.3.4}"

# Generate a random filename
RANDOM_FILENAME="/workspace/public_ip_$(openssl rand -hex 8).txt"

# Save the public IP to the file with random name
echo "$PUBLIC_IP" > "$RANDOM_FILENAME"

echo "Public IP $PUBLIC_IP saved to file: $RANDOM_FILENAME"

# List the newly created file
ls -la "$RANDOM_FILENAME"