
set_property PACKAGE_PIN N15 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name clk -waveform {0 5} [get_ports clk]

set_property PACKAGE_PIN G1  [get_ports {a_in[0]}]
set_property IOSTANDARD LVCMOS25 [get_ports {a_in[0]}]

set_property PACKAGE_PIN F2  [get_ports {a_in[1]}]
set_property IOSTANDARD LVCMOS25 [get_ports {a_in[1]}]

set_property PACKAGE_PIN F1  [get_ports {a_in[2]}]
set_property IOSTANDARD LVCMOS25 [get_ports {a_in[2]}]

set_property PACKAGE_PIN E2  [get_ports {a_in[3]}]
set_property IOSTANDARD LVCMOS25 [get_ports {a_in[3]}]

set_property PACKAGE_PIN E1  [get_ports {a_in[4]}]
set_property IOSTANDARD LVCMOS25 [get_ports {a_in[4]}]

# b_in[4:0] -> SW[5..9]
set_property PACKAGE_PIN D2  [get_ports {b_in[0]}]
set_property IOSTANDARD LVCMOS25 [get_ports {b_in[0]}]

set_property PACKAGE_PIN D1  [get_ports {b_in[1]}]
set_property IOSTANDARD LVCMOS25 [get_ports {b_in[1]}]

set_property PACKAGE_PIN C2  [get_ports {b_in[2]}]
set_property IOSTANDARD LVCMOS25 [get_ports {b_in[2]}]

set_property PACKAGE_PIN B2  [get_ports {b_in[3]}]
set_property IOSTANDARD LVCMOS25 [get_ports {b_in[3]}]

set_property PACKAGE_PIN A4  [get_ports {b_in[4]}]
set_property IOSTANDARD LVCMOS25 [get_ports {b_in[4]}]

# -------------------------
# LEDs: map outputs (LVCMOS33 as in board XDC)
# sum_out[4:0] -> LED[0..4]
set_property PACKAGE_PIN C13 [get_ports {sum_out[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sum_out[0]}]
set_property SLEW SLOW [get_ports {sum_out[0]}]

set_property PACKAGE_PIN C14 [get_ports {sum_out[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sum_out[1]}]
set_property SLEW SLOW [get_ports {sum_out[1]}]

set_property PACKAGE_PIN D14 [get_ports {sum_out[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sum_out[2]}]
set_property SLEW SLOW [get_ports {sum_out[2]}]

set_property PACKAGE_PIN D15 [get_ports {sum_out[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sum_out[3]}]
set_property SLEW SLOW [get_ports {sum_out[3]}]

set_property PACKAGE_PIN D16 [get_ports {sum_out[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sum_out[4]}]
set_property SLEW SLOW [get_ports {sum_out[4]}]

# cout_out -> LED[5]  (F18 on board)
set_property PACKAGE_PIN F18 [get_ports cout_out]
set_property IOSTANDARD LVCMOS33 [get_ports cout_out]
set_property SLEW SLOW [get_ports cout_out]