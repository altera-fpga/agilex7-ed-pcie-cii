// (C) 2001-2025 Altera Corporation. All rights reserved.
// Your use of Altera Corporation's design tools, logic functions and other 
// software and tools, and its AMPP partner logic functions, and any output 
// files from any of the foregoing (including device programming or simulation 
// files), and any associated documentation or information are expressly subject 
// to the terms and conditions of the Altera Program License Subscription 
// Agreement, Altera IP License Agreement, or other applicable 
// license agreement, including, without limitation, that your use is for the 
// sole purpose of programming logic devices manufactured by Altera and sold by 
// Altera or its authorized distributors.  Please refer to the applicable 
// agreement for further details.


// $Id: //acds/main/ip/pgm/altera_nd_mailbox_avst_adap/altera_nd_mailbox_avst_adap.sv#2 $
// $Revision: #2 $
// $Date: 2015/10/19 $
// $Author: tgngo $


`timescale 1ns / 1ns

module  altera_s10_configuration_clock
    ( 
    clkout
    );

    parameter DEVICE_FAMILY   = " Stratix 10";
    
    output   clkout;
    
    localparam CLOCK_PERIOD = 4;
    localparam HALF_CLOCK_PERIOD = CLOCK_PERIOD/2;

    reg  wire_clkout;
    
    assign clkout = wire_clkout;
    
    initial begin
        wire_clkout <= 1'b1;
        forever #HALF_CLOCK_PERIOD wire_clkout <= ~wire_clkout; // most efficient method for sim speed      
    end
    
endmodule //altera_int_osc
//VALID FILE
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "XKVI+O6izDmnuQM+5LgaAoZdpMAW7nEwhzvPkgEomTZHng7+AlZZjAn+1aV5JgCekvOGD/AjVjW5fsxGQI21IQrUdIH+SiihFjpSmpSYvnCwgYkc4TVbv5URhCfh1+OxA5jwzC5HPGlOrA9FA+BhhSTsRx6mP2g9MG+tOMeIaU1HdmlSzzzt3O/2ONV2efL5pt1w6fqRYeG9xrZwFwn9F5ZWnJtM4pHqk38rSILZlh0Ula5lZFFZ7WYqO/0Cd/z0kVKoAcsKomeX3w7TDvBwhQj6GWCU0aQhKwvfW+OEUdR7BfmI35DN9aqDJ4bHMe/xgXR3GcEHrX48MVVB6Rm3Y9PBI9VQ/jxajwEA6dDJ4Xb0h8105DheDj18px5xpUObO8lwvaYdrofELfEVNNMlopQj0wg74+ExdMh8aNcAMZh5V+ipyoRdE5mMUTZJu86Ok0mChFldYuWHODvawZwOvIvGxvo/X8W9Ir/d+qvuXNe2pqic+xbb2s1iDyFXBKLFYO0g0F7Qg1uNfC557h2bq8PtcFdCyIo8DrQD5b5oWvC4MJc/Ju49BPjZc7lk0H0DeMmmjKWXLC4Y2a26NruTo9wVktF4Tx3H9mh9z4QmveQfmgHeMmf59SB+HSgUE0no0jx6t5jKoj+qFWS91o+mTY92YRgpqQznJ/KiUTNS4LFssJN/jVyDG22DE7FDeffPI9Jxps3wWI+fHSqcnoURmpczOiF1zsUFR1mEtgzJLaqj3zvuoJdpcbPvMAqw+v/ykyF6A2kULuKuhLcaepJjxNonEmUB9yD02+gTAiUMq/m3XxlhtpL21YKoPfpDoXTqiTaG2b4FAd8kAxiT8YsRcSo52ZXaAgHFlM3HHM8FV/v5qIWLayNDtt5c8AgWYzVacOmbviZMS0Dx0Jo7fPBNixL0XIfCi6vL8y/w/Qo0zmfM7K3SFBbFX5IFrMffZ+KtrgreeUNcLXXJpTcxD4zBVrLhRdLJVuFLB40Cs8/pew/9SXbcqcI9ZrscQWjWBkRw"
`endif