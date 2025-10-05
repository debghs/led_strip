#!/bin/bash

# List all serial devices
DEVICE=$(sudo dmesg | grep ttyACM | tail -n 1 | sed 's/.*\(\/dev\/ttyACM[0-9]*\).*/\1/')

# Print the detected device
echo "Arduino is connected to: $DEVICE"


