run: sim
	vvp sim

sim: adder_Nbit.v tb_adder_Nbit.v ../../ch1/full_adder/full_adder.v
	iverilog -Wall -o sim $^

clean:
	rm -f sim

.PHONY: run clean
