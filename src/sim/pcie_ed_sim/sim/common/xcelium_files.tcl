source [file join [file dirname [info script]] ./../../../ip/pcie_ed_sim/pcie_ed_sim_resetIP/sim/common/xcelium_files.tcl]
source [file join [file dirname [info script]] ./../../../ip/pcie_ed_sim/pcie_ed_sim_dut/sim/common/xcelium_files.tcl]
source [file join [file dirname [info script]] ./../../../ip/pcie_ed_sim/pcie_ed_sim_MEM0/sim/common/xcelium_files.tcl]
source [file join [file dirname [info script]] ./../../../ip/pcie_ed_sim/pcie_ed_sim_pio0/sim/common/xcelium_files.tcl]

namespace eval pcie_ed_sim {
  proc get_design_libraries {} {
    set libraries [dict create]
    set libraries [dict merge $libraries [pcie_ed_sim_resetIP::get_design_libraries]]
    set libraries [dict merge $libraries [pcie_ed_sim_dut::get_design_libraries]]
    set libraries [dict merge $libraries [pcie_ed_sim_MEM0::get_design_libraries]]
    set libraries [dict merge $libraries [pcie_ed_sim_pio0::get_design_libraries]]
    dict set libraries altera_merlin_master_translator_193  1
    dict set libraries altera_merlin_slave_translator_191   1
    dict set libraries altera_merlin_master_agent_1940      1
    dict set libraries altera_merlin_slave_agent_1930       1
    dict set libraries altera_avalon_sc_fifo_1932           1
    dict set libraries altera_merlin_router_1921            1
    dict set libraries altera_avalon_st_pipeline_stage_1930 1
    dict set libraries altera_merlin_burst_adapter_1940     1
    dict set libraries altera_merlin_demultiplexer_1921     1
    dict set libraries altera_merlin_multiplexer_1922       1
    dict set libraries altera_mm_interconnect_1920          1
    dict set libraries altera_reset_controller_1924         1
    dict set libraries pcie_ed_sim                          1
    return $libraries
  }
  
  proc get_memory_files {QSYS_SIMDIR QUARTUS_INSTALL_DIR} {
    set memory_files [list]
    set memory_files [concat $memory_files [pcie_ed_sim_resetIP::get_memory_files "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_resetIP/sim/" "$QUARTUS_INSTALL_DIR"]]
    set memory_files [concat $memory_files [pcie_ed_sim_dut::get_memory_files "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_dut/sim/" "$QUARTUS_INSTALL_DIR"]]
    set memory_files [concat $memory_files [pcie_ed_sim_MEM0::get_memory_files "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_MEM0/sim/" "$QUARTUS_INSTALL_DIR"]]
    set memory_files [concat $memory_files [pcie_ed_sim_pio0::get_memory_files "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_pio0/sim/" "$QUARTUS_INSTALL_DIR"]]
    return $memory_files
  }
  
  proc get_common_design_files {USER_DEFINED_COMPILE_OPTIONS USER_DEFINED_VERILOG_COMPILE_OPTIONS USER_DEFINED_VHDL_COMPILE_OPTIONS QSYS_SIMDIR} {
    set design_files [dict create]
    set design_files [dict merge $design_files [pcie_ed_sim_resetIP::get_common_design_files $USER_DEFINED_COMPILE_OPTIONS $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_VHDL_COMPILE_OPTIONS "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_resetIP/sim/"]]
    set design_files [dict merge $design_files [pcie_ed_sim_dut::get_common_design_files $USER_DEFINED_COMPILE_OPTIONS $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_VHDL_COMPILE_OPTIONS "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_dut/sim/"]]
    set design_files [dict merge $design_files [pcie_ed_sim_MEM0::get_common_design_files $USER_DEFINED_COMPILE_OPTIONS $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_VHDL_COMPILE_OPTIONS "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_MEM0/sim/"]]
    set design_files [dict merge $design_files [pcie_ed_sim_pio0::get_common_design_files $USER_DEFINED_COMPILE_OPTIONS $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_VHDL_COMPILE_OPTIONS "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_pio0/sim/"]]
    return $design_files
  }
  
  proc get_design_files {USER_DEFINED_COMPILE_OPTIONS USER_DEFINED_VERILOG_COMPILE_OPTIONS USER_DEFINED_VHDL_COMPILE_OPTIONS QSYS_SIMDIR QUARTUS_INSTALL_DIR} {
    set design_files [list]
    set design_files [concat $design_files [pcie_ed_sim_resetIP::get_design_files $USER_DEFINED_COMPILE_OPTIONS $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_VHDL_COMPILE_OPTIONS "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_resetIP/sim/" "$QUARTUS_INSTALL_DIR"]]
    set design_files [concat $design_files [pcie_ed_sim_dut::get_design_files $USER_DEFINED_COMPILE_OPTIONS $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_VHDL_COMPILE_OPTIONS "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_dut/sim/" "$QUARTUS_INSTALL_DIR"]]
    set design_files [concat $design_files [pcie_ed_sim_MEM0::get_design_files $USER_DEFINED_COMPILE_OPTIONS $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_VHDL_COMPILE_OPTIONS "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_MEM0/sim/" "$QUARTUS_INSTALL_DIR"]]
    set design_files [concat $design_files [pcie_ed_sim_pio0::get_design_files $USER_DEFINED_COMPILE_OPTIONS $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_VHDL_COMPILE_OPTIONS "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_pio0/sim/" "$QUARTUS_INSTALL_DIR"]]
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_master_translator_193/sim/pcie_ed_sim_altera_merlin_master_translator_193_lgcew2q.sv\"  -work altera_merlin_master_translator_193 -cdslib  ./cds_libs/altera_merlin_master_translator_193.cds.lib"    
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_slave_translator_191/sim/pcie_ed_sim_altera_merlin_slave_translator_191_xg7rzxi.sv\"  -work altera_merlin_slave_translator_191 -cdslib  ./cds_libs/altera_merlin_slave_translator_191.cds.lib"        
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_master_agent_1940/sim/pcie_ed_sim_altera_merlin_master_agent_1940_6g6vaja.sv\"  -work altera_merlin_master_agent_1940 -cdslib  ./cds_libs/altera_merlin_master_agent_1940.cds.lib"                    
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_slave_agent_1930/sim/pcie_ed_sim_altera_merlin_slave_agent_1930_jxauz3i.sv\"  -work altera_merlin_slave_agent_1930 -cdslib  ./cds_libs/altera_merlin_slave_agent_1930.cds.lib"                        
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_slave_agent_1930/sim/altera_merlin_burst_uncompressor.sv\"  -work altera_merlin_slave_agent_1930 -cdslib  ./cds_libs/altera_merlin_slave_agent_1930.cds.lib"                                          
    lappend design_files "xmvlog -zlib 1 $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_avalon_sc_fifo_1932/sim/pcie_ed_sim_altera_avalon_sc_fifo_1932_22gxxgi.v\"  -work altera_avalon_sc_fifo_1932 -cdslib  ./cds_libs/altera_avalon_sc_fifo_1932.cds.lib"                                             
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_router_1921/sim/pcie_ed_sim_altera_merlin_router_1921_kkms2ta.sv\"  -work altera_merlin_router_1921 -cdslib  ./cds_libs/altera_merlin_router_1921.cds.lib"                                            
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_router_1921/sim/pcie_ed_sim_altera_merlin_router_1921_cyiabuy.sv\"  -work altera_merlin_router_1921 -cdslib  ./cds_libs/altera_merlin_router_1921.cds.lib"                                            
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_avalon_st_pipeline_stage_1930/sim/pcie_ed_sim_altera_avalon_st_pipeline_stage_1930_oiupeiq.sv\"  -work altera_avalon_st_pipeline_stage_1930 -cdslib  ./cds_libs/altera_avalon_st_pipeline_stage_1930.cds.lib"
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_avalon_st_pipeline_stage_1930/sim/altera_avalon_st_pipeline_base.v\"  -work altera_avalon_st_pipeline_stage_1930 -cdslib  ./cds_libs/altera_avalon_st_pipeline_stage_1930.cds.lib"                           
    lappend design_files "xmvlog -zlib 1 -compcnfg $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_burst_adapter_1940/sim/pcie_ed_sim_altera_merlin_burst_adapter_altera_avalon_st_pipeline_stage_1940_rbtlqui.v\"  -work altera_merlin_burst_adapter_1940"                                        
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_burst_adapter_1940/sim/pcie_ed_sim_altera_merlin_burst_adapter_1940_l4xxz2i.sv\"  -work altera_merlin_burst_adapter_1940 -cdslib  ./cds_libs/altera_merlin_burst_adapter_1940.cds.lib"                
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_burst_adapter_1940/sim/altera_merlin_burst_adapter_uncmpr.sv\"  -work altera_merlin_burst_adapter_1940 -cdslib  ./cds_libs/altera_merlin_burst_adapter_1940.cds.lib"                                  
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_burst_adapter_1940/sim/altera_merlin_burst_adapter_13_1.sv\"  -work altera_merlin_burst_adapter_1940 -cdslib  ./cds_libs/altera_merlin_burst_adapter_1940.cds.lib"                                    
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_burst_adapter_1940/sim/altera_merlin_burst_adapter_new.sv\"  -work altera_merlin_burst_adapter_1940 -cdslib  ./cds_libs/altera_merlin_burst_adapter_1940.cds.lib"                                     
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_burst_adapter_1940/sim/altera_incr_burst_converter.sv\"  -work altera_merlin_burst_adapter_1940 -cdslib  ./cds_libs/altera_merlin_burst_adapter_1940.cds.lib"                                         
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_burst_adapter_1940/sim/altera_wrap_burst_converter.sv\"  -work altera_merlin_burst_adapter_1940 -cdslib  ./cds_libs/altera_merlin_burst_adapter_1940.cds.lib"                                         
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_burst_adapter_1940/sim/altera_default_burst_converter.sv\"  -work altera_merlin_burst_adapter_1940 -cdslib  ./cds_libs/altera_merlin_burst_adapter_1940.cds.lib"                                      
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_burst_adapter_1940/sim/altera_merlin_address_alignment.sv\"  -work altera_merlin_burst_adapter_1940 -cdslib  ./cds_libs/altera_merlin_burst_adapter_1940.cds.lib"                                     
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_demultiplexer_1921/sim/pcie_ed_sim_altera_merlin_demultiplexer_1921_67aaezy.sv\"  -work altera_merlin_demultiplexer_1921 -cdslib  ./cds_libs/altera_merlin_demultiplexer_1921.cds.lib"                
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_multiplexer_1922/sim/pcie_ed_sim_altera_merlin_multiplexer_1922_5gztedi.sv\"  -work altera_merlin_multiplexer_1922 -cdslib  ./cds_libs/altera_merlin_multiplexer_1922.cds.lib"                        
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_multiplexer_1922/sim/altera_merlin_arbitrator.sv\"  -work altera_merlin_multiplexer_1922 -cdslib  ./cds_libs/altera_merlin_multiplexer_1922.cds.lib"                                                  
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_multiplexer_1922/sim/pcie_ed_sim_altera_merlin_multiplexer_1922_7hqlgjq.sv\"  -work altera_merlin_multiplexer_1922 -cdslib  ./cds_libs/altera_merlin_multiplexer_1922.cds.lib"                        
    lappend design_files "xmvlog -zlib 1 -sv $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_merlin_multiplexer_1922/sim/altera_merlin_arbitrator.sv\"  -work altera_merlin_multiplexer_1922 -cdslib  ./cds_libs/altera_merlin_multiplexer_1922.cds.lib"                                                  
    lappend design_files "xmvlog -zlib 1 -compcnfg $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_mm_interconnect_1920/sim/pcie_ed_sim_altera_mm_interconnect_1920_caek7yq.v\"  -work altera_mm_interconnect_1920"                                                                                       
    lappend design_files "xmvlog -zlib 1 $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_reset_controller_1924/sim/altera_reset_controller.v\"  -work altera_reset_controller_1924 -cdslib  ./cds_libs/altera_reset_controller_1924.cds.lib"                                                              
    lappend design_files "xmvlog -zlib 1 $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/../altera_reset_controller_1924/sim/altera_reset_synchronizer.v\"  -work altera_reset_controller_1924 -cdslib  ./cds_libs/altera_reset_controller_1924.cds.lib"                                                            
    lappend design_files "xmvlog -zlib 1 -compcnfg $USER_DEFINED_VERILOG_COMPILE_OPTIONS $USER_DEFINED_COMPILE_OPTIONS  \"$QSYS_SIMDIR/pcie_ed_sim.v\"  -work pcie_ed_sim"                                                                                                                                                                              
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
    append ELAB_OPTIONS [get_non_duplicate_elab_option $ELAB_OPTIONS [pcie_ed_sim_resetIP::get_elab_options $SIMULATOR_TOOL_BITNESS]]
    append ELAB_OPTIONS [get_non_duplicate_elab_option $ELAB_OPTIONS [pcie_ed_sim_dut::get_elab_options $SIMULATOR_TOOL_BITNESS]]
    append ELAB_OPTIONS [get_non_duplicate_elab_option $ELAB_OPTIONS [pcie_ed_sim_MEM0::get_elab_options $SIMULATOR_TOOL_BITNESS]]
    append ELAB_OPTIONS [get_non_duplicate_elab_option $ELAB_OPTIONS [pcie_ed_sim_pio0::get_elab_options $SIMULATOR_TOOL_BITNESS]]
    if ![ string match "bit_64" $SIMULATOR_TOOL_BITNESS ] {
    } else {
    }
    return $ELAB_OPTIONS
  }
  
  
  proc get_sim_options {SIMULATOR_TOOL_BITNESS} {
    set SIM_OPTIONS ""
    append SIM_OPTIONS [pcie_ed_sim_resetIP::get_sim_options $SIMULATOR_TOOL_BITNESS]
    append SIM_OPTIONS [pcie_ed_sim_dut::get_sim_options $SIMULATOR_TOOL_BITNESS]
    append SIM_OPTIONS [pcie_ed_sim_MEM0::get_sim_options $SIMULATOR_TOOL_BITNESS]
    append SIM_OPTIONS [pcie_ed_sim_pio0::get_sim_options $SIMULATOR_TOOL_BITNESS]
    if ![ string match "bit_64" $SIMULATOR_TOOL_BITNESS ] {
    } else {
    }
    return $SIM_OPTIONS
  }
  
  
  proc get_env_variables {SIMULATOR_TOOL_BITNESS} {
    set ENV_VARIABLES [dict create]
    set LD_LIBRARY_PATH [dict create]
    set LD_LIBRARY_PATH [dict merge $LD_LIBRARY_PATH [dict get [pcie_ed_sim_resetIP::get_env_variables $SIMULATOR_TOOL_BITNESS] "LD_LIBRARY_PATH"]]
    set LD_LIBRARY_PATH [dict merge $LD_LIBRARY_PATH [dict get [pcie_ed_sim_dut::get_env_variables $SIMULATOR_TOOL_BITNESS] "LD_LIBRARY_PATH"]]
    set LD_LIBRARY_PATH [dict merge $LD_LIBRARY_PATH [dict get [pcie_ed_sim_MEM0::get_env_variables $SIMULATOR_TOOL_BITNESS] "LD_LIBRARY_PATH"]]
    set LD_LIBRARY_PATH [dict merge $LD_LIBRARY_PATH [dict get [pcie_ed_sim_pio0::get_env_variables $SIMULATOR_TOOL_BITNESS] "LD_LIBRARY_PATH"]]
    dict set ENV_VARIABLES "LD_LIBRARY_PATH" $LD_LIBRARY_PATH
    if ![ string match "bit_64" $SIMULATOR_TOOL_BITNESS ] {
    } else {
    }
    return $ENV_VARIABLES
  }
  
  
  proc get_dpi_libraries {QSYS_SIMDIR} {
    set libraries [dict create]
    set libraries [dict merge $libraries [pcie_ed_sim_resetIP::get_dpi_libraries "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_resetIP/sim/"]]
    set libraries [dict merge $libraries [pcie_ed_sim_dut::get_dpi_libraries "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_dut/sim/"]]
    set libraries [dict merge $libraries [pcie_ed_sim_MEM0::get_dpi_libraries "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_MEM0/sim/"]]
    set libraries [dict merge $libraries [pcie_ed_sim_pio0::get_dpi_libraries "$QSYS_SIMDIR/../../ip/pcie_ed_sim/pcie_ed_sim_pio0/sim/"]]
    
    return $libraries
  }
  
}
