MCU=attiny1627
F_CPU=20000000UL
CC=avr-g++
OBJCOPY=avr-objcopy
CFLAGS=-mmcu=$(MCU) -DF_CPU=$(F_CPU) -Os
PROGRAMMER=atmelice_updi

TARGET=main

all: $(TARGET).hex

$(TARGET).elf: $(TARGET).cpp
	$(CC) $(CFLAGS) -o $@ $<

$(TARGET).hex: $(TARGET).elf
	$(OBJCOPY) -O ihex -R .eeprom $< $@

flash: $(TARGET).hex
	avrdude -c $(PROGRAMMER) -p $(MCU) -U flash:w:$(TARGET).hex

clean:
	rm -f $(TARGET).elf $(TARGET).hex