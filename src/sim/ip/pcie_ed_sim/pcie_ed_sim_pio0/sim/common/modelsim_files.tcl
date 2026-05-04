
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
  
  proc get_common_design_files {QSYS_SIMDIR} {
    set design_files [dict create]
    return $design_files
  }
  
  proc get_design_files {QSYS_SIMDIR QUARTUS_INSTALL_DIR} {
    set design_files [list]
    lappend design_files "-makelib intel_pcie_pio_1024_2531 \"[normalize_path "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/mentor/intel_pcie_bam_v2_hwtcl.sv"]\"   -end"    
    lappend design_files "-makelib intel_pcie_pio_1024_2531 \"[normalize_path "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/mentor/intel_pcie_reset_sync.v"]\"   -end"       
    lappend design_files "-makelib intel_pcie_pio_1024_2531 \"[normalize_path "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/mentor/intel_std_synchronizer_nocut.v"]\"   -end"
    lappend design_files "-makelib intel_pcie_pio_1024_2531 \"[normalize_path "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/mentor/intel_pcie_bam_v2.sv"]\"   -end"          
    lappend design_files "-makelib intel_pcie_pio_1024_2531 \"[normalize_path "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/mentor/intel_pcie_bam_v2_avmm_intf.sv"]\"   -end"
    lappend design_files "-makelib intel_pcie_pio_1024_2531 \"[normalize_path "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/mentor/intel_pcie_bam_v2_avst_intf.sv"]\"   -end"
    lappend design_files "-makelib intel_pcie_pio_1024_2531 \"[normalize_path "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/mentor/intel_pcie_bam_v2_cpl.sv"]\"   -end"      
    lappend design_files "-makelib intel_pcie_pio_1024_2531 \"[normalize_path "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/mentor/intel_pcie_bam_v2_crdt_intf.sv"]\"   -end"
    lappend design_files "-makelib intel_pcie_pio_1024_2531 \"[normalize_path "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/mentor/intel_pcie_bam_v2_fifos.sv"]\"   -end"    
    lappend design_files "-makelib intel_pcie_pio_1024_2531 \"[normalize_path "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/mentor/intel_pcie_bam_v2_rw.sv"]\"   -end"       
    lappend design_files "-makelib intel_pcie_pio_1024_2531 \"[normalize_path "$QSYS_SIMDIR/../intel_pcie_pio_1024_2531/sim/mentor/intel_pcie_bam_v2_sch_intf.sv"]\"   -end" 
    lappend design_files "-makelib pcie_ed_sim_pio0 \"[normalize_path "$QSYS_SIMDIR/pcie_ed_sim_pio0.v"]\"   -end"                                                           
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
  
  
  proc normalize_path {FILEPATH} {
      if {[catch { package require fileutil } err]} { 
          return $FILEPATH 
      } 
      set path [fileutil::lexnormalize [file join [pwd] $FILEPATH]]  
      if {[file pathtype $FILEPATH] eq "relative"} { 
          set path [fileutil::relative [pwd] $path] 
      } 
      return $path 
  } 
  proc get_dpi_libraries {QSYS_SIMDIR} {
    set libraries [dict create]
    
    return $libraries
  }
  
}
