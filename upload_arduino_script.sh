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

# Path to the compiled hex file (replace with your file)
HEX_FILE="/home/d/Arduino/led_strip/led_strip.ino"

# Path to avrdude (if avrdude is not in your PATH)
#AVRDUDE_PATH="/usr/bin/avrdude"

# The Arduino board type (ensure this matches your board)
BOARD_FQBN="arduino:avr:uno"

# The programmer (usually 'arduino' for Uno)
PROGRAMMER="arduino"

# Upload the sketch to Arduino using avrdude
#$AVRDUDE_PATH -v -patmega328p -carduino -P$SERIAL_PORT -b115200 -D -Uflash:w:$HEX_FILE:i
arduino-cli upload -p $ARDUINO_PORT --fqbn $BOARD_FQBN $HEX_FILE