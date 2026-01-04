# set lib_dir "/home/raid7_1/user14/r4k41021/LSV2025/FinalPrject/08_NLDM/"
set lib_dir "../08_NLDM/"
# set out_dir "/home/raid7_1/user14/r4k41021/LSV2025/FinalPrject/09_NLDM_DB/"
set out_dir "../09_NLDM_DB/"
file mkdir $out_dir

set libs [list \
  asap7sc7p5t_INVBUF_RVT_TT_nldm_220122.lib \
  asap7sc7p5t_SIMPLE_RVT_TT_nldm_211120.lib \
  asap7sc7p5t_AO_RVT_TT_nldm_211120.lib \
  asap7sc7p5t_OA_RVT_TT_nldm_211120.lib \
  asap7sc7p5t_SEQ_RVT_TT_nldm_220123.lib \
]

foreach f $libs {
  set path "$lib_dir/$f"
  puts "==> read_lib $path"
  read_lib $path

  set libname [get_object_name [get_libs]]
  puts "==> write_lib $libname"
  write_lib $libname -f db -o "$out_dir/[file rootname $f].db"

  remove_lib $libname
}

exit
