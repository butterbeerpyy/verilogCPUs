# 创建库
vlib work
vmap work work

vlog ./2alu.v ./2alucu.v ./2mcu.v ./2ir.v ./2mdr.v ./2aluout.v ./2mem.v ./2mux3.v
vlog ./*.v 

vsim -voptargs=+acc work.cpu_test2

add wave -divider "System"
add wave /cpu_test2/clk2
add wave /cpu_test2/reset2
add wave -divider "State Machine"
add wave -color "Orange" /cpu_test2/cpu2/mcu2/state 
add wave -divider "Data Path"
add wave -radix hexadecimal /cpu_test2/cpu2/pc_out
add wave -radix hexadecimal /cpu_test2/cpu2/inst
add wave -radix hexadecimal /cpu_test2/cpu2/alu_c
add wave -radix hexadecimal /cpu_test2/cpu2/rf2/registers

# 运行
run 2000ns