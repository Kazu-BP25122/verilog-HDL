run: sim
	vvp sim

sim: MUX_4_1.v tb_MUX_4_1.v
	iverilog -Wall -o sim $^

clean:
	rm -f sim

.PHONY: run clean