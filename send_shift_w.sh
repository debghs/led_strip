#!/bin/bash

# Python script embedded in Bash to find Arduino port
ARDUINO_PORT=$(python3 -c "
import serial.tools.list_ports
def find_arduino():
    ports = list(serial.tools.list_ports.comports())
    for port in ports:
        if 'Arduino' in port.description:  # You can modify the condition if needed
            return port.device
    return None
arduino_port = find_arduino()
if arduino_port:
    print(arduino_port)  # Print the port to be captured by Bash
else:
    print('Arduino not found')
    exit(1)  # Exit with a non-zero status if Arduino isn't found
")

# Check if the Arduino port was found
if [[ "$ARDUINO_PORT" == "Arduino not found" ]]; then
    echo "Arduino not found. Exiting."
    exit 1
fi

echo "Arduino found on $ARDUINO_PORT"

# Set the port and send data to the Arduino
stty -F "$ARDUINO_PORT" -hupcl
echo "t" > "$ARDUINO_PORT"

