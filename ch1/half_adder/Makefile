#simの依存ファイルが更新されていたらsimを実行
run: sim
	vvp sim

#simを生成する
sim: half_adder.v tb_half_adder.v
	iverilog -Wall -o sim half_adder.v tb_half_adder.v

#simを削除する
clean:
	rm -f sim

#ターゲットと同じファイル名が生成されないルールはここに入れる。
.PHONY: run clean
