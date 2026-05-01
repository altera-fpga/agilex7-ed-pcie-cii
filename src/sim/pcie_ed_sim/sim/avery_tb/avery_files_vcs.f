-ntb_opts 
+check+dep_check   
$AVERY_PLI/lib.linux/libtb_vcs64.a 
-P $AVERY_PLI/tb_vcs64.tab    
$AVERY_PCIE/src/avery_pkg.sv  
$AVERY_PCIE/src/apci_pkg.sv 
$AVERY_PCIE/src/apci_pkg_test.sv 
$AVERY_PCIE/src/apci_pipe_intf.sv 
$AVERY_PCIE/src/apci_mpipe_box.sv 
$AVERY_PCIE/src/apci_phy.sv 
$AVERY_PCIE/testsuite/examples/apcit_basic.sv
+incdir+$AVERY_PCIE/src 
+incdir+$AVERY_PCIE/testbench  
+incdir+$AVERY_PCIE/src.VCS 
+incdir+./..
+apci_dbg_name=dl_replay,credit
