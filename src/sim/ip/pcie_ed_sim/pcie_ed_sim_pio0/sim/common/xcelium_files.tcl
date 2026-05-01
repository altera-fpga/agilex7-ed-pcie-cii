
namespace eval pcie_ed_sim_pio0 {
  proc get_design_libraries {} {
    set libraries [dict create]
    dict set libraries intel_pcie_pio_1024_2531 1
    dict set libraries pcie_ed_sim_pio0         1
    return $libraries
  }
  
  proc get_memory_files {QSYS_SIMDIR QUARTUS_INSTALL_DIR} {
    set memory_files [list]
    return $memory_files
  }
  
  proc get_common_design_files {USER_DEFINED_COMPILE_OPTIONS USER_DEFINED_VERILOG_COMPILE_OPTIONS USER_DEFINED_VHDL_COMPILE_OPTIONS QSYS_SIMDIR} {
    set design_files [dict create]
    return $design_files
  }
  
  proc get_design_files {USER_DEFINED_COMPILE_OPTIONS USER_DEFINED_VERILOG_COMPILE_OPTIONS USER_DEFINED_VHDL_COMPILE_OPTIONS QSYS_SIMDIR QUARTUS_INSTALL_DIR} {
    set design_files [list]
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/cadence/intel_pcie_bam_v2_hwtcl.sv\"  -work intel_pcie_pio_1024_2531 -cdslib  ./cds_libs/intel_pcie_pio_1024_2531.cds.lib"    
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/cadence/intel_pcie_reset_sync.v\"  -work intel_pcie_pio_1024_2531 -cdslib  ./cds_libs/intel_pcie_pio_1024_2531.cds.lib"       
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/cadence/intel_std_synchronizer_nocut.v\"  -work intel_pcie_pio_1024_2531 -cdslib  ./cds_libs/intel_pcie_pio_1024_2531.cds.lib"
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/cadence/intel_pcie_bam_v2.sv\"  -work intel_pcie_pio_1024_2531 -cdslib  ./cds_libs/intel_pcie_pio_1024_2531.cds.lib"          
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/cadence/intel_pcie_bam_v2_avmm_intf.sv\"  -work intel_pcie_pio_1024_2531 -cdslib  ./cds_libs/intel_pcie_pio_1024_2531.cds.lib"
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/cadence/intel_pcie_bam_v2_avst_intf.sv\"  -work intel_pcie_pio_1024_2531 -cdslib  ./cds_libs/intel_pcie_pio_1024_2531.cds.lib"
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/cadence/intel_pcie_bam_v2_cpl.sv\"  -work intel_pcie_pio_1024_2531 -cdslib  ./cds_libs/intel_pcie_pio_1024_2531.cds.lib"      
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/cadence/intel_pcie_bam_v2_crdt_intf.sv\"  -work intel_pcie_pio_1024_2531 -cdslib  ./cds_libs/intel_pcie_pio_1024_2531.cds.lib"
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/cadence/intel_pcie_bam_v2_fifos.sv\"  -work intel_pcie_pio_1024_2531 -cdslib  ./cds_libs/intel_pcie_pio_1024_2531.cds.lib"    
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/cadence/intel_pcie_bam_v2_rw.sv\"  -work intel_pcie_pio_1024_2531 -cdslib  ./cds_libs/intel_pcie_pio_1024_2531.cds.lib"       
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/cadence/intel_pcie_bam_v2_sch_intf.sv\"  -work intel_pcie_pio_1024_2531 -cdslib  ./cds_libs/intel_pcie_pio_1024_2531.cds.lib" 
    lappend design_files "xmvlog -zlib 1 -compcnfg $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/pcie_ed_sim_pio0.v\"  -work pcie_ed_sim_pio0"                                                                                                           
    return $design_files
  }
  
  proc get_non_duplicate_elab_option {ELAB_OPTIONS NEW_ELAB_OPTION} {
    set IS_DUPLICATE [string first $NEW_ELAB_OPTION $ELAB_OPTIONS]
    if {$IS_DUPLICATE == -1} {
      return $NEW_ELAB_OPTION
    } else {
      return ""
    }
  }
  
  
  proc get_elab_options {SIMULATOR_TOOL_BITNESS} {
    set ELAB_OPTIONS ""
    if ![ string match "bit_64" $SIMULATOR_TOOL_BITNESS ] {
    } else {
    }
    return $ELAB_OPTIONS
  }
  
  
  proc get_sim_options {SIMULATOR_TOOL_BITNESS} {
    set SIM_OPTIONS ""
    if ![ string match "bit_64" $SIMULATOR_TOOL_BITNESS ] {
    } else {
    }
    return $SIM_OPTIONS
  }
  
  
  proc get_env_variables {SIMULATOR_TOOL_BITNESS} {
    set ENV_VARIABLES [dict create]
    set LD_LIBRARY_PATH [dict create]
    dict set ENV_VARIABLES "LD_LIBRARY_PATH" $LD_LIBRARY_PATH
    if ![ string match "bit_64" $SIMULATOR_TOOL_BITNESS ] {
    } else {
    }
    return $ENV_VARIABLES
  }
  
  
  proc get_dpi_libraries {QSYS_SIMDIR} {
    set libraries [dict create]
    
    return $libraries
  }
  
}
