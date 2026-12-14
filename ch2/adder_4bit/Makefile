run: sim
	vvp sim

sim: adder_4bit.v tb_adder_4bit.v ../../ch1/full_adder/full_adder.v
	iverilog -Wall -o sim adder_4bit.v tb_adder_4bit.v ../../ch1/full_adder/full_adder.v

clean:
	rm -f sim

.PHONY: run clean