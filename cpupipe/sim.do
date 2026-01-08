# 1. 创建工作库
vlib work
vmap work work

# 2. 编译所有 Verilog 文件
# 这里的 ./*.v 会自动包含你更名后的 alu.v, im.v, rf.v 等文件
vlog ./*.v

vsim -voptargs="+acc" work.tb

# 4. 添加波形
add wave -divider "Global Signals"
add wave -position insertpoint sim:/tb/clk
add wave -position insertpoint sim:/tb/rst

add wave -divider "CPU Core"
# 这里追踪的是 cpupipe 模块内部的 PC 信号
add wave -hex -position insertpoint sim:/tb/cpupipe/PC_o
add wave -hex -position insertpoint sim:/tb/cpupipe/ReadInst

add wave -divider "Pipeline Registers"
add wave -hex -position insertpoint sim:/tb/cpupipe/IF_ID_Reg/*
add wave -hex -position insertpoint sim:/tb/cpupipe/ID_EX_Reg/*

# 5. 设置信号显示格式
property wave -radix hex /tb/cpupipe/PC_o

# 6. 运行仿真
run 2000ns

# 7. 视图全屏
wave zoom full