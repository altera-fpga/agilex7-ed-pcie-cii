/*******************************************************************************
*
* Copyright (C) 2024 Intel Corporation
* 
* This code and the related documents are Intel copyrighted materials, and 
* your use of them is governed by the express license under which they were 
* provided to you ("License"). Unless the License provides otherwise, you may 
* not use, modify, copy, publish, distribute, disclose or transmit this 
* code or the related documents without Intel's prior written permission.
*
* This code and the related documents are provided as is, with no express 
* or implied warranties, other than those that are expressly stated in the 
* License.
*
*******************************************************************************/
// Top level testbench for Avery BFM simulation with pcie_ed

`timescale 1ps/1ps

`include "apci_defines.svh"
`include "../avery_tb/apcie_top_rtile_pipe_defines_x16.svh"

module apci_top;

import avery_pkg::*;
import apci_pkg::*;
import apci_pkg_test::*;

apci_device rc;

`ifndef APCI_NUM_LANES
    `define APCI_NUM_LANES 16
`endif
`ifndef APCI_COMMON_CLOCK
    `define APCI_COMMON_CLOCK 0
`endif
`ifndef APCI_PCLK_AS_PHY_INPUT
    `define APCI_PCLK_AS_PHY_INPUT 1
`endif
`ifndef APCI_DYNAMIC_PRESET_COEF_UPDATES
    `define APCI_DYNAMIC_PRESET_COEF_UPDATES 0
`endif
`ifndef APCI_SERDES_MODE
    `define APCI_SERDES_MODE 1
`endif
`ifndef APCI_COMMON_MODE_V
    `define APCI_COMMON_MODE_V 'hz
`endif
`ifndef APCI_GEN1_DW
    `define APCI_GEN1_DW APCI_Width_8bit
`endif
`ifndef APCI_GEN2_DW
    `define APCI_GEN2_DW APCI_Width_8bit
`endif
`ifndef APCI_GEN3_DW
    `define APCI_GEN3_DW APCI_Width_32bit
`endif
`ifndef APCI_GEN4_DW
    `define APCI_GEN4_DW APCI_Width_32bit
`endif
`ifndef APCI_GEN5_DW
    `define APCI_GEN5_DW APCI_Width_32bit
`endif
`ifndef APCI_GEN6_DW
    `define APCI_GEN6_DW APCI_Width_32bit
`endif
`ifndef APCI_CCIX_20G_DW
    `define APCI_CCIX_20G_DW APCI_Width_8bit
`endif
`ifndef APCI_CCIX_25G_DW
    `define APCI_CCIX_25G_DW APCI_Width_8bit
`endif
`ifndef APCI_GEN1_CLK
    `define APCI_GEN1_CLK APCI_Pclk_250Mhz
`endif
`ifndef APCI_GEN2_CLK
    `define APCI_GEN2_CLK APCI_Pclk_250Mhz
`endif
`ifndef APCI_GEN3_CLK
    `define APCI_GEN3_CLK APCI_Pclk_250Mhz
`endif
`ifndef APCI_GEN4_CLK
    `define APCI_GEN4_CLK APCI_Pclk_500Mhz
`endif
`ifndef APCI_GEN5_CLK
    `define APCI_GEN5_CLK APCI_Pclk_1000Mhz
`endif
`ifndef APCI_GEN6_CLK
    `define APCI_GEN6_CLK APCI_Pclk_2000Mhz
`endif
`ifndef APCI_CCIX_20G_CLK
    `define APCI_CCIX_20G_CLK APCI_CCIX_Pclk_2500Mhz
`endif
`ifndef APCI_CCIX_25G_CLK
    `define APCI_CCIX_25G_CLK APCI_CCIX_Pclk_3125Mhz
`endif
`ifndef APCI_MAX_DATA_WIDTH
    `define APCI_MAX_DATA_WIDTH APCI_Width_32bit
`endif
// `ifndef APCI_DUMP_FSDB
//     `define APCI_DUMP_FSDB
// `endif

`ifdef APCI_FIXED_WIDTH
    parameter GEN1_W   = APCI_Width_32bit;
    parameter GEN2_W   = APCI_Width_32bit;
    parameter GEN3_W   = APCI_Width_32bit;
    parameter GEN4_W   = APCI_Width_32bit;
    parameter GEN5_W   = APCI_Width_32bit;
    parameter GEN6_W   = APCI_Width_32bit;
    parameter CCIX_20G_W = APCI_Width_32bit;
    parameter CCIX_25G_W = APCI_Width_32bit;
    parameter GEN1_CLK = APCI_Pclk_62_5Mhz; // 62.5M
    parameter GEN2_CLK = APCI_Pclk_125Mhz;  // 125M
    parameter GEN3_CLK = APCI_Pclk_250Mhz;  // 250M
    parameter GEN4_CLK = APCI_Pclk_500Mhz;  // 500M
    parameter GEN5_CLK = APCI_Pclk_1000Mhz; // 1000M
    parameter GEN6_CLK = APCI_Pclk_2000Mhz; // 2000M
    parameter CCIX_20G_CLK = APCI_CCIX_Pclk_625Mhz; // 625M
    parameter CCIX_25G_CLK = APCI_CCIX_Pclk_781_25Mhz; // 781.25M
`else // fixed  clock
    parameter GEN1_W   = `APCI_GEN1_DW;
    parameter GEN2_W   = `APCI_GEN2_DW;
    parameter GEN3_W   = `APCI_GEN3_DW;
    parameter GEN4_W   = `APCI_GEN4_DW;
    parameter GEN5_W   = `APCI_GEN5_DW;
    parameter GEN6_W   = `APCI_GEN6_DW;
    parameter CCIX_20G_W = `APCI_CCIX_20G_DW;
    parameter CCIX_25G_W = `APCI_CCIX_25G_DW;
    parameter GEN1_CLK = `APCI_GEN1_CLK; 
    parameter GEN2_CLK = `APCI_GEN2_CLK;
    parameter GEN3_CLK = `APCI_GEN3_CLK;
    parameter GEN4_CLK = `APCI_GEN4_CLK; 
    parameter GEN5_CLK = `APCI_GEN5_CLK; 
    parameter GEN6_CLK = `APCI_GEN6_CLK; 
    parameter CCIX_20G_CLK = `APCI_CCIX_20G_CLK;
    parameter CCIX_25G_CLK = `APCI_CCIX_25G_CLK;
`endif

apci_pipe_intf rc_pif[`APCI_NUM_LANES]();
apci_pipe_intf ep_pif[`APCI_NUM_LANES]();

generate
    for (genvar i = 0; i < `APCI_NUM_LANES; i++) begin
        initial begin
            ep_pif[i].PclkChangeOk_for_Rate = 1'b1; // non-pipe signal: 1: enable PclkChangeOk/PclkChangeAck handshake for case: Rate(Change) Width(Stable) PCLK Rate(Stable)
            ep_pif[i].PclkChangeOk_for_Width = 1'b1; // non-pipe signal: 1: enable PclkChangeOk/PclkChangeAck handshake for case: Rate(Change) Width(Change) PCLK Rate(Stable)
        end
    end
endgenerate

	
// //--------------------------------INTEL - AVERY integration------------------------------------
// instantiate pcie_ed
//`include "./../../avery_tb/dut_pcie_ed_inst.v"
`include "dut_pcie_ed_inst.v"

	//---------------------------------------------------------------------------
	//Instantiate Avery MPIPE BOX
	//---------------------------------------------------------------------------
    apci_mpipe_box #(
	.COMMON_CLOCK          ( `APCI_COMMON_CLOCK),
	//.COMMON_MODE_V	       ( `APCI_COMMON_MODE_V),
	.PCLK_AS_PHY_INPUT     ( `APCI_PCLK_AS_PHY_INPUT),
	.DYNAMIC_PRESET_COEF_UPDATES ( `APCI_DYNAMIC_PRESET_COEF_UPDATES),
	.MAX_DATA_WIDTH	       ( `APCI_MAX_DATA_WIDTH),

	.A_SERDES_MODE         ( `APCI_SERDES_MODE),
	.A_NUM_LANES           ( `APCI_NUM_LANES),
	.A_GEN1_DATA_WIDTH     ( GEN1_W  ),
	.A_GEN2_DATA_WIDTH     ( GEN2_W  ),
	.A_GEN3_DATA_WIDTH     ( GEN3_W  ),
	.A_GEN4_DATA_WIDTH     ( GEN4_W  ),
	.A_GEN5_DATA_WIDTH     ( GEN5_W  ),
	.A_GEN6_DATA_WIDTH     ( GEN6_W  ),
	.A_CCIX_20G_DATA_WIDTH ( CCIX_20G_W  ),
	.A_CCIX_25G_DATA_WIDTH ( CCIX_25G_W  ),
	.A_GEN1_CLOCK_RATE     ( GEN1_CLK),
	.A_GEN2_CLOCK_RATE     ( GEN2_CLK),  //  1: 125, 2: 250 Mhz, 3: 500Mhs
	.A_GEN3_CLOCK_RATE     ( GEN3_CLK),
	.A_GEN4_CLOCK_RATE     ( GEN4_CLK),
	.A_GEN5_CLOCK_RATE     ( GEN5_CLK),
	.A_GEN6_CLOCK_RATE     ( GEN6_CLK),
	.A_CCIX_20G_CLOCK_RATE ( CCIX_20G_CLK),
	.A_CCIX_25G_CLOCK_RATE ( CCIX_25G_CLK),

	.B_SERDES_MODE         ( `APCI_SERDES_MODE),
	.B_NUM_LANES           ( `APCI_NUM_LANES),
	.B_GEN1_DATA_WIDTH     ( GEN1_W  ),
	.B_GEN2_DATA_WIDTH     ( GEN2_W  ),
	.B_GEN3_DATA_WIDTH     ( GEN3_W  ),
	.B_GEN4_DATA_WIDTH     ( GEN4_W  ),
	.B_GEN5_DATA_WIDTH     ( GEN5_W  ),
	.B_GEN6_DATA_WIDTH     ( GEN6_W  ),
	.B_CCIX_20G_DATA_WIDTH ( CCIX_20G_W  ),
	.B_CCIX_25G_DATA_WIDTH ( CCIX_25G_W  ),
	.B_GEN1_CLOCK_RATE     ( GEN1_CLK),
	.B_GEN2_CLOCK_RATE     ( GEN2_CLK),
	.B_GEN3_CLOCK_RATE     ( GEN3_CLK),
	.B_GEN4_CLOCK_RATE     ( GEN4_CLK),
	.B_GEN5_CLOCK_RATE     ( GEN5_CLK),
	.B_GEN6_CLOCK_RATE     ( GEN6_CLK),
	.B_CCIX_20G_CLOCK_RATE ( CCIX_20G_CLK),
	.B_CCIX_25G_CLOCK_RATE ( CCIX_25G_CLK)
    ) mpipe_box(
	rc_pif,
	ep_pif
    );

// Connection between PHY BFM and R_Tile in PIPE interface -- START
`PCIE_TB_AVERY_PIPE_CONNECTIONS(ep_pif)
// Connection between PHY BFM and R_Tile in PIPE interface -- END


initial begin
    rc  = new("rc",  null, APCI_DEVICE_rc, 1);
    rc.assign_vi (0, rc_pif);
    rc.cfg_info.speed_sup              = 5; // RC supporting Gen5 
    
    rc.port_set_tracker(-1, "cfg", 0);
    rc.port_set_tracker(-1, "tl" , 1);
    rc.port_set_tracker(-1, "dll", 1);
    rc.port_set_tracker(-1, "phy", 1);


    #10ps;  // delay to allow overwrite testcase setting

    rc.cfg_info.modcp128b_set_tx_cnt	   = 4;     // for testing purpose, shorten the pattern 
    rc.cfg_info.modcp128b_lidl_tx_cnt	   = 8;     // for testing purpose, shorten the pattern
    rc.cfg_info.SRIS_modcp_set_tx_cnt	   = 4;     // for testing purpose, shorten the pattern
    rc.cfg_info.modcp1b1b_set_tx_cnt	   = 4;     // for testing purpose, shorten the pattern
    rc.cfg_info.modcp1b1b_lidl_tx_cnt      = 8;     // for testing purpose, shorten the pattern
    rc.cfg_info.idle_to_rlock_cnt   	   = 16;    // for testing purpose, shorten the pattern 

    rc.cfg_info.detect_quiet_timeout = 0;
    rc.cfg_info.polling_active_timeout = 500us;
    rc.cfg_info.max_performance = 1;		// performance


    rc.set("start_bfm", 1);
    rc.wait_event("bfm_started");
    $display("transitioned to start of bfm %t",$time);
    $system("date > WC_start_of_bfm.txt");
    wait (apci_top.u_pcie_ed_sim.dut.pin_perst_n === 1);
    $display("dut.pin_perst_n transitioned at %t", $time);  // Simulation Time
    $system("date > WC_pin_perst_n.txt");                   // Wallclock Time 
    wait (apci_top.u_pcie_ed_sim.dut.p0_reset_status_n === 1);
    $display("dut.p0_reset_status_n transitioned at %t", $time);  // Simulation Time
    $system("date > WC_p0_reset_status_n.txt");                   // Wallclock Time 
    wait (apci_top.u_pcie_ed_sim.dut.p0_link_up_o === 1);
    $display("dut.p0_link_up_o transitioned at %t", $time);  // Simulation Time
    $system("date > WC_p0_link_up_o.txt");      
    wait (apci_top.u_pcie_ed_sim.dut.p0_dl_up_o === 1);
    $display("dut.p0_dl_up_o transitioned at %t", $time);  // Simulation Time
    $system("date > WC_p0_dl_up_o.txt");      

    rc.set("auto_speedup",       1);                //  Always speed up, DUT will request the speed up as well
    //rc.set("skip_equal_phase23", 1);                //  Always skip equalization phase 2/3, faster
    rc.set("skip_equal_all", 1);                    // Skip entire equalization process 
    rc.port_set(-1, "enable_precoding", 0);         // Disabling precoding
    //rc.set("bus_enum_mps", 256);

end

task automatic start_test(apci_testcase_base test);
    apci_pkg_test::apci_test_select(test.test_name);
    // !! Note: user shall not put any delays inside this task !!
    // Otherwise, pre_bfm_started() could be compromised.
    rc.log.set_severity_by_id(APCI2_2n2,  AVY_WARNING);
    rc.log.set_severity_by_id(APCI_4r_4_2_6_4_4n5,  AVY_WARNING);
    fork
        begin
            wait (rc != null);
        end
        begin
            repeat(10) #100us $display("%m still waiting for rc and ep0 assigned");
            wait(0);
        end
    join_any
    disable fork;
    test.add_rc(rc);	
    test.add_bfm(rc);
    test.add_rc_app_bfm(rc); 

    if (rc && rc.get("bfm_started"))
	test_log.usage("RC shall not be started yet");
    
    test_info.serial_phy = 0;
    test.run();
endtask

initial begin
    $timeformat(-9, 3, "ns", 8);                                                                                                                
`ifdef APCI_DUMP_VCD
    $dumpfile("apci_top.vcd");
    $dumpvars(0, apci_top);
    $dumpon;
`endif
`ifdef APCI_DUMP_NC
    // need compilation arg " +access+r "
    $shm_open("apci_top.shm");
    $shm_probe(apci_top, "AMCTF");
`endif
`ifdef APCI_DUMP_VPD
    // may need -debug_pp argument
    $vcdplusmemon(); // for interface array
    $vcdplusfile("apci_top.vpd");
    $vcdpluson(0, apci_top);
`endif
`ifdef APCI_DUMP_WLF
    $wlfdumpvars(0, apci_top);
`endif
`ifdef APCI_DUMP_FSDB
    // Verdi path and PLI should be set and compiled correctly
    $fsdbDumpfile("apci_top.fsdb");
    $fsdbDumpvars(0, apci_top);
    $fsdbDumpvars("+struct");
    $fsdbDumpvars("+mda");
    $fsdbDumpon;
`endif
end

              
reg         dut_pcie_tb_npor_pin_perst_g;
reg         dut_pcie_tb_npor_pin_perst_g_rp;         
reg         dut_pcie_tb_refclk_clk_g;

assign  pin_perst_reset_n      = dut_pcie_tb_npor_pin_perst_g_rp;         
assign  refclk0_clk            = dut_pcie_tb_refclk_clk_g;
assign  refclk1_clk            = dut_pcie_tb_refclk_clk_g;
               
//---------------------------------------------------------------------------
// Generating PERST and REFCLK for R-Tile - START
//---------------------------------------------------------------------------
            
initial begin // initialize reset/refclk/pipemode 
#10ps;
    //reset DUT as well
    $display("AVERY_TB: ***************** Detected Fundamental ( Cold/ Warm) Reset, Resetting DUT ********************");
    dut_pcie_tb_refclk_clk_g = 0;
    dut_pcie_tb_npor_pin_perst_g = 1;
    dut_pcie_tb_npor_pin_perst_g_rp = 1;

    #1000ps;
    dut_pcie_tb_npor_pin_perst_g =0;
    dut_pcie_tb_npor_pin_perst_g_rp = 0;
    #203000ps;
    dut_pcie_tb_npor_pin_perst_g =1;
    #5us;
    dut_pcie_tb_npor_pin_perst_g_rp =1;
end

always begin
    if(dut_pcie_tb_npor_pin_perst_g == 1) begin
        dut_pcie_tb_refclk_clk_g = ~dut_pcie_tb_refclk_clk_g;
        #5000ps;
    end else begin
        dut_pcie_tb_refclk_clk_g = 0;
        #5000ps;
    end
end

//---------------------------------------------------------------------------
// Generating PERST and REFCLK for R-Tile - END
//---------------------------------------------------------------------------


final begin
    if (rc)
	rc.my_report("pending_trans");
end



/*	Example shows how to use apci_transaction to do memory transfer.  */
class mem_tr_test extends apci_testcase_base;
    bit [63:0] temp_addr;
    int trans_counter = 0;
    
    function new();
	    super.new("mem_tr_test");
    endfunction

    virtual task test_body();
        bit[2:0] MPS_256 = 3'b010;
        int mps, mrqs;
	    apci_device_mgr  mgrs[$];
	    apci_transaction tr_wr, tr_rd, all_trs[$];
	    apci_bar_t       mbar[$];
	    apci_cap_type1	 rc_type1_cfg = new();
        // skip EQ FAQ #92
        apci_seq_util    util = new(rc);
        util.backdoor_bfm_gen5_eq_option(APCI_LINK_BEHAV_CTRL_SKIP, {rc});

	    rc.set("enable_coverage", 0);           // disable coverage
	    // wait for all devices enumerated
	    //rc.set("bus_enum_delay_in_ns", 25e3); // 25us

        //util.set_max_payload_size(mgrs, MPS_256, mps);

        // below task in avery doc is listed as "set_highest_mps_mrqs_size()"
        // but source code task is "set_highest_mps_mrqs(output int mps_dw, output int mrqs_dw, input apci_device_mgr mgrs[$] = {});"
        //util.set_highest_mps_mrqs(mps, mrqs, mgrs); 
        //$display("USER: MAX_PAYLOAD_SIZE set to %0d DWs", mps);
        //$display("USER: MAX_READ_REQUEST set to %0d DWs", mrqs);

	    fork 
	    begin
	       rc.collect_devices(-1, mgrs);  // + ,500: wait 500 us
               $display("transitioned to done_enumeration %t",$time);
               $system("date > WC_end_of_enum.txt");
	    end
            begin
               rc.port_wait_ltssm(0, APCI_LTSSM_l0, test_info.ltssm_1ms_timeout, "Failed to enter to L0");
               $display("transitioned to ltssm L0 %t",$time);
               $system("date > WC_ltssm_l0.txt");
            end
	    join

	    // find a memory BAR in the endpoints
	    foreach (mgrs[i])  begin
	        if (mgrs[i].dev_type inside {APCI_DEVICE_ep, APCI_DEVICE_legacy_ep}) begin
                foreach (mgrs[i].finfs[j]) begin
                    apci_func_info func = mgrs[i].finfs[j];
                    if (func.mem_ranges.size > 0)
                    mbar.push_back(func.mem_ranges[0]);
                end
	        end
	    end
	    if (mbar.size == 0) begin
	        test_not_applicable = 1;
	        test_log.info("No memory BAR found in endpoint device");
	        return;
	    end 
    
       // Random memory write or read back transactions, the address is always aligned at a DWORD by default.
        foreach(mbar[i]) begin
            test_log.info($psprintf("Pick one of the bars %s", apci_sprint_bar(mbar[i])));
            
            repeat(1) begin // Number of memory write and memory read transactions. Default is 1 memWr and 1 memRd

                // mem write
	    		//#100ns; //not needed
                tr_wr = new();
                ok = tr_wr.randomize() with {
                    kind == APCI_TRANS_mem;
                    is_write           == 1;
                    addr               >= mbar[i].base;
                    //addr[7:0]          == 8'h00; // 64 DW aligned
                    (addr + length*4)  < (mbar[i].base + 1024);  //mbar[i].len (addr = byte addressable, mbar = dw addressable?)
                    length             == 16;  // 1,4,8,16, 32dw - pass,(mps = 64 bytes)
                    proc_hint          == 0;
	    	    };
	    	    assert(ok) else test_log.fatal("randomization failed"); 
    
	    	    temp_addr = tr_wr.addr;
    
	    	    if (tr_wr.is_write) begin
	    	        int k = $random;
	    	        repeat(tr_wr.length) 
	    		    tr_wr.payload.push_back(k++);
	    	    end

	    	    rc.post_transaction(tr_wr);
	            all_trs.push_back(tr_wr);
    
               $display("transitioned to start of MWr %t",$time);
               $system("date >> WC_start_of_mwr.txt");
               //mem_wr_ts = $system("date");
               //$fdisplay(fd,"%s mem_write num %0d", mem_wr_ts, trans_counter);

	    	    tr_wr = all_trs[trans_counter];
	    	    trans_counter ++;
	    	    tr_wr.wait_done(1ms, "from mem_tr_test");

	            //$display("transitioned to end of MWr %t",$time);
                //$system("date >> WC_end_of_mwr.txt");

	    	    test_log.info(tr_wr.sprint(3));
	    	    if (tr_wr.err_code != apci_transaction::OK) begin
	    	        test_log.info($psprintf("Transaction failed with %s", tr_wr.err_code.name));
	    	        test_failed = 1;
	    	        return;
	    	    end
    
	    	    // mem read
	    		//#100ns; // not needed
	    	    tr_rd = new();
	    	    ok = tr_rd.randomize() with {
	    	        kind                == APCI_TRANS_mem;
	        		is_write            == 0;
	    	        addr                == temp_addr; //mbar[i].base;
	    	        length              == 16; // 1,4,8,16dw - pass, 32dw - fail (mrqs = 1024B)
                    //first_be            == 4'hF;
                    //last_be             == 4'hF;
	    	        proc_hint           == 0;
	    	    };
	    	    assert(ok) else test_log.fatal("randomization failed");
	    	    if (tr_rd.is_write) begin
	    	        int k = $random;
	    	        repeat(tr_rd.length) 
	    		        tr_rd.payload.push_back(k++);
	    	    end
	    	    // test_log.info(tr_rd.sprint(3));
	    	    rc.post_transaction(tr_rd);
	            all_trs.push_back(tr_rd);
    
               $display("transitioned to start of MRd %t",$time);
               $system("date >> WC_start_of_mrd.txt");

	    	    tr_rd = all_trs[trans_counter];
	    	    trans_counter ++;
	    	    tr_rd.wait_done(1ms, "from mem_tr_test");	

	            $display("transitioned to end of MRd %t",$time);
               $system("date >> WC_end_of_mrd.txt");
    
	    	    test_log.info(tr_rd.sprint(3));
	    	    if (tr_rd.err_code != apci_transaction::OK) begin
	    	        test_log.info($psprintf("Transaction failed with %s", tr_rd.err_code.name));
	    	        test_failed = 1;
	    	        return;
	    	    end
	        end
	    end
        $system("date >> WC_end_sim.txt");
    endtask
endclass

initial begin
    mem_tr_test t;
    t = new();
    $system("date >> WC_start_sim.txt");
    $display("AVERY_TB: ***************** rogerand: starting R-tile Avery BFM PIPE test ********************");
    start_test(t);
end

endmodule : apci_top
