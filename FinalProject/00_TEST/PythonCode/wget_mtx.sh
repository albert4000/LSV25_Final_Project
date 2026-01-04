mkdir -p matrix_data/
cd matrix_data/
# wget -4 http://sparse-files.engr.tamu.edu/MM/Williams/consph.tar.gz
wget -4 http://sparse-files.engr.tamu.edu/MM/McRae/ecology2.tar.gz
wget -4 http://sparse-files.engr.tamu.edu/MM/CEMW/tmt_sym.tar.gz
wget -4 http://sparse-files.engr.tamu.edu/MM/DNVS/shipsec1.tar.gz
# tar -xvzf consph.tar.gz
tar -xvzf ecology2.tar.gz
tar -xvzf tmt_sym.tar.gz
tar -xvzf shipsec1.tar.gz
cd ..
