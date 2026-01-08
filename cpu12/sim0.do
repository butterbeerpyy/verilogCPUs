# 1. 创建库
vlib work
vmap work work

# 2. 编译
vlog ./alu.v ./alucu.v ./mcu.v ./im.v ./dm.v ./pc.v ./rf.v ./mux.v ./sigext.v
vlog ./*.v 

# 3. 装载仿真
vsim -voptargs=+acc work.cpu_test

add wave -divider "System"
add wave /cpu_test/clk
add wave /cpu_test/reset

add wave -divider "Data Path"
add wave -radix hexadecimal /cpu_test/cpu/pc_in
add wave -radix hexadecimal /cpu_test/cpu/pc_out
add wave -radix hexadecimal /cpu_test/cpu/insti
add wave -radix hexadecimal /cpu_test/cpu/aluc
add wave -radix hexadecimal /cpu_test/cpu/rf/registers

run 1000ns