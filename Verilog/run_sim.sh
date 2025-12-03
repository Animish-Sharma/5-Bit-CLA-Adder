iverilog -o sim_top top.v tb_top.v
vvp sim_top
rm sim_top
