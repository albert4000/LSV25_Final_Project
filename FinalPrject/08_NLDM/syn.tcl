# syn.tcl (ASAP7 / RVT / TT)

sh mkdir -p Netlist
sh mkdir -p Report

# ---- ASAP7 DB setup ----
# set ASAP7_DB_DIR "/home/raid7_1/user14/r4k41021/LSV2025/FinalPrject/09_NLDM_DB/"
set ASAP7_DB_DIR "../09_NLDM_DB/"
set search_path [list . $ASAP7_DB_DIR $search_path]

set target_library [list \
  asap7sc7p5t_INVBUF_RVT_TT_nldm_220122.db \
  asap7sc7p5t_SIMPLE_RVT_TT_nldm_211120.db \
  asap7sc7p5t_AO_RVT_TT_nldm_211120.db \
  asap7sc7p5t_OA_RVT_TT_nldm_211120.db \
  asap7sc7p5t_SEQ_RVT_TT_nldm_220123.db \
]
set link_library [concat "*" $target_library dw_foundation.sldb]
set synthetic_library "dw_foundation.sldb"
set verilogout_no_tri true


# ---- TOP module ----
set DESIGN "cim"

# ---- Read RTL ----
analyze -format sverilog "flist.sv"
elaborate $DESIGN
current_design $DESIGN
link

# (optional but very useful) stop early if top didn't elaborate
if {[current_design] == ""} {
  puts "ERROR: current_design is empty. Check DESIGN name and flist.sv includes."
  exit 1
}

# ---- Constraints ----
source -echo -verbose ./cim_dc.sdc

# ---- Compile ----
check_design  > Report/check_design.txt
check_timing  > Report/check_timing.txt
# set high_fanout_net_threshold 0
set high_fanout_net_threshold 0

uniquify
set_fix_multiple_port_nets -all -buffer_constants
# compile -map_effort medium
compile


# ---- Reports ----
report_timing -max_paths 5 > "Report/${DESIGN}_timing.rpt"
report_area -hierarchy      > "Report/${DESIGN}_area.rpt"
report_power                > "Report/${DESIGN}_power.rpt"

# ---- Write outputs ----
write -format ddc     -hierarchy -output "Netlist/${DESIGN}.ddc"
write -format verilog -hierarchy -output "Netlist/${DESIGN}_mapped.v"
write_sdf -version 2.1  -context verilog -load_delay cell ./Netlist/${DESIGN}_syn.sdf
write_sdc  ./Netlist/${DESIGN}_syn.sdc -version 1.8

exit
