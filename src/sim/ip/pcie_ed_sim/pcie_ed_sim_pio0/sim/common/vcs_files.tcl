
namespace eval pcie_ed_sim_pio0 {
  proc get_memory_files {QSYS_SIMDIR QUARTUS_INSTALL_DIR} {
    set memory_files [list]
    return $memory_files
  }
  
  proc get_common_design_files {QSYS_SIMDIR} {
    set design_files [dict create]
    return $design_files
  }
  
  proc get_design_files {QSYS_SIMDIR QUARTUS_INSTALL_DIR} {
    set design_files [dict create]
    dict set design_files "intel_pcie_bam_v2_hwtcl.sv"     "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/synopsys/intel_pcie_bam_v2_hwtcl.sv"    
    dict set design_files "intel_pcie_reset_sync.v"        "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/synopsys/intel_pcie_reset_sync.v"       
    dict set design_files "intel_std_synchronizer_nocut.v" "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/synopsys/intel_std_synchronizer_nocut.v"
    dict set design_files "intel_pcie_bam_v2.sv"           "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/synopsys/intel_pcie_bam_v2.sv"          
    dict set design_files "intel_pcie_bam_v2_avmm_intf.sv" "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/synopsys/intel_pcie_bam_v2_avmm_intf.sv"
    dict set design_files "intel_pcie_bam_v2_avst_intf.sv" "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/synopsys/intel_pcie_bam_v2_avst_intf.sv"
    dict set design_files "intel_pcie_bam_v2_cpl.sv"       "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/synopsys/intel_pcie_bam_v2_cpl.sv"      
    dict set design_files "intel_pcie_bam_v2_crdt_intf.sv" "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/synopsys/intel_pcie_bam_v2_crdt_intf.sv"
    dict set design_files "intel_pcie_bam_v2_fifos.sv"     "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/synopsys/intel_pcie_bam_v2_fifos.sv"    
    dict set design_files "intel_pcie_bam_v2_rw.sv"        "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/synopsys/intel_pcie_bam_v2_rw.sv"       
    dict set design_files "intel_pcie_bam_v2_sch_intf.sv"  "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/synopsys/intel_pcie_bam_v2_sch_intf.sv" 
    dict set design_files "pcie_ed_sim_pio0.v"             "$QSYS_SIMDIR/pcie_ed_sim_pio0.v"                                                     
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
