#////////////////////////////////////////////////////////////////////////////////
# --- Makefile ---
TARGET = basic
CONFIG = default

module: dirs
	iverilog -g2012 -o gen/$(TARGET).out src/arch/$(TARGET)/*.sv src/arch/tests/$(TARGET)_tb.sv

simulation:
	vvp gen/$(TARGET).out 

waveform: simulation
	gtkwave gen/$(TARGET).vcd configs/$(CONFIG).gtkw

dirs:
	mkdir -p ./output
	mkdir -p ./gen

clean:
	rm ./output/** ./gen/**

.PHONY: clean dirs