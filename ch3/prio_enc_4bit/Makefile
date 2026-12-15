run: sim
	vvp sim

sim: prio_enc_4bit.v tb_prio_enc_4bit.v
	iverilog -Wall -o sim $^

clean:
	rm -f sim

.PHONY: run clean