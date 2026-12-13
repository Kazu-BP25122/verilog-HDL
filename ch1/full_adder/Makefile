run: sim
	vvp sim

sim: full_adder.v tb_full_adder.v
	iverilog -Wall -o sim full_adder.v tb_full_adder.v

clean:
	rm -f sim

.PHONY: run clean