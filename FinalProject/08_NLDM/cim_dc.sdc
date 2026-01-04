# cim_dc.sdc (ASAP7-friendly)

set cycle 1500

# CHANGE clk name if your module uses a different port
create_clock -period $cycle [get_ports clk]
set_dont_touch_network      [get_clocks clk]
# set_fix_hold                [get_clocks clk]
# set_ideal_network           [get_ports  clk]
set_clock_uncertainty 100 [get_clocks clk]

set_input_delay  [expr $cycle*0.3] -clock clk [all_inputs]
set_output_delay [expr $cycle*0.3] -clock clk [all_outputs]

set_load 0.05 [all_outputs]
set_drive 1 [all_inputs]

set_max_fanout 20 [all_inputs]

# IMPORTANT: remove old wireload/operating_conditions for ASAP7
# (ASAP7 is not a wireload-model flow)
