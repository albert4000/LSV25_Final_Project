# vcs -f rtl.f -full64 -R -debug_access+all +v2k +notimingcheck -sverilog +define+test_pat1 | tee rtlsim.log #+define+tb0 
vcs -f rtl.f -full64 -R -fgp -debug_access+all +v2k +notimingcheck -sverilog +define+tb0 | tee rtlsim_tb0.log 
./simv -fgp=num_threads:4
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +notimingcheck -sverilog +define+tb1 | tee rtlsim_tb1.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +notimingcheck -sverilog +define+tb2 | tee rtlsim_tb2.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +notimingcheck -sverilog +define+tb3 | tee rtlsim_tb3.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +notimingcheck -sverilog +define+tb4 | tee rtlsim_tb4.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +notimingcheck -sverilog +define+tb5 | tee rtlsim_tb5.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +notimingcheck -sverilog +define+tb6 | tee rtlsim_tb6.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +notimingcheck -sverilog +define+tb7 | tee rtlsim_tb7.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +notimingcheck -sverilog +define+tb8 | tee rtlsim_tb8.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +notimingcheck -sverilog +define+tb9 | tee rtlsim_tb9.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +notimingcheck -sverilog +define+tb10 | tee rtlsim_tb10.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +notimingcheck -sverilog +define+tb11 | tee rtlsim_tb11.log 
# vcs -f rtl.f -full64 -R -debug_access+all +v2k +notimingcheck -sverilog +define+tb12 | tee rtlsim_tb12.log 