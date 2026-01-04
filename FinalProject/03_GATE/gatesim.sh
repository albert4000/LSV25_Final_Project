cp ../08_NLDM/Netlist/cim_syn.sdf ./

# vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay -sverilog +define+test_pat1 | tee rtlsim.log #+define+tb0 
vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay +notimingcheck -sverilog +define+SDF+tb0 +neg_tchk | tee rtlsim_tb0.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay +notimingcheck -sverilog +define+SDF+tb1 +neg_tchk | tee rtlsim_tb1.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay +notimingcheck -sverilog +define+SDF+tb2 +neg_tchk | tee rtlsim_tb2.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay +notimingcheck -sverilog +define+SDF+tb3 +neg_tchk | tee rtlsim_tb3.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay +notimingcheck -sverilog +define+SDF+tb4 +neg_tchk | tee rtlsim_tb4.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay +notimingcheck -sverilog +define+SDF+tb5 +neg_tchk | tee rtlsim_tb5.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay +notimingcheck -sverilog +define+SDF+tb6 +neg_tchk | tee rtlsim_tb6.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay +notimingcheck -sverilog +define+SDF+tb7 +neg_tchk | tee rtlsim_tb7.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay +notimingcheck -sverilog +define+SDF+tb8 +neg_tchk | tee rtlsim_tb8.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay +notimingcheck -sverilog +define+SDF+tb9 +neg_tchk | tee rtlsim_tb9.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay +notimingcheck -sverilog +define+SDF+tb10 +neg_tchk | tee rtlsim_tb10.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay +notimingcheck -sverilog +define+SDF+tb11 +neg_tchk | tee rtlsim_tb11.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +maxdelays -negdelay +notimingcheck -sverilog +define+SDF+tb12 +neg_tchk | tee rtlsim_tb12.log 