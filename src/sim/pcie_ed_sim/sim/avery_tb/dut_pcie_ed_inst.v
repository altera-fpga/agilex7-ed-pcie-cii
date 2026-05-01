    wire hip_serial_rx_n_in0;                                 
    wire hip_serial_rx_n_in1;                                 
    wire hip_serial_rx_n_in2;                                 
    wire hip_serial_rx_n_in3;                                 
    wire hip_serial_rx_n_in4;                                 
    wire hip_serial_rx_n_in5;                                 
    wire hip_serial_rx_n_in6;                                 
    wire hip_serial_rx_n_in7;                                 
    wire hip_serial_rx_n_in8;                                 
    wire hip_serial_rx_n_in9;                                 
    wire hip_serial_rx_n_in10;                                
    wire hip_serial_rx_n_in11;                                
    wire hip_serial_rx_n_in12;                                
    wire hip_serial_rx_n_in13;                                
    wire hip_serial_rx_n_in14;                                
    wire hip_serial_rx_n_in15;                                
    wire hip_serial_rx_p_in0;                                 
    wire hip_serial_rx_p_in1;                                 
    wire hip_serial_rx_p_in2;                                 
    wire hip_serial_rx_p_in3;                                 
    wire hip_serial_rx_p_in4;                                 
    wire hip_serial_rx_p_in5;                                 
    wire hip_serial_rx_p_in6;                                 
    wire hip_serial_rx_p_in7;                                 
    wire hip_serial_rx_p_in8;                                 
    wire hip_serial_rx_p_in9;                                 
    wire hip_serial_rx_p_in10;                                
    wire hip_serial_rx_p_in11;                                
    wire hip_serial_rx_p_in12;                                
    wire hip_serial_rx_p_in13;                                
    wire hip_serial_rx_p_in14;                                
    wire hip_serial_rx_p_in15;                                
    wire hip_serial_tx_n_out0;                                
    wire hip_serial_tx_n_out1;                                
    wire hip_serial_tx_n_out2;                                
    wire hip_serial_tx_n_out3;                                
    wire hip_serial_tx_n_out4;                                
    wire hip_serial_tx_n_out5;                                
    wire hip_serial_tx_n_out6;                                
    wire hip_serial_tx_n_out7;                                
    wire hip_serial_tx_n_out8;                                
    wire hip_serial_tx_n_out9;                                
    wire hip_serial_tx_n_out10;                               
    wire hip_serial_tx_n_out11;                               
    wire hip_serial_tx_n_out12;                               
    wire hip_serial_tx_n_out13;                               
    wire hip_serial_tx_n_out14;                               
    wire hip_serial_tx_n_out15;                               
    wire hip_serial_tx_p_out0;                                
    wire hip_serial_tx_p_out1;                                
    wire hip_serial_tx_p_out2;                                
    wire hip_serial_tx_p_out3;                                
    wire hip_serial_tx_p_out4;                                
    wire hip_serial_tx_p_out5;                                
    wire hip_serial_tx_p_out6;                                
    wire hip_serial_tx_p_out7;                                
    wire hip_serial_tx_p_out8;                                
    wire hip_serial_tx_p_out9;                                
    wire hip_serial_tx_p_out10;                               
    wire hip_serial_tx_p_out11;                               
    wire hip_serial_tx_p_out12;                               
    wire hip_serial_tx_p_out13;                               
    wire hip_serial_tx_p_out14;                               
    wire hip_serial_tx_p_out15;                               
    wire refclk0_clk;                                         
    wire refclk1_clk;                                         
    wire dut_fastp_pcie_p0_lane_rst_n;                           
    wire dut_fastp_pcie_p1_lane_rst_n;                           
    wire dut_fastp_pcie_p2_lane_rst_n;                           
    wire dut_fastp_pcie_p3_lane_rst_n;                           
    wire dut_fastp_pcie_l0_pipe_clk;                             
    wire dut_fastp_pcie_l1_pipe_clk;                             
    wire dut_fastp_pcie_l2_pipe_clk;                             
    wire dut_fastp_pcie_l3_pipe_clk;                             
    wire dut_fastp_pcie_l4_pipe_clk;                             
    wire dut_fastp_pcie_l5_pipe_clk;                             
    wire dut_fastp_pcie_l6_pipe_clk;                             
    wire dut_fastp_pcie_l7_pipe_clk;                             
    wire dut_fastp_pcie_l8_pipe_clk;                             
    wire dut_fastp_pcie_l9_pipe_clk;                             
    wire dut_fastp_pcie_l10_pipe_clk;                            
    wire dut_fastp_pcie_l11_pipe_clk;                            
    wire dut_fastp_pcie_l12_pipe_clk;                            
    wire dut_fastp_pcie_l13_pipe_clk;                            
    wire dut_fastp_pcie_l14_pipe_clk;                            
    wire dut_fastp_pcie_l15_pipe_clk;                            
    wire [7:0]  dut_fastp_pcie_mac_phy_ch0_messagebus_o;            
    wire [2:0]  dut_fastp_pcie_mac_phy_ch0_pclk_rate_o;             
    wire [3:0]  dut_fastp_pcie_mac_phy_ch0_powerdown_o;             
    wire [2:0]  dut_fastp_pcie_mac_phy_ch0_rate_o;                  
    wire dut_fastp_pcie_mac_phy_ch0_rxstandby_o;             
    wire [1:0]  dut_fastp_pcie_mac_phy_ch0_rxwidth_o;               
    wire [39:0] dut_fastp_pcie_mac_phy_ch0_txdata_o;                
    wire dut_fastp_pcie_mac_phy_ch0_txdatavalid_o;           
    wire dut_fastp_pcie_mac_phy_ch0_txdetectrx_loopback_o;   
    wire [3:0]  dut_fastp_pcie_mac_phy_ch0_txelecidle_o;            
    wire [1:0]  dut_fastp_pcie_mac_phy_ch0_width_o;                 
    wire dut_fastp_pcie_mac_phy_ch0_rxelecidle_disable_o;    
    wire dut_fastp_pcie_mac_phy_ch0_txcmnmode_disable_o;     
    wire dut_fastp_pcie_mac_phy_ch0_rxtermination_o;         
    wire dut_fastp_pcie_mac_phy_ch0_srisenable_o;            
    wire dut_fastp_pcie_mac_phy_ch0_pclkchangeack_o;         
    wire [7:0]  dut_fastp_pcie_phy_mac_ch0_messagebus_i;            
    wire dut_fastp_pcie_phy_mac_ch0_phystatus_i;             
    wire [39:0] dut_fastp_pcie_phy_mac_ch0_rxdata_i;                
    wire dut_fastp_pcie_phy_mac_ch0_rxelecidle_i;            
    wire dut_fastp_pcie_phy_mac_ch0_rxstandbystatus_i;       
    wire [2:0]  dut_fastp_pcie_phy_mac_ch0_rxstatus_i;              
    wire dut_fastp_pcie_phy_mac_ch0_rxvalid_i;               
    wire dut_fastp_pcie_phy_mac_ch0_pclkchangeok_i;          
    wire [7:0]  dut_fastp_pcie_mac_phy_ch1_messagebus_o;            
    wire [2:0]  dut_fastp_pcie_mac_phy_ch1_pclk_rate_o;             
    wire [3:0]  dut_fastp_pcie_mac_phy_ch1_powerdown_o;             
    wire [2:0]  dut_fastp_pcie_mac_phy_ch1_rate_o;                  
    wire dut_fastp_pcie_mac_phy_ch1_rxstandby_o;             
    wire [1:0]  dut_fastp_pcie_mac_phy_ch1_rxwidth_o;               
    wire [39:0] dut_fastp_pcie_mac_phy_ch1_txdata_o;                
    wire dut_fastp_pcie_mac_phy_ch1_txdatavalid_o;           
    wire dut_fastp_pcie_mac_phy_ch1_txdetectrx_loopback_o;   
    wire [3:0]  dut_fastp_pcie_mac_phy_ch1_txelecidle_o;            
    wire [1:0]  dut_fastp_pcie_mac_phy_ch1_width_o;                 
    wire dut_fastp_pcie_mac_phy_ch1_rxelecidle_disable_o;    
    wire dut_fastp_pcie_mac_phy_ch1_txcmnmode_disable_o;     
    wire dut_fastp_pcie_mac_phy_ch1_rxtermination_o;         
    wire dut_fastp_pcie_mac_phy_ch1_srisenable_o;            
    wire dut_fastp_pcie_mac_phy_ch1_pclkchangeack_o;         
    wire [7:0]  dut_fastp_pcie_phy_mac_ch1_messagebus_i;            
    wire dut_fastp_pcie_phy_mac_ch1_phystatus_i;             
    wire [39:0] dut_fastp_pcie_phy_mac_ch1_rxdata_i;                
    wire dut_fastp_pcie_phy_mac_ch1_rxelecidle_i;            
    wire dut_fastp_pcie_phy_mac_ch1_rxstandbystatus_i;       
    wire [2:0]  dut_fastp_pcie_phy_mac_ch1_rxstatus_i;              
    wire dut_fastp_pcie_phy_mac_ch1_rxvalid_i;               
    wire dut_fastp_pcie_phy_mac_ch1_pclkchangeok_i;          
    wire [7:0]  dut_fastp_pcie_mac_phy_ch2_messagebus_o;            
    wire [2:0]  dut_fastp_pcie_mac_phy_ch2_pclk_rate_o;             
    wire [3:0]  dut_fastp_pcie_mac_phy_ch2_powerdown_o;             
    wire [2:0]  dut_fastp_pcie_mac_phy_ch2_rate_o;                  
    wire dut_fastp_pcie_mac_phy_ch2_rxstandby_o;             
    wire [1:0]  dut_fastp_pcie_mac_phy_ch2_rxwidth_o;               
    wire [39:0] dut_fastp_pcie_mac_phy_ch2_txdata_o;                
    wire dut_fastp_pcie_mac_phy_ch2_txdatavalid_o;           
    wire dut_fastp_pcie_mac_phy_ch2_txdetectrx_loopback_o;   
    wire [3:0]  dut_fastp_pcie_mac_phy_ch2_txelecidle_o;            
    wire [1:0]  dut_fastp_pcie_mac_phy_ch2_width_o;                 
    wire dut_fastp_pcie_mac_phy_ch2_rxelecidle_disable_o;    
    wire dut_fastp_pcie_mac_phy_ch2_txcmnmode_disable_o;     
    wire dut_fastp_pcie_mac_phy_ch2_rxtermination_o;         
    wire dut_fastp_pcie_mac_phy_ch2_srisenable_o;            
    wire dut_fastp_pcie_mac_phy_ch2_pclkchangeack_o;         
    wire [7:0]  dut_fastp_pcie_phy_mac_ch2_messagebus_i;            
    wire dut_fastp_pcie_phy_mac_ch2_phystatus_i;             
    wire [39:0] dut_fastp_pcie_phy_mac_ch2_rxdata_i;                
    wire dut_fastp_pcie_phy_mac_ch2_rxelecidle_i;            
    wire dut_fastp_pcie_phy_mac_ch2_rxstandbystatus_i;       
    wire [2:0]  dut_fastp_pcie_phy_mac_ch2_rxstatus_i;              
    wire dut_fastp_pcie_phy_mac_ch2_rxvalid_i;               
    wire dut_fastp_pcie_phy_mac_ch2_pclkchangeok_i;          
    wire [7:0]  dut_fastp_pcie_mac_phy_ch3_messagebus_o;            
    wire [2:0]  dut_fastp_pcie_mac_phy_ch3_pclk_rate_o;             
    wire [3:0]  dut_fastp_pcie_mac_phy_ch3_powerdown_o;             
    wire [2:0]  dut_fastp_pcie_mac_phy_ch3_rate_o;                  
    wire dut_fastp_pcie_mac_phy_ch3_rxstandby_o;             
    wire [1:0]  dut_fastp_pcie_mac_phy_ch3_rxwidth_o;               
    wire [39:0] dut_fastp_pcie_mac_phy_ch3_txdata_o;                
    wire dut_fastp_pcie_mac_phy_ch3_txdatavalid_o;           
    wire dut_fastp_pcie_mac_phy_ch3_txdetectrx_loopback_o;   
    wire [3:0]  dut_fastp_pcie_mac_phy_ch3_txelecidle_o;            
    wire [1:0]  dut_fastp_pcie_mac_phy_ch3_width_o;                 
    wire dut_fastp_pcie_mac_phy_ch3_rxelecidle_disable_o;    
    wire dut_fastp_pcie_mac_phy_ch3_txcmnmode_disable_o;     
    wire dut_fastp_pcie_mac_phy_ch3_rxtermination_o;         
    wire dut_fastp_pcie_mac_phy_ch3_srisenable_o;            
    wire dut_fastp_pcie_mac_phy_ch3_pclkchangeack_o;         
    wire [7:0]  dut_fastp_pcie_phy_mac_ch3_messagebus_i;            
    wire dut_fastp_pcie_phy_mac_ch3_phystatus_i;             
    wire [39:0] dut_fastp_pcie_phy_mac_ch3_rxdata_i;                
    wire dut_fastp_pcie_phy_mac_ch3_rxelecidle_i;            
    wire dut_fastp_pcie_phy_mac_ch3_rxstandbystatus_i;       
    wire [2:0]  dut_fastp_pcie_phy_mac_ch3_rxstatus_i;              
    wire dut_fastp_pcie_phy_mac_ch3_rxvalid_i;               
    wire dut_fastp_pcie_phy_mac_ch3_pclkchangeok_i;          
    wire [7:0]  dut_fastp_pcie_mac_phy_ch4_messagebus_o;            
    wire [2:0]  dut_fastp_pcie_mac_phy_ch4_pclk_rate_o;             
    wire [3:0]  dut_fastp_pcie_mac_phy_ch4_powerdown_o;             
    wire [2:0]  dut_fastp_pcie_mac_phy_ch4_rate_o;                  
    wire dut_fastp_pcie_mac_phy_ch4_rxstandby_o;             
    wire [1:0]  dut_fastp_pcie_mac_phy_ch4_rxwidth_o;               
    wire [39:0] dut_fastp_pcie_mac_phy_ch4_txdata_o;                
    wire dut_fastp_pcie_mac_phy_ch4_txdatavalid_o;           
    wire dut_fastp_pcie_mac_phy_ch4_txdetectrx_loopback_o;   
    wire [3:0]  dut_fastp_pcie_mac_phy_ch4_txelecidle_o;            
    wire [1:0]  dut_fastp_pcie_mac_phy_ch4_width_o;                 
    wire dut_fastp_pcie_mac_phy_ch4_rxelecidle_disable_o;    
    wire dut_fastp_pcie_mac_phy_ch4_txcmnmode_disable_o;     
    wire dut_fastp_pcie_mac_phy_ch4_rxtermination_o;         
    wire dut_fastp_pcie_mac_phy_ch4_srisenable_o;            
    wire dut_fastp_pcie_mac_phy_ch4_pclkchangeack_o;         
    wire [7:0]  dut_fastp_pcie_phy_mac_ch4_messagebus_i;            
    wire dut_fastp_pcie_phy_mac_ch4_phystatus_i;             
    wire [39:0] dut_fastp_pcie_phy_mac_ch4_rxdata_i;                
    wire dut_fastp_pcie_phy_mac_ch4_rxelecidle_i;            
    wire dut_fastp_pcie_phy_mac_ch4_rxstandbystatus_i;       
    wire [2:0]  dut_fastp_pcie_phy_mac_ch4_rxstatus_i;              
    wire dut_fastp_pcie_phy_mac_ch4_rxvalid_i;               
    wire dut_fastp_pcie_phy_mac_ch4_pclkchangeok_i;          
    wire [7:0]  dut_fastp_pcie_mac_phy_ch5_messagebus_o;            
    wire [2:0]  dut_fastp_pcie_mac_phy_ch5_pclk_rate_o;             
    wire [3:0]  dut_fastp_pcie_mac_phy_ch5_powerdown_o;             
    wire [2:0]  dut_fastp_pcie_mac_phy_ch5_rate_o;                  
    wire dut_fastp_pcie_mac_phy_ch5_rxstandby_o;             
    wire [1:0]  dut_fastp_pcie_mac_phy_ch5_rxwidth_o;               
    wire [39:0] dut_fastp_pcie_mac_phy_ch5_txdata_o;                
    wire dut_fastp_pcie_mac_phy_ch5_txdatavalid_o;           
    wire dut_fastp_pcie_mac_phy_ch5_txdetectrx_loopback_o;   
    wire [3:0]  dut_fastp_pcie_mac_phy_ch5_txelecidle_o;            
    wire [1:0]  dut_fastp_pcie_mac_phy_ch5_width_o;                 
    wire dut_fastp_pcie_mac_phy_ch5_rxelecidle_disable_o;    
    wire dut_fastp_pcie_mac_phy_ch5_txcmnmode_disable_o;     
    wire dut_fastp_pcie_mac_phy_ch5_rxtermination_o;         
    wire dut_fastp_pcie_mac_phy_ch5_srisenable_o;            
    wire dut_fastp_pcie_mac_phy_ch5_pclkchangeack_o;         
    wire [7:0]  dut_fastp_pcie_phy_mac_ch5_messagebus_i;            
    wire dut_fastp_pcie_phy_mac_ch5_phystatus_i;             
    wire [39:0] dut_fastp_pcie_phy_mac_ch5_rxdata_i;                
    wire dut_fastp_pcie_phy_mac_ch5_rxelecidle_i;            
    wire dut_fastp_pcie_phy_mac_ch5_rxstandbystatus_i;       
    wire [2:0]  dut_fastp_pcie_phy_mac_ch5_rxstatus_i;              
    wire dut_fastp_pcie_phy_mac_ch5_rxvalid_i;               
    wire dut_fastp_pcie_phy_mac_ch5_pclkchangeok_i;          
    wire [7:0]  dut_fastp_pcie_mac_phy_ch6_messagebus_o;            
    wire [2:0]  dut_fastp_pcie_mac_phy_ch6_pclk_rate_o;             
    wire [3:0]  dut_fastp_pcie_mac_phy_ch6_powerdown_o;             
    wire [2:0]  dut_fastp_pcie_mac_phy_ch6_rate_o;                  
    wire dut_fastp_pcie_mac_phy_ch6_rxstandby_o;             
    wire [1:0]  dut_fastp_pcie_mac_phy_ch6_rxwidth_o;               
    wire [39:0] dut_fastp_pcie_mac_phy_ch6_txdata_o;                
    wire dut_fastp_pcie_mac_phy_ch6_txdatavalid_o;           
    wire dut_fastp_pcie_mac_phy_ch6_txdetectrx_loopback_o;   
    wire [3:0]  dut_fastp_pcie_mac_phy_ch6_txelecidle_o;            
    wire [1:0]  dut_fastp_pcie_mac_phy_ch6_width_o;                 
    wire dut_fastp_pcie_mac_phy_ch6_rxelecidle_disable_o;    
    wire dut_fastp_pcie_mac_phy_ch6_txcmnmode_disable_o;     
    wire dut_fastp_pcie_mac_phy_ch6_rxtermination_o;         
    wire dut_fastp_pcie_mac_phy_ch6_srisenable_o;            
    wire dut_fastp_pcie_mac_phy_ch6_pclkchangeack_o;         
    wire [7:0]  dut_fastp_pcie_phy_mac_ch6_messagebus_i;            
    wire dut_fastp_pcie_phy_mac_ch6_phystatus_i;             
    wire [39:0] dut_fastp_pcie_phy_mac_ch6_rxdata_i;                
    wire dut_fastp_pcie_phy_mac_ch6_rxelecidle_i;            
    wire dut_fastp_pcie_phy_mac_ch6_rxstandbystatus_i;       
    wire [2:0]  dut_fastp_pcie_phy_mac_ch6_rxstatus_i;              
    wire dut_fastp_pcie_phy_mac_ch6_rxvalid_i;               
    wire dut_fastp_pcie_phy_mac_ch6_pclkchangeok_i;          
    wire [7:0]  dut_fastp_pcie_mac_phy_ch7_messagebus_o;            
    wire [2:0]  dut_fastp_pcie_mac_phy_ch7_pclk_rate_o;             
    wire [3:0]  dut_fastp_pcie_mac_phy_ch7_powerdown_o;             
    wire [2:0]  dut_fastp_pcie_mac_phy_ch7_rate_o;                  
    wire dut_fastp_pcie_mac_phy_ch7_rxstandby_o;             
    wire [1:0]  dut_fastp_pcie_mac_phy_ch7_rxwidth_o;               
    wire [39:0] dut_fastp_pcie_mac_phy_ch7_txdata_o;                
    wire dut_fastp_pcie_mac_phy_ch7_txdatavalid_o;           
    wire dut_fastp_pcie_mac_phy_ch7_txdetectrx_loopback_o;   
    wire [3:0]  dut_fastp_pcie_mac_phy_ch7_txelecidle_o;            
    wire [1:0]  dut_fastp_pcie_mac_phy_ch7_width_o;                 
    wire dut_fastp_pcie_mac_phy_ch7_rxelecidle_disable_o;    
    wire dut_fastp_pcie_mac_phy_ch7_txcmnmode_disable_o;     
    wire dut_fastp_pcie_mac_phy_ch7_rxtermination_o;         
    wire dut_fastp_pcie_mac_phy_ch7_srisenable_o;            
    wire dut_fastp_pcie_mac_phy_ch7_pclkchangeack_o;         
    wire [7:0]  dut_fastp_pcie_phy_mac_ch7_messagebus_i;            
    wire dut_fastp_pcie_phy_mac_ch7_phystatus_i;             
    wire [39:0] dut_fastp_pcie_phy_mac_ch7_rxdata_i;                
    wire dut_fastp_pcie_phy_mac_ch7_rxelecidle_i;            
    wire dut_fastp_pcie_phy_mac_ch7_rxstandbystatus_i;       
    wire [2:0]  dut_fastp_pcie_phy_mac_ch7_rxstatus_i;              
    wire dut_fastp_pcie_phy_mac_ch7_rxvalid_i;               
    wire dut_fastp_pcie_phy_mac_ch7_pclkchangeok_i;          
    wire [7:0]  dut_fastp_pcie_mac_phy_ch8_messagebus_o;            
    wire [2:0]  dut_fastp_pcie_mac_phy_ch8_pclk_rate_o;             
    wire [3:0]  dut_fastp_pcie_mac_phy_ch8_powerdown_o;             
    wire [2:0]  dut_fastp_pcie_mac_phy_ch8_rate_o;                  
    wire dut_fastp_pcie_mac_phy_ch8_rxstandby_o;             
    wire [1:0]  dut_fastp_pcie_mac_phy_ch8_rxwidth_o;               
    wire [39:0] dut_fastp_pcie_mac_phy_ch8_txdata_o;                
    wire dut_fastp_pcie_mac_phy_ch8_txdatavalid_o;           
    wire dut_fastp_pcie_mac_phy_ch8_txdetectrx_loopback_o;   
    wire [3:0]  dut_fastp_pcie_mac_phy_ch8_txelecidle_o;            
    wire [1:0]  dut_fastp_pcie_mac_phy_ch8_width_o;                 
    wire dut_fastp_pcie_mac_phy_ch8_rxelecidle_disable_o;    
    wire dut_fastp_pcie_mac_phy_ch8_txcmnmode_disable_o;     
    wire dut_fastp_pcie_mac_phy_ch8_rxtermination_o;         
    wire dut_fastp_pcie_mac_phy_ch8_srisenable_o;            
    wire dut_fastp_pcie_mac_phy_ch8_pclkchangeack_o;         
    wire [7:0]  dut_fastp_pcie_phy_mac_ch8_messagebus_i;            
    wire dut_fastp_pcie_phy_mac_ch8_phystatus_i;             
    wire [39:0] dut_fastp_pcie_phy_mac_ch8_rxdata_i;                
    wire dut_fastp_pcie_phy_mac_ch8_rxelecidle_i;            
    wire dut_fastp_pcie_phy_mac_ch8_rxstandbystatus_i;       
    wire [2:0]  dut_fastp_pcie_phy_mac_ch8_rxstatus_i;              
    wire dut_fastp_pcie_phy_mac_ch8_rxvalid_i;               
    wire dut_fastp_pcie_phy_mac_ch8_pclkchangeok_i;          
    wire [7:0]  dut_fastp_pcie_mac_phy_ch9_messagebus_o;            
    wire [2:0]  dut_fastp_pcie_mac_phy_ch9_pclk_rate_o;             
    wire [3:0]  dut_fastp_pcie_mac_phy_ch9_powerdown_o;             
    wire [2:0]  dut_fastp_pcie_mac_phy_ch9_rate_o;                  
    wire dut_fastp_pcie_mac_phy_ch9_rxstandby_o;             
    wire [1:0]  dut_fastp_pcie_mac_phy_ch9_rxwidth_o;               
    wire [39:0] dut_fastp_pcie_mac_phy_ch9_txdata_o;                
    wire dut_fastp_pcie_mac_phy_ch9_txdatavalid_o;           
    wire dut_fastp_pcie_mac_phy_ch9_txdetectrx_loopback_o;   
    wire [3:0]  dut_fastp_pcie_mac_phy_ch9_txelecidle_o;            
    wire [1:0]  dut_fastp_pcie_mac_phy_ch9_width_o;                 
    wire dut_fastp_pcie_mac_phy_ch9_rxelecidle_disable_o;    
    wire dut_fastp_pcie_mac_phy_ch9_txcmnmode_disable_o;     
    wire dut_fastp_pcie_mac_phy_ch9_rxtermination_o;         
    wire dut_fastp_pcie_mac_phy_ch9_srisenable_o;            
    wire dut_fastp_pcie_mac_phy_ch9_pclkchangeack_o;         
    wire [7:0]  dut_fastp_pcie_phy_mac_ch9_messagebus_i;            
    wire dut_fastp_pcie_phy_mac_ch9_phystatus_i;             
    wire [39:0] dut_fastp_pcie_phy_mac_ch9_rxdata_i;                
    wire dut_fastp_pcie_phy_mac_ch9_rxelecidle_i;            
    wire dut_fastp_pcie_phy_mac_ch9_rxstandbystatus_i;       
    wire [2:0]  dut_fastp_pcie_phy_mac_ch9_rxstatus_i;              
    wire dut_fastp_pcie_phy_mac_ch9_rxvalid_i;               
    wire dut_fastp_pcie_phy_mac_ch9_pclkchangeok_i;          
    wire [7:0]  dut_fastp_pcie_mac_phy_ch10_messagebus_o;          
    wire [2:0]  dut_fastp_pcie_mac_phy_ch10_pclk_rate_o;           
    wire [3:0]  dut_fastp_pcie_mac_phy_ch10_powerdown_o;           
    wire [2:0]  dut_fastp_pcie_mac_phy_ch10_rate_o;                
    wire dut_fastp_pcie_mac_phy_ch10_rxstandby_o;           
    wire [1:0]  dut_fastp_pcie_mac_phy_ch10_rxwidth_o;             
    wire [39:0] dut_fastp_pcie_mac_phy_ch10_txdata_o;              
    wire dut_fastp_pcie_mac_phy_ch10_txdatavalid_o;         
    wire dut_fastp_pcie_mac_phy_ch10_txdetectrx_loopback_o; 
    wire [3:0]  dut_fastp_pcie_mac_phy_ch10_txelecidle_o;          
    wire [1:0]  dut_fastp_pcie_mac_phy_ch10_width_o;               
    wire dut_fastp_pcie_mac_phy_ch10_rxelecidle_disable_o;  
    wire dut_fastp_pcie_mac_phy_ch10_txcmnmode_disable_o;   
    wire dut_fastp_pcie_mac_phy_ch10_rxtermination_o;       
    wire dut_fastp_pcie_mac_phy_ch10_srisenable_o;          
    wire dut_fastp_pcie_mac_phy_ch10_pclkchangeack_o;       
    wire [7:0]  dut_fastp_pcie_phy_mac_ch10_messagebus_i;          
    wire dut_fastp_pcie_phy_mac_ch10_phystatus_i;           
    wire [39:0] dut_fastp_pcie_phy_mac_ch10_rxdata_i;              
    wire dut_fastp_pcie_phy_mac_ch10_rxelecidle_i;          
    wire dut_fastp_pcie_phy_mac_ch10_rxstandbystatus_i;     
    wire [2:0]  dut_fastp_pcie_phy_mac_ch10_rxstatus_i;            
    wire dut_fastp_pcie_phy_mac_ch10_rxvalid_i;             
    wire dut_fastp_pcie_phy_mac_ch10_pclkchangeok_i;        
    wire [7:0]  dut_fastp_pcie_mac_phy_ch11_messagebus_o;          
    wire [2:0]  dut_fastp_pcie_mac_phy_ch11_pclk_rate_o;           
    wire [3:0]  dut_fastp_pcie_mac_phy_ch11_powerdown_o;           
    wire [2:0]  dut_fastp_pcie_mac_phy_ch11_rate_o;                
    wire dut_fastp_pcie_mac_phy_ch11_rxstandby_o;           
    wire [1:0]  dut_fastp_pcie_mac_phy_ch11_rxwidth_o;             
    wire [39:0] dut_fastp_pcie_mac_phy_ch11_txdata_o;              
    wire dut_fastp_pcie_mac_phy_ch11_txdatavalid_o;         
    wire dut_fastp_pcie_mac_phy_ch11_txdetectrx_loopback_o; 
    wire [3:0]  dut_fastp_pcie_mac_phy_ch11_txelecidle_o;          
    wire [1:0]  dut_fastp_pcie_mac_phy_ch11_width_o;               
    wire dut_fastp_pcie_mac_phy_ch11_rxelecidle_disable_o;  
    wire dut_fastp_pcie_mac_phy_ch11_txcmnmode_disable_o;   
    wire dut_fastp_pcie_mac_phy_ch11_rxtermination_o;       
    wire dut_fastp_pcie_mac_phy_ch11_srisenable_o;          
    wire dut_fastp_pcie_mac_phy_ch11_pclkchangeack_o;       
    wire [7:0]  dut_fastp_pcie_phy_mac_ch11_messagebus_i;          
    wire dut_fastp_pcie_phy_mac_ch11_phystatus_i;           
    wire [39:0] dut_fastp_pcie_phy_mac_ch11_rxdata_i;              
    wire dut_fastp_pcie_phy_mac_ch11_rxelecidle_i;          
    wire dut_fastp_pcie_phy_mac_ch11_rxstandbystatus_i;     
    wire [2:0]  dut_fastp_pcie_phy_mac_ch11_rxstatus_i;            
    wire dut_fastp_pcie_phy_mac_ch11_rxvalid_i;             
    wire dut_fastp_pcie_phy_mac_ch11_pclkchangeok_i;        
    wire [7:0]  dut_fastp_pcie_mac_phy_ch12_messagebus_o;          
    wire [2:0]  dut_fastp_pcie_mac_phy_ch12_pclk_rate_o;           
    wire [3:0]  dut_fastp_pcie_mac_phy_ch12_powerdown_o;           
    wire [2:0]  dut_fastp_pcie_mac_phy_ch12_rate_o;                
    wire dut_fastp_pcie_mac_phy_ch12_rxstandby_o;           
    wire [1:0]  dut_fastp_pcie_mac_phy_ch12_rxwidth_o;             
    wire [39:0] dut_fastp_pcie_mac_phy_ch12_txdata_o;              
    wire dut_fastp_pcie_mac_phy_ch12_txdatavalid_o;         
    wire dut_fastp_pcie_mac_phy_ch12_txdetectrx_loopback_o; 
    wire [3:0]  dut_fastp_pcie_mac_phy_ch12_txelecidle_o;          
    wire [1:0]  dut_fastp_pcie_mac_phy_ch12_width_o;               
    wire dut_fastp_pcie_mac_phy_ch12_rxelecidle_disable_o;  
    wire dut_fastp_pcie_mac_phy_ch12_txcmnmode_disable_o;   
    wire dut_fastp_pcie_mac_phy_ch12_rxtermination_o;       
    wire dut_fastp_pcie_mac_phy_ch12_srisenable_o;          
    wire dut_fastp_pcie_mac_phy_ch12_pclkchangeack_o;       
    wire [7:0]  dut_fastp_pcie_phy_mac_ch12_messagebus_i;          
    wire dut_fastp_pcie_phy_mac_ch12_phystatus_i;           
    wire [39:0] dut_fastp_pcie_phy_mac_ch12_rxdata_i;              
    wire dut_fastp_pcie_phy_mac_ch12_rxelecidle_i;          
    wire dut_fastp_pcie_phy_mac_ch12_rxstandbystatus_i;     
    wire [2:0]  dut_fastp_pcie_phy_mac_ch12_rxstatus_i;            
    wire dut_fastp_pcie_phy_mac_ch12_rxvalid_i;             
    wire dut_fastp_pcie_phy_mac_ch12_pclkchangeok_i;        
    wire [7:0]  dut_fastp_pcie_mac_phy_ch13_messagebus_o;          
    wire [2:0]  dut_fastp_pcie_mac_phy_ch13_pclk_rate_o;           
    wire [3:0]  dut_fastp_pcie_mac_phy_ch13_powerdown_o;           
    wire [2:0]  dut_fastp_pcie_mac_phy_ch13_rate_o;                
    wire dut_fastp_pcie_mac_phy_ch13_rxstandby_o;           
    wire [1:0]  dut_fastp_pcie_mac_phy_ch13_rxwidth_o;             
    wire [39:0] dut_fastp_pcie_mac_phy_ch13_txdata_o;              
    wire dut_fastp_pcie_mac_phy_ch13_txdatavalid_o;         
    wire dut_fastp_pcie_mac_phy_ch13_txdetectrx_loopback_o; 
    wire [3:0]  dut_fastp_pcie_mac_phy_ch13_txelecidle_o;          
    wire [1:0]  dut_fastp_pcie_mac_phy_ch13_width_o;               
    wire dut_fastp_pcie_mac_phy_ch13_rxelecidle_disable_o;  
    wire dut_fastp_pcie_mac_phy_ch13_txcmnmode_disable_o;   
    wire dut_fastp_pcie_mac_phy_ch13_rxtermination_o;       
    wire dut_fastp_pcie_mac_phy_ch13_srisenable_o;          
    wire dut_fastp_pcie_mac_phy_ch13_pclkchangeack_o;       
    wire [7:0]  dut_fastp_pcie_phy_mac_ch13_messagebus_i;          
    wire dut_fastp_pcie_phy_mac_ch13_phystatus_i;           
    wire [39:0] dut_fastp_pcie_phy_mac_ch13_rxdata_i;              
    wire dut_fastp_pcie_phy_mac_ch13_rxelecidle_i;          
    wire dut_fastp_pcie_phy_mac_ch13_rxstandbystatus_i;     
    wire [2:0]  dut_fastp_pcie_phy_mac_ch13_rxstatus_i;            
    wire dut_fastp_pcie_phy_mac_ch13_rxvalid_i;             
    wire dut_fastp_pcie_phy_mac_ch13_pclkchangeok_i;        
    wire [7:0]  dut_fastp_pcie_mac_phy_ch14_messagebus_o;          
    wire [2:0]  dut_fastp_pcie_mac_phy_ch14_pclk_rate_o;           
    wire [3:0]  dut_fastp_pcie_mac_phy_ch14_powerdown_o;           
    wire [2:0]  dut_fastp_pcie_mac_phy_ch14_rate_o;                
    wire dut_fastp_pcie_mac_phy_ch14_rxstandby_o;           
    wire [1:0]  dut_fastp_pcie_mac_phy_ch14_rxwidth_o;             
    wire [39:0] dut_fastp_pcie_mac_phy_ch14_txdata_o;              
    wire dut_fastp_pcie_mac_phy_ch14_txdatavalid_o;         
    wire dut_fastp_pcie_mac_phy_ch14_txdetectrx_loopback_o; 
    wire [3:0]  dut_fastp_pcie_mac_phy_ch14_txelecidle_o;          
    wire [1:0]  dut_fastp_pcie_mac_phy_ch14_width_o;               
    wire dut_fastp_pcie_mac_phy_ch14_rxelecidle_disable_o;  
    wire dut_fastp_pcie_mac_phy_ch14_txcmnmode_disable_o;   
    wire dut_fastp_pcie_mac_phy_ch14_rxtermination_o;       
    wire dut_fastp_pcie_mac_phy_ch14_srisenable_o;          
    wire dut_fastp_pcie_mac_phy_ch14_pclkchangeack_o;       
    wire [7:0]  dut_fastp_pcie_phy_mac_ch14_messagebus_i;          
    wire dut_fastp_pcie_phy_mac_ch14_phystatus_i;           
    wire [39:0] dut_fastp_pcie_phy_mac_ch14_rxdata_i;              
    wire dut_fastp_pcie_phy_mac_ch14_rxelecidle_i;          
    wire dut_fastp_pcie_phy_mac_ch14_rxstandbystatus_i;     
    wire [2:0]  dut_fastp_pcie_phy_mac_ch14_rxstatus_i;            
    wire dut_fastp_pcie_phy_mac_ch14_rxvalid_i;             
    wire dut_fastp_pcie_phy_mac_ch14_pclkchangeok_i;        
    wire [7:0]  dut_fastp_pcie_mac_phy_ch15_messagebus_o;          
    wire [2:0]  dut_fastp_pcie_mac_phy_ch15_pclk_rate_o;           
    wire [3:0]  dut_fastp_pcie_mac_phy_ch15_powerdown_o;           
    wire [2:0]  dut_fastp_pcie_mac_phy_ch15_rate_o;                
    wire dut_fastp_pcie_mac_phy_ch15_rxstandby_o;           
    wire [1:0]  dut_fastp_pcie_mac_phy_ch15_rxwidth_o;             
    wire [39:0] dut_fastp_pcie_mac_phy_ch15_txdata_o;              
    wire dut_fastp_pcie_mac_phy_ch15_txdatavalid_o;         
    wire dut_fastp_pcie_mac_phy_ch15_txdetectrx_loopback_o; 
    wire [3:0]  dut_fastp_pcie_mac_phy_ch15_txelecidle_o;          
    wire [1:0]  dut_fastp_pcie_mac_phy_ch15_width_o;               
    wire dut_fastp_pcie_mac_phy_ch15_rxelecidle_disable_o;  
    wire dut_fastp_pcie_mac_phy_ch15_txcmnmode_disable_o;   
    wire dut_fastp_pcie_mac_phy_ch15_rxtermination_o;       
    wire dut_fastp_pcie_mac_phy_ch15_srisenable_o;          
    wire dut_fastp_pcie_mac_phy_ch15_pclkchangeack_o;       
    wire dut_fastp_pcie_phy_mac_ch15_pclkchangeok_i;        
    wire [7:0]  dut_fastp_pcie_phy_mac_ch15_messagebus_i;          
    wire dut_fastp_pcie_phy_mac_ch15_phystatus_i;           
    wire [39:0] dut_fastp_pcie_phy_mac_ch15_rxdata_i;              
    wire dut_fastp_pcie_phy_mac_ch15_rxelecidle_i;          
    wire dut_fastp_pcie_phy_mac_ch15_rxstandbystatus_i;     
    wire [2:0]  dut_fastp_pcie_phy_mac_ch15_rxstatus_i;            
    wire dut_fastp_pcie_phy_mac_ch15_rxvalid_i;             
    wire dut_fastp_pcie_phy_mac_rx0_clk_i;                       
    wire dut_fastp_pcie_phy_mac_rx1_clk_i;                       
    wire dut_fastp_pcie_phy_mac_rx2_clk_i;                       
    wire dut_fastp_pcie_phy_mac_rx3_clk_i;                       
    wire dut_fastp_pcie_phy_mac_rx4_clk_i;                       
    wire dut_fastp_pcie_phy_mac_rx5_clk_i;                       
    wire dut_fastp_pcie_phy_mac_rx6_clk_i;                       
    wire dut_fastp_pcie_phy_mac_rx7_clk_i;                       
    wire dut_fastp_pcie_phy_mac_rx8_clk_i;                       
    wire dut_fastp_pcie_phy_mac_rx9_clk_i;                       
    wire dut_fastp_pcie_phy_mac_rx10_clk_i;                      
    wire dut_fastp_pcie_phy_mac_rx11_clk_i;                      
    wire dut_fastp_pcie_phy_mac_rx12_clk_i;                      
    wire dut_fastp_pcie_phy_mac_rx13_clk_i;                      
    wire dut_fastp_pcie_phy_mac_rx14_clk_i;                      
    wire dut_fastp_pcie_phy_mac_rx15_clk_i;                      
    wire pin_perst_reset_n;

    wire        p0_cii_req;
    wire        p0_cii_hdr_poisoned;
    wire [3:0]  p0_cii_hdr_first_be;
    wire        p0_cii_wr;
    wire [9:0]  p0_cii_addr;
    wire [31:0] p0_cii_dout;
    wire        p0_cii_override_en;
    wire [31:0] p0_cii_override_din;
    wire        p0_cii_halt;

    // CII module
    cii cii (
       .clk		     (slow_clk),
       .reset_n		     (p0_slow_reset_status_n),
       .cii_req		     (p0_cii_req),
       .cii_hdr_poisoned     (p0_cii_hdr_poisoned),
       .cii_hdr_first_be     (p0_cii_hdr_first_be),
       .cii_wr               (p0_cii_wr),
       .cii_addr             (p0_cii_addr),
       .cii_dout             (p0_cii_dout),
       .cii_override_en      (p0_cii_override_en),
       .cii_override_din     (p0_cii_override_din),
       .cii_halt             (p0_cii_halt)
    );

    pcie_ed_sim u_pcie_ed_sim  (
	.slow_clk	     (slow_clk),
	.p0_slow_reset_status_n (p0_slow_reset_status_n),
        .p0_cii_req	     (p0_cii_req),
        .p0_cii_hdr_poisoned (p0_cii_hdr_poisoned),
        .p0_cii_hdr_first_be (p0_cii_hdr_first_be),
        .p0_cii_wr	     (p0_cii_wr),
        .p0_cii_addr	     (p0_cii_addr),
        .p0_cii_dout         (p0_cii_dout),
        .p0_cii_override_en  (p0_cii_override_en),
        .p0_cii_override_din (p0_cii_override_din),
        .p0_cii_halt         (p0_cii_halt),
      
        .hip_serial_rx_n_in0 (hip_serial_rx_n_in0),
        .hip_serial_rx_n_in1 (hip_serial_rx_n_in1),
        .hip_serial_rx_n_in2 (hip_serial_rx_n_in2),
        .hip_serial_rx_n_in3 (hip_serial_rx_n_in3),
        .hip_serial_rx_n_in4 (hip_serial_rx_n_in4),
        .hip_serial_rx_n_in5 (hip_serial_rx_n_in5),
        .hip_serial_rx_n_in6 (hip_serial_rx_n_in6),
        .hip_serial_rx_n_in7 (hip_serial_rx_n_in7),
        .hip_serial_rx_n_in8 (hip_serial_rx_n_in8),
        .hip_serial_rx_n_in9 (hip_serial_rx_n_in9),
        .hip_serial_rx_n_in10 (hip_serial_rx_n_in10),
        .hip_serial_rx_n_in11 (hip_serial_rx_n_in11),
        .hip_serial_rx_n_in12 (hip_serial_rx_n_in12),
        .hip_serial_rx_n_in13 (hip_serial_rx_n_in13),
        .hip_serial_rx_n_in14 (hip_serial_rx_n_in14),
        .hip_serial_rx_n_in15 (hip_serial_rx_n_in15),
        .hip_serial_rx_p_in0 (hip_serial_rx_p_in0),
        .hip_serial_rx_p_in1 (hip_serial_rx_p_in1),
        .hip_serial_rx_p_in2 (hip_serial_rx_p_in2),
        .hip_serial_rx_p_in3 (hip_serial_rx_p_in3),
        .hip_serial_rx_p_in4 (hip_serial_rx_p_in4),
        .hip_serial_rx_p_in5 (hip_serial_rx_p_in5),
        .hip_serial_rx_p_in6 (hip_serial_rx_p_in6),
        .hip_serial_rx_p_in7 (hip_serial_rx_p_in7),
        .hip_serial_rx_p_in8 (hip_serial_rx_p_in8),
        .hip_serial_rx_p_in9 (hip_serial_rx_p_in9),
        .hip_serial_rx_p_in10 (hip_serial_rx_p_in10),
        .hip_serial_rx_p_in11 (hip_serial_rx_p_in11),
        .hip_serial_rx_p_in12 (hip_serial_rx_p_in12),
        .hip_serial_rx_p_in13 (hip_serial_rx_p_in13),
        .hip_serial_rx_p_in14 (hip_serial_rx_p_in14),
        .hip_serial_rx_p_in15 (hip_serial_rx_p_in15),
        .hip_serial_tx_n_out0 (hip_serial_tx_n_out0),
        .hip_serial_tx_n_out1 (hip_serial_tx_n_out1),
        .hip_serial_tx_n_out2 (hip_serial_tx_n_out2),
        .hip_serial_tx_n_out3 (hip_serial_tx_n_out3),
        .hip_serial_tx_n_out4 (hip_serial_tx_n_out4),
        .hip_serial_tx_n_out5 (hip_serial_tx_n_out5),
        .hip_serial_tx_n_out6 (hip_serial_tx_n_out6),
        .hip_serial_tx_n_out7 (hip_serial_tx_n_out7),
        .hip_serial_tx_n_out8 (hip_serial_tx_n_out8),
        .hip_serial_tx_n_out9 (hip_serial_tx_n_out9),
        .hip_serial_tx_n_out10 (hip_serial_tx_n_out10),
        .hip_serial_tx_n_out11 (hip_serial_tx_n_out11),
        .hip_serial_tx_n_out12 (hip_serial_tx_n_out12),
        .hip_serial_tx_n_out13 (hip_serial_tx_n_out13),
        .hip_serial_tx_n_out14 (hip_serial_tx_n_out14),
        .hip_serial_tx_n_out15 (hip_serial_tx_n_out15),
        .hip_serial_tx_p_out0 (hip_serial_tx_p_out0),
        .hip_serial_tx_p_out1 (hip_serial_tx_p_out1),
        .hip_serial_tx_p_out2 (hip_serial_tx_p_out2),
        .hip_serial_tx_p_out3 (hip_serial_tx_p_out3),
        .hip_serial_tx_p_out4 (hip_serial_tx_p_out4),
        .hip_serial_tx_p_out5 (hip_serial_tx_p_out5),
        .hip_serial_tx_p_out6 (hip_serial_tx_p_out6),
        .hip_serial_tx_p_out7 (hip_serial_tx_p_out7),
        .hip_serial_tx_p_out8 (hip_serial_tx_p_out8),
        .hip_serial_tx_p_out9 (hip_serial_tx_p_out9),
        .hip_serial_tx_p_out10 (hip_serial_tx_p_out10),
        .hip_serial_tx_p_out11 (hip_serial_tx_p_out11),
        .hip_serial_tx_p_out12 (hip_serial_tx_p_out12),
        .hip_serial_tx_p_out13 (hip_serial_tx_p_out13),
        .hip_serial_tx_p_out14 (hip_serial_tx_p_out14),
        .hip_serial_tx_p_out15 (hip_serial_tx_p_out15),
        .refclk0_clk (refclk0_clk),
        .refclk1_clk (refclk1_clk),
        .fastp_pcie__p0_lane_rst_n (dut_fastp_pcie_p0_lane_rst_n),
        .fastp_pcie__p1_lane_rst_n (dut_fastp_pcie_p1_lane_rst_n),
        .fastp_pcie__p2_lane_rst_n (dut_fastp_pcie_p2_lane_rst_n),
        .fastp_pcie__p3_lane_rst_n (dut_fastp_pcie_p3_lane_rst_n),
        .fastp_pcie__l0_pipe_clk (dut_fastp_pcie_l0_pipe_clk),
        .fastp_pcie__l1_pipe_clk (dut_fastp_pcie_l1_pipe_clk),
        .fastp_pcie__l2_pipe_clk (dut_fastp_pcie_l2_pipe_clk),
        .fastp_pcie__l3_pipe_clk (dut_fastp_pcie_l3_pipe_clk),
        .fastp_pcie__l4_pipe_clk (dut_fastp_pcie_l4_pipe_clk),
        .fastp_pcie__l5_pipe_clk (dut_fastp_pcie_l5_pipe_clk),
        .fastp_pcie__l6_pipe_clk (dut_fastp_pcie_l6_pipe_clk),
        .fastp_pcie__l7_pipe_clk (dut_fastp_pcie_l7_pipe_clk),
        .fastp_pcie__l8_pipe_clk (dut_fastp_pcie_l8_pipe_clk),
        .fastp_pcie__l9_pipe_clk (dut_fastp_pcie_l9_pipe_clk),
        .fastp_pcie__l10_pipe_clk (dut_fastp_pcie_l10_pipe_clk),
        .fastp_pcie__l11_pipe_clk (dut_fastp_pcie_l11_pipe_clk),
        .fastp_pcie__l12_pipe_clk (dut_fastp_pcie_l12_pipe_clk),
        .fastp_pcie__l13_pipe_clk (dut_fastp_pcie_l13_pipe_clk),
        .fastp_pcie__l14_pipe_clk (dut_fastp_pcie_l14_pipe_clk),
        .fastp_pcie__l15_pipe_clk (dut_fastp_pcie_l15_pipe_clk),
        .fastp_pcie_mac_phy_ch0__ch0_messagebus_o (dut_fastp_pcie_mac_phy_ch0_messagebus_o),
        .fastp_pcie_mac_phy_ch0__ch0_pclk_rate_o (dut_fastp_pcie_mac_phy_ch0_pclk_rate_o),
        .fastp_pcie_mac_phy_ch0__ch0_powerdown_o (dut_fastp_pcie_mac_phy_ch0_powerdown_o),
        .fastp_pcie_mac_phy_ch0__ch0_rate_o (dut_fastp_pcie_mac_phy_ch0_rate_o),
        .fastp_pcie_mac_phy_ch0__ch0_rxstandby_o (dut_fastp_pcie_mac_phy_ch0_rxstandby_o),
        .fastp_pcie_mac_phy_ch0__ch0_rxwidth_o (dut_fastp_pcie_mac_phy_ch0_rxwidth_o),
        .fastp_pcie_mac_phy_ch0__ch0_txdata_o (dut_fastp_pcie_mac_phy_ch0_txdata_o),
        .fastp_pcie_mac_phy_ch0__ch0_txdatavalid_o (dut_fastp_pcie_mac_phy_ch0_txdatavalid_o),
        .fastp_pcie_mac_phy_ch0__ch0_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch0_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch0__ch0_txelecidle_o (dut_fastp_pcie_mac_phy_ch0_txelecidle_o),
        .fastp_pcie_mac_phy_ch0__ch0_width_o (dut_fastp_pcie_mac_phy_ch0_width_o),
        .fastp_pcie_mac_phy_ch0__ch0_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch0_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch0__ch0_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch0_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch0__ch0_rxtermination_o (dut_fastp_pcie_mac_phy_ch0_rxtermination_o),
        .fastp_pcie_mac_phy_ch0__ch0_srisenable_o (dut_fastp_pcie_mac_phy_ch0_srisenable_o),
        .fastp_pcie_mac_phy_ch0__ch0_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch0_pclkchangeack_o),
        .fastp_pcie_mac_phy_ch0__ch0_messagebus_i (dut_fastp_pcie_phy_mac_ch0_messagebus_i),
        .fastp_pcie_mac_phy_ch0__ch0_phystatus_i (dut_fastp_pcie_phy_mac_ch0_phystatus_i),
        .fastp_pcie_mac_phy_ch0__ch0_rxdata_i (dut_fastp_pcie_phy_mac_ch0_rxdata_i),
        .fastp_pcie_mac_phy_ch0__ch0_rxelecidle_i (dut_fastp_pcie_phy_mac_ch0_rxelecidle_i),
        .fastp_pcie_mac_phy_ch0__ch0_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch0_rxstandbystatus_i),
        .fastp_pcie_mac_phy_ch0__ch0_rxstatus_i (dut_fastp_pcie_phy_mac_ch0_rxstatus_i),
        .fastp_pcie_mac_phy_ch0__ch0_rxvalid_i (dut_fastp_pcie_phy_mac_ch0_rxvalid_i),
        .fastp_pcie_mac_phy_ch0__ch0_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch0_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch1__ch1_messagebus_o (dut_fastp_pcie_mac_phy_ch1_messagebus_o),
        .fastp_pcie_mac_phy_ch1__ch1_pclk_rate_o (dut_fastp_pcie_mac_phy_ch1_pclk_rate_o),
        .fastp_pcie_mac_phy_ch1__ch1_powerdown_o (dut_fastp_pcie_mac_phy_ch1_powerdown_o),
        .fastp_pcie_mac_phy_ch1__ch1_rate_o (dut_fastp_pcie_mac_phy_ch1_rate_o),
        .fastp_pcie_mac_phy_ch1__ch1_rxstandby_o (dut_fastp_pcie_mac_phy_ch1_rxstandby_o),
        .fastp_pcie_mac_phy_ch1__ch1_rxwidth_o (dut_fastp_pcie_mac_phy_ch1_rxwidth_o),
        .fastp_pcie_mac_phy_ch1__ch1_txdata_o (dut_fastp_pcie_mac_phy_ch1_txdata_o),
        .fastp_pcie_mac_phy_ch1__ch1_txdatavalid_o (dut_fastp_pcie_mac_phy_ch1_txdatavalid_o),
        .fastp_pcie_mac_phy_ch1__ch1_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch1_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch1__ch1_txelecidle_o (dut_fastp_pcie_mac_phy_ch1_txelecidle_o),
        .fastp_pcie_mac_phy_ch1__ch1_width_o (dut_fastp_pcie_mac_phy_ch1_width_o),
        .fastp_pcie_mac_phy_ch1__ch1_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch1_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch1__ch1_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch1_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch1__ch1_rxtermination_o (dut_fastp_pcie_mac_phy_ch1_rxtermination_o),
        .fastp_pcie_mac_phy_ch1__ch1_srisenable_o (dut_fastp_pcie_mac_phy_ch1_srisenable_o),
        .fastp_pcie_mac_phy_ch1__ch1_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch1_pclkchangeack_o),
        .fastp_pcie_mac_phy_ch1__ch1_messagebus_i (dut_fastp_pcie_phy_mac_ch1_messagebus_i),
        .fastp_pcie_mac_phy_ch1__ch1_phystatus_i (dut_fastp_pcie_phy_mac_ch1_phystatus_i),
        .fastp_pcie_mac_phy_ch1__ch1_rxdata_i (dut_fastp_pcie_phy_mac_ch1_rxdata_i),
        .fastp_pcie_mac_phy_ch1__ch1_rxelecidle_i (dut_fastp_pcie_phy_mac_ch1_rxelecidle_i),
        .fastp_pcie_mac_phy_ch1__ch1_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch1_rxstandbystatus_i),
        .fastp_pcie_mac_phy_ch1__ch1_rxstatus_i (dut_fastp_pcie_phy_mac_ch1_rxstatus_i),
        .fastp_pcie_mac_phy_ch1__ch1_rxvalid_i (dut_fastp_pcie_phy_mac_ch1_rxvalid_i),
        .fastp_pcie_mac_phy_ch1__ch1_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch1_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch2__ch2_messagebus_o (dut_fastp_pcie_mac_phy_ch2_messagebus_o),
        .fastp_pcie_mac_phy_ch2__ch2_pclk_rate_o (dut_fastp_pcie_mac_phy_ch2_pclk_rate_o),
        .fastp_pcie_mac_phy_ch2__ch2_powerdown_o (dut_fastp_pcie_mac_phy_ch2_powerdown_o),
        .fastp_pcie_mac_phy_ch2__ch2_rate_o (dut_fastp_pcie_mac_phy_ch2_rate_o),
        .fastp_pcie_mac_phy_ch2__ch2_rxstandby_o (dut_fastp_pcie_mac_phy_ch2_rxstandby_o),
        .fastp_pcie_mac_phy_ch2__ch2_rxwidth_o (dut_fastp_pcie_mac_phy_ch2_rxwidth_o),
        .fastp_pcie_mac_phy_ch2__ch2_txdata_o (dut_fastp_pcie_mac_phy_ch2_txdata_o),
        .fastp_pcie_mac_phy_ch2__ch2_txdatavalid_o (dut_fastp_pcie_mac_phy_ch2_txdatavalid_o),
        .fastp_pcie_mac_phy_ch2__ch2_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch2_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch2__ch2_txelecidle_o (dut_fastp_pcie_mac_phy_ch2_txelecidle_o),
        .fastp_pcie_mac_phy_ch2__ch2_width_o (dut_fastp_pcie_mac_phy_ch2_width_o),
        .fastp_pcie_mac_phy_ch2__ch2_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch2_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch2__ch2_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch2_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch2__ch2_rxtermination_o (dut_fastp_pcie_mac_phy_ch2_rxtermination_o),
        .fastp_pcie_mac_phy_ch2__ch2_srisenable_o (dut_fastp_pcie_mac_phy_ch2_srisenable_o),
        .fastp_pcie_mac_phy_ch2__ch2_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch2_pclkchangeack_o),
        .fastp_pcie_mac_phy_ch2__ch2_messagebus_i (dut_fastp_pcie_phy_mac_ch2_messagebus_i),
        .fastp_pcie_mac_phy_ch2__ch2_phystatus_i (dut_fastp_pcie_phy_mac_ch2_phystatus_i),
        .fastp_pcie_mac_phy_ch2__ch2_rxdata_i (dut_fastp_pcie_phy_mac_ch2_rxdata_i),
        .fastp_pcie_mac_phy_ch2__ch2_rxelecidle_i (dut_fastp_pcie_phy_mac_ch2_rxelecidle_i),
        .fastp_pcie_mac_phy_ch2__ch2_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch2_rxstandbystatus_i),
        .fastp_pcie_mac_phy_ch2__ch2_rxstatus_i (dut_fastp_pcie_phy_mac_ch2_rxstatus_i),
        .fastp_pcie_mac_phy_ch2__ch2_rxvalid_i (dut_fastp_pcie_phy_mac_ch2_rxvalid_i),
        .fastp_pcie_mac_phy_ch2__ch2_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch2_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch3__ch3_messagebus_o (dut_fastp_pcie_mac_phy_ch3_messagebus_o),
        .fastp_pcie_mac_phy_ch3__ch3_pclk_rate_o (dut_fastp_pcie_mac_phy_ch3_pclk_rate_o),
        .fastp_pcie_mac_phy_ch3__ch3_powerdown_o (dut_fastp_pcie_mac_phy_ch3_powerdown_o),
        .fastp_pcie_mac_phy_ch3__ch3_rate_o (dut_fastp_pcie_mac_phy_ch3_rate_o),
        .fastp_pcie_mac_phy_ch3__ch3_rxstandby_o (dut_fastp_pcie_mac_phy_ch3_rxstandby_o),
        .fastp_pcie_mac_phy_ch3__ch3_rxwidth_o (dut_fastp_pcie_mac_phy_ch3_rxwidth_o),
        .fastp_pcie_mac_phy_ch3__ch3_txdata_o (dut_fastp_pcie_mac_phy_ch3_txdata_o),
        .fastp_pcie_mac_phy_ch3__ch3_txdatavalid_o (dut_fastp_pcie_mac_phy_ch3_txdatavalid_o),
        .fastp_pcie_mac_phy_ch3__ch3_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch3_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch3__ch3_txelecidle_o (dut_fastp_pcie_mac_phy_ch3_txelecidle_o),
        .fastp_pcie_mac_phy_ch3__ch3_width_o (dut_fastp_pcie_mac_phy_ch3_width_o),
        .fastp_pcie_mac_phy_ch3__ch3_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch3_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch3__ch3_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch3_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch3__ch3_rxtermination_o (dut_fastp_pcie_mac_phy_ch3_rxtermination_o),
        .fastp_pcie_mac_phy_ch3__ch3_srisenable_o (dut_fastp_pcie_mac_phy_ch3_srisenable_o),
        .fastp_pcie_mac_phy_ch3__ch3_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch3_pclkchangeack_o),
        .fastp_pcie_mac_phy_ch3__ch3_messagebus_i (dut_fastp_pcie_phy_mac_ch3_messagebus_i),
        .fastp_pcie_mac_phy_ch3__ch3_phystatus_i (dut_fastp_pcie_phy_mac_ch3_phystatus_i),
        .fastp_pcie_mac_phy_ch3__ch3_rxdata_i (dut_fastp_pcie_phy_mac_ch3_rxdata_i),
        .fastp_pcie_mac_phy_ch3__ch3_rxelecidle_i (dut_fastp_pcie_phy_mac_ch3_rxelecidle_i),
        .fastp_pcie_mac_phy_ch3__ch3_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch3_rxstandbystatus_i),
        .fastp_pcie_mac_phy_ch3__ch3_rxstatus_i (dut_fastp_pcie_phy_mac_ch3_rxstatus_i),
        .fastp_pcie_mac_phy_ch3__ch3_rxvalid_i (dut_fastp_pcie_phy_mac_ch3_rxvalid_i),
        .fastp_pcie_mac_phy_ch3__ch3_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch3_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch4__ch4_messagebus_o (dut_fastp_pcie_mac_phy_ch4_messagebus_o),
        .fastp_pcie_mac_phy_ch4__ch4_pclk_rate_o (dut_fastp_pcie_mac_phy_ch4_pclk_rate_o),
        .fastp_pcie_mac_phy_ch4__ch4_powerdown_o (dut_fastp_pcie_mac_phy_ch4_powerdown_o),
        .fastp_pcie_mac_phy_ch4__ch4_rate_o (dut_fastp_pcie_mac_phy_ch4_rate_o),
        .fastp_pcie_mac_phy_ch4__ch4_rxstandby_o (dut_fastp_pcie_mac_phy_ch4_rxstandby_o),
        .fastp_pcie_mac_phy_ch4__ch4_rxwidth_o (dut_fastp_pcie_mac_phy_ch4_rxwidth_o),
        .fastp_pcie_mac_phy_ch4__ch4_txdata_o (dut_fastp_pcie_mac_phy_ch4_txdata_o),
        .fastp_pcie_mac_phy_ch4__ch4_txdatavalid_o (dut_fastp_pcie_mac_phy_ch4_txdatavalid_o),
        .fastp_pcie_mac_phy_ch4__ch4_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch4_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch4__ch4_txelecidle_o (dut_fastp_pcie_mac_phy_ch4_txelecidle_o),
        .fastp_pcie_mac_phy_ch4__ch4_width_o (dut_fastp_pcie_mac_phy_ch4_width_o),
        .fastp_pcie_mac_phy_ch4__ch4_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch4_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch4__ch4_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch4_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch4__ch4_rxtermination_o (dut_fastp_pcie_mac_phy_ch4_rxtermination_o),
        .fastp_pcie_mac_phy_ch4__ch4_srisenable_o (dut_fastp_pcie_mac_phy_ch4_srisenable_o),
        .fastp_pcie_mac_phy_ch4__ch4_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch4_pclkchangeack_o),
        .fastp_pcie_mac_phy_ch4__ch4_messagebus_i (dut_fastp_pcie_phy_mac_ch4_messagebus_i),
        .fastp_pcie_mac_phy_ch4__ch4_phystatus_i (dut_fastp_pcie_phy_mac_ch4_phystatus_i),
        .fastp_pcie_mac_phy_ch4__ch4_rxdata_i (dut_fastp_pcie_phy_mac_ch4_rxdata_i),
        .fastp_pcie_mac_phy_ch4__ch4_rxelecidle_i (dut_fastp_pcie_phy_mac_ch4_rxelecidle_i),
        .fastp_pcie_mac_phy_ch4__ch4_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch4_rxstandbystatus_i),
        .fastp_pcie_mac_phy_ch4__ch4_rxstatus_i (dut_fastp_pcie_phy_mac_ch4_rxstatus_i),
        .fastp_pcie_mac_phy_ch4__ch4_rxvalid_i (dut_fastp_pcie_phy_mac_ch4_rxvalid_i),
        .fastp_pcie_mac_phy_ch4__ch4_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch4_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch5__ch5_messagebus_o (dut_fastp_pcie_mac_phy_ch5_messagebus_o),
        .fastp_pcie_mac_phy_ch5__ch5_pclk_rate_o (dut_fastp_pcie_mac_phy_ch5_pclk_rate_o),
        .fastp_pcie_mac_phy_ch5__ch5_powerdown_o (dut_fastp_pcie_mac_phy_ch5_powerdown_o),
        .fastp_pcie_mac_phy_ch5__ch5_rate_o (dut_fastp_pcie_mac_phy_ch5_rate_o),
        .fastp_pcie_mac_phy_ch5__ch5_rxstandby_o (dut_fastp_pcie_mac_phy_ch5_rxstandby_o),
        .fastp_pcie_mac_phy_ch5__ch5_rxwidth_o (dut_fastp_pcie_mac_phy_ch5_rxwidth_o),
        .fastp_pcie_mac_phy_ch5__ch5_txdata_o (dut_fastp_pcie_mac_phy_ch5_txdata_o),
        .fastp_pcie_mac_phy_ch5__ch5_txdatavalid_o (dut_fastp_pcie_mac_phy_ch5_txdatavalid_o),
        .fastp_pcie_mac_phy_ch5__ch5_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch5_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch5__ch5_txelecidle_o (dut_fastp_pcie_mac_phy_ch5_txelecidle_o),
        .fastp_pcie_mac_phy_ch5__ch5_width_o (dut_fastp_pcie_mac_phy_ch5_width_o),
        .fastp_pcie_mac_phy_ch5__ch5_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch5_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch5__ch5_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch5_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch5__ch5_rxtermination_o (dut_fastp_pcie_mac_phy_ch5_rxtermination_o),
        .fastp_pcie_mac_phy_ch5__ch5_srisenable_o (dut_fastp_pcie_mac_phy_ch5_srisenable_o),
        .fastp_pcie_mac_phy_ch5__ch5_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch5_pclkchangeack_o),
        .fastp_pcie_mac_phy_ch5__ch5_messagebus_i (dut_fastp_pcie_phy_mac_ch5_messagebus_i),
        .fastp_pcie_mac_phy_ch5__ch5_phystatus_i (dut_fastp_pcie_phy_mac_ch5_phystatus_i),
        .fastp_pcie_mac_phy_ch5__ch5_rxdata_i (dut_fastp_pcie_phy_mac_ch5_rxdata_i),
        .fastp_pcie_mac_phy_ch5__ch5_rxelecidle_i (dut_fastp_pcie_phy_mac_ch5_rxelecidle_i),
        .fastp_pcie_mac_phy_ch5__ch5_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch5_rxstandbystatus_i),
        .fastp_pcie_mac_phy_ch5__ch5_rxstatus_i (dut_fastp_pcie_phy_mac_ch5_rxstatus_i),
        .fastp_pcie_mac_phy_ch5__ch5_rxvalid_i (dut_fastp_pcie_phy_mac_ch5_rxvalid_i),
        .fastp_pcie_mac_phy_ch5__ch5_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch5_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch6__ch6_messagebus_o (dut_fastp_pcie_mac_phy_ch6_messagebus_o),
        .fastp_pcie_mac_phy_ch6__ch6_pclk_rate_o (dut_fastp_pcie_mac_phy_ch6_pclk_rate_o),
        .fastp_pcie_mac_phy_ch6__ch6_powerdown_o (dut_fastp_pcie_mac_phy_ch6_powerdown_o),
        .fastp_pcie_mac_phy_ch6__ch6_rate_o (dut_fastp_pcie_mac_phy_ch6_rate_o),
        .fastp_pcie_mac_phy_ch6__ch6_rxstandby_o (dut_fastp_pcie_mac_phy_ch6_rxstandby_o),
        .fastp_pcie_mac_phy_ch6__ch6_rxwidth_o (dut_fastp_pcie_mac_phy_ch6_rxwidth_o),
        .fastp_pcie_mac_phy_ch6__ch6_txdata_o (dut_fastp_pcie_mac_phy_ch6_txdata_o),
        .fastp_pcie_mac_phy_ch6__ch6_txdatavalid_o (dut_fastp_pcie_mac_phy_ch6_txdatavalid_o),
        .fastp_pcie_mac_phy_ch6__ch6_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch6_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch6__ch6_txelecidle_o (dut_fastp_pcie_mac_phy_ch6_txelecidle_o),
        .fastp_pcie_mac_phy_ch6__ch6_width_o (dut_fastp_pcie_mac_phy_ch6_width_o),
        .fastp_pcie_mac_phy_ch6__ch6_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch6_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch6__ch6_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch6_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch6__ch6_rxtermination_o (dut_fastp_pcie_mac_phy_ch6_rxtermination_o),
        .fastp_pcie_mac_phy_ch6__ch6_srisenable_o (dut_fastp_pcie_mac_phy_ch6_srisenable_o),
        .fastp_pcie_mac_phy_ch6__ch6_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch6_pclkchangeack_o),
        .fastp_pcie_mac_phy_ch6__ch6_messagebus_i (dut_fastp_pcie_phy_mac_ch6_messagebus_i),
        .fastp_pcie_mac_phy_ch6__ch6_phystatus_i (dut_fastp_pcie_phy_mac_ch6_phystatus_i),
        .fastp_pcie_mac_phy_ch6__ch6_rxdata_i (dut_fastp_pcie_phy_mac_ch6_rxdata_i),
        .fastp_pcie_mac_phy_ch6__ch6_rxelecidle_i (dut_fastp_pcie_phy_mac_ch6_rxelecidle_i),
        .fastp_pcie_mac_phy_ch6__ch6_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch6_rxstandbystatus_i),
        .fastp_pcie_mac_phy_ch6__ch6_rxstatus_i (dut_fastp_pcie_phy_mac_ch6_rxstatus_i),
        .fastp_pcie_mac_phy_ch6__ch6_rxvalid_i (dut_fastp_pcie_phy_mac_ch6_rxvalid_i),
        .fastp_pcie_mac_phy_ch6__ch6_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch6_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch7__ch7_messagebus_o (dut_fastp_pcie_mac_phy_ch7_messagebus_o),
        .fastp_pcie_mac_phy_ch7__ch7_pclk_rate_o (dut_fastp_pcie_mac_phy_ch7_pclk_rate_o),
        .fastp_pcie_mac_phy_ch7__ch7_powerdown_o (dut_fastp_pcie_mac_phy_ch7_powerdown_o),
        .fastp_pcie_mac_phy_ch7__ch7_rate_o (dut_fastp_pcie_mac_phy_ch7_rate_o),
        .fastp_pcie_mac_phy_ch7__ch7_rxstandby_o (dut_fastp_pcie_mac_phy_ch7_rxstandby_o),
        .fastp_pcie_mac_phy_ch7__ch7_rxwidth_o (dut_fastp_pcie_mac_phy_ch7_rxwidth_o),
        .fastp_pcie_mac_phy_ch7__ch7_txdata_o (dut_fastp_pcie_mac_phy_ch7_txdata_o),
        .fastp_pcie_mac_phy_ch7__ch7_txdatavalid_o (dut_fastp_pcie_mac_phy_ch7_txdatavalid_o),
        .fastp_pcie_mac_phy_ch7__ch7_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch7_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch7__ch7_txelecidle_o (dut_fastp_pcie_mac_phy_ch7_txelecidle_o),
        .fastp_pcie_mac_phy_ch7__ch7_width_o (dut_fastp_pcie_mac_phy_ch7_width_o),
        .fastp_pcie_mac_phy_ch7__ch7_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch7_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch7__ch7_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch7_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch7__ch7_rxtermination_o (dut_fastp_pcie_mac_phy_ch7_rxtermination_o),
        .fastp_pcie_mac_phy_ch7__ch7_srisenable_o (dut_fastp_pcie_mac_phy_ch7_srisenable_o),
        .fastp_pcie_mac_phy_ch7__ch7_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch7_pclkchangeack_o),
        .fastp_pcie_mac_phy_ch7__ch7_messagebus_i (dut_fastp_pcie_phy_mac_ch7_messagebus_i),
        .fastp_pcie_mac_phy_ch7__ch7_phystatus_i (dut_fastp_pcie_phy_mac_ch7_phystatus_i),
        .fastp_pcie_mac_phy_ch7__ch7_rxdata_i (dut_fastp_pcie_phy_mac_ch7_rxdata_i),
        .fastp_pcie_mac_phy_ch7__ch7_rxelecidle_i (dut_fastp_pcie_phy_mac_ch7_rxelecidle_i),
        .fastp_pcie_mac_phy_ch7__ch7_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch7_rxstandbystatus_i),
        .fastp_pcie_mac_phy_ch7__ch7_rxstatus_i (dut_fastp_pcie_phy_mac_ch7_rxstatus_i),
        .fastp_pcie_mac_phy_ch7__ch7_rxvalid_i (dut_fastp_pcie_phy_mac_ch7_rxvalid_i),
        .fastp_pcie_mac_phy_ch7__ch7_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch7_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch8__ch8_messagebus_o (dut_fastp_pcie_mac_phy_ch8_messagebus_o),
        .fastp_pcie_mac_phy_ch8__ch8_pclk_rate_o (dut_fastp_pcie_mac_phy_ch8_pclk_rate_o),
        .fastp_pcie_mac_phy_ch8__ch8_powerdown_o (dut_fastp_pcie_mac_phy_ch8_powerdown_o),
        .fastp_pcie_mac_phy_ch8__ch8_rate_o (dut_fastp_pcie_mac_phy_ch8_rate_o),
        .fastp_pcie_mac_phy_ch8__ch8_rxstandby_o (dut_fastp_pcie_mac_phy_ch8_rxstandby_o),
        .fastp_pcie_mac_phy_ch8__ch8_rxwidth_o (dut_fastp_pcie_mac_phy_ch8_rxwidth_o),
        .fastp_pcie_mac_phy_ch8__ch8_txdata_o (dut_fastp_pcie_mac_phy_ch8_txdata_o),
        .fastp_pcie_mac_phy_ch8__ch8_txdatavalid_o (dut_fastp_pcie_mac_phy_ch8_txdatavalid_o),
        .fastp_pcie_mac_phy_ch8__ch8_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch8_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch8__ch8_txelecidle_o (dut_fastp_pcie_mac_phy_ch8_txelecidle_o),
        .fastp_pcie_mac_phy_ch8__ch8_width_o (dut_fastp_pcie_mac_phy_ch8_width_o),
        .fastp_pcie_mac_phy_ch8__ch8_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch8_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch8__ch8_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch8_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch8__ch8_rxtermination_o (dut_fastp_pcie_mac_phy_ch8_rxtermination_o),
        .fastp_pcie_mac_phy_ch8__ch8_srisenable_o (dut_fastp_pcie_mac_phy_ch8_srisenable_o),
        .fastp_pcie_mac_phy_ch8__ch8_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch8_pclkchangeack_o),
        .fastp_pcie_phy_mac_ch8__ch8_messagebus_i (dut_fastp_pcie_phy_mac_ch8_messagebus_i),
        .fastp_pcie_phy_mac_ch8__ch8_phystatus_i (dut_fastp_pcie_phy_mac_ch8_phystatus_i),
        .fastp_pcie_phy_mac_ch8__ch8_rxdata_i (dut_fastp_pcie_phy_mac_ch8_rxdata_i),
        .fastp_pcie_phy_mac_ch8__ch8_rxelecidle_i (dut_fastp_pcie_phy_mac_ch8_rxelecidle_i),
        .fastp_pcie_phy_mac_ch8__ch8_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch8_rxstandbystatus_i),
        .fastp_pcie_phy_mac_ch8__ch8_rxstatus_i (dut_fastp_pcie_phy_mac_ch8_rxstatus_i),
        .fastp_pcie_phy_mac_ch8__ch8_rxvalid_i (dut_fastp_pcie_phy_mac_ch8_rxvalid_i),
        .fastp_pcie_phy_mac_ch8__ch8_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch8_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch9__ch9_messagebus_o (dut_fastp_pcie_mac_phy_ch9_messagebus_o),
        .fastp_pcie_mac_phy_ch9__ch9_pclk_rate_o (dut_fastp_pcie_mac_phy_ch9_pclk_rate_o),
        .fastp_pcie_mac_phy_ch9__ch9_powerdown_o (dut_fastp_pcie_mac_phy_ch9_powerdown_o),
        .fastp_pcie_mac_phy_ch9__ch9_rate_o (dut_fastp_pcie_mac_phy_ch9_rate_o),
        .fastp_pcie_mac_phy_ch9__ch9_rxstandby_o (dut_fastp_pcie_mac_phy_ch9_rxstandby_o),
        .fastp_pcie_mac_phy_ch9__ch9_rxwidth_o (dut_fastp_pcie_mac_phy_ch9_rxwidth_o),
        .fastp_pcie_mac_phy_ch9__ch9_txdata_o (dut_fastp_pcie_mac_phy_ch9_txdata_o),
        .fastp_pcie_mac_phy_ch9__ch9_txdatavalid_o (dut_fastp_pcie_mac_phy_ch9_txdatavalid_o),
        .fastp_pcie_mac_phy_ch9__ch9_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch9_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch9__ch9_txelecidle_o (dut_fastp_pcie_mac_phy_ch9_txelecidle_o),
        .fastp_pcie_mac_phy_ch9__ch9_width_o (dut_fastp_pcie_mac_phy_ch9_width_o),
        .fastp_pcie_mac_phy_ch9__ch9_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch9_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch9__ch9_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch9_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch9__ch9_rxtermination_o (dut_fastp_pcie_mac_phy_ch9_rxtermination_o),
        .fastp_pcie_mac_phy_ch9__ch9_srisenable_o (dut_fastp_pcie_mac_phy_ch9_srisenable_o),
        .fastp_pcie_mac_phy_ch9__ch9_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch9_pclkchangeack_o),
        .fastp_pcie_phy_mac_ch9__ch9_messagebus_i (dut_fastp_pcie_phy_mac_ch9_messagebus_i),
        .fastp_pcie_phy_mac_ch9__ch9_phystatus_i (dut_fastp_pcie_phy_mac_ch9_phystatus_i),
        .fastp_pcie_phy_mac_ch9__ch9_rxdata_i (dut_fastp_pcie_phy_mac_ch9_rxdata_i),
        .fastp_pcie_phy_mac_ch9__ch9_rxelecidle_i (dut_fastp_pcie_phy_mac_ch9_rxelecidle_i),
        .fastp_pcie_phy_mac_ch9__ch9_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch9_rxstandbystatus_i),
        .fastp_pcie_phy_mac_ch9__ch9_rxstatus_i (dut_fastp_pcie_phy_mac_ch9_rxstatus_i),
        .fastp_pcie_phy_mac_ch9__ch9_rxvalid_i (dut_fastp_pcie_phy_mac_ch9_rxvalid_i),
        .fastp_pcie_phy_mac_ch9__ch9_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch9_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch10__ch10_messagebus_o (dut_fastp_pcie_mac_phy_ch10_messagebus_o),
        .fastp_pcie_mac_phy_ch10__ch10_pclk_rate_o (dut_fastp_pcie_mac_phy_ch10_pclk_rate_o),
        .fastp_pcie_mac_phy_ch10__ch10_powerdown_o (dut_fastp_pcie_mac_phy_ch10_powerdown_o),
        .fastp_pcie_mac_phy_ch10__ch10_rate_o (dut_fastp_pcie_mac_phy_ch10_rate_o),
        .fastp_pcie_mac_phy_ch10__ch10_rxstandby_o (dut_fastp_pcie_mac_phy_ch10_rxstandby_o),
        .fastp_pcie_mac_phy_ch10__ch10_rxwidth_o (dut_fastp_pcie_mac_phy_ch10_rxwidth_o),
        .fastp_pcie_mac_phy_ch10__ch10_txdata_o (dut_fastp_pcie_mac_phy_ch10_txdata_o),
        .fastp_pcie_mac_phy_ch10__ch10_txdatavalid_o (dut_fastp_pcie_mac_phy_ch10_txdatavalid_o),
        .fastp_pcie_mac_phy_ch10__ch10_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch10_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch10__ch10_txelecidle_o (dut_fastp_pcie_mac_phy_ch10_txelecidle_o),
        .fastp_pcie_mac_phy_ch10__ch10_width_o (dut_fastp_pcie_mac_phy_ch10_width_o),
        .fastp_pcie_mac_phy_ch10__ch10_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch10_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch10__ch10_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch10_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch10__ch10_rxtermination_o (dut_fastp_pcie_mac_phy_ch10_rxtermination_o),
        .fastp_pcie_mac_phy_ch10__ch10_srisenable_o (dut_fastp_pcie_mac_phy_ch10_srisenable_o),
        .fastp_pcie_mac_phy_ch10__ch10_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch10_pclkchangeack_o),
        .fastp_pcie_phy_mac_ch10__ch10_messagebus_i (dut_fastp_pcie_phy_mac_ch10_messagebus_i),
        .fastp_pcie_phy_mac_ch10__ch10_phystatus_i (dut_fastp_pcie_phy_mac_ch10_phystatus_i),
        .fastp_pcie_phy_mac_ch10__ch10_rxdata_i (dut_fastp_pcie_phy_mac_ch10_rxdata_i),
        .fastp_pcie_phy_mac_ch10__ch10_rxelecidle_i (dut_fastp_pcie_phy_mac_ch10_rxelecidle_i),
        .fastp_pcie_phy_mac_ch10__ch10_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch10_rxstandbystatus_i),
        .fastp_pcie_phy_mac_ch10__ch10_rxstatus_i (dut_fastp_pcie_phy_mac_ch10_rxstatus_i),
        .fastp_pcie_phy_mac_ch10__ch10_rxvalid_i (dut_fastp_pcie_phy_mac_ch10_rxvalid_i),
        .fastp_pcie_phy_mac_ch10__ch10_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch10_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch11__ch11_messagebus_o (dut_fastp_pcie_mac_phy_ch11_messagebus_o),
        .fastp_pcie_mac_phy_ch11__ch11_pclk_rate_o (dut_fastp_pcie_mac_phy_ch11_pclk_rate_o),
        .fastp_pcie_mac_phy_ch11__ch11_powerdown_o (dut_fastp_pcie_mac_phy_ch11_powerdown_o),
        .fastp_pcie_mac_phy_ch11__ch11_rate_o (dut_fastp_pcie_mac_phy_ch11_rate_o),
        .fastp_pcie_mac_phy_ch11__ch11_rxstandby_o (dut_fastp_pcie_mac_phy_ch11_rxstandby_o),
        .fastp_pcie_mac_phy_ch11__ch11_rxwidth_o (dut_fastp_pcie_mac_phy_ch11_rxwidth_o),
        .fastp_pcie_mac_phy_ch11__ch11_txdata_o (dut_fastp_pcie_mac_phy_ch11_txdata_o),
        .fastp_pcie_mac_phy_ch11__ch11_txdatavalid_o (dut_fastp_pcie_mac_phy_ch11_txdatavalid_o),
        .fastp_pcie_mac_phy_ch11__ch11_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch11_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch11__ch11_txelecidle_o (dut_fastp_pcie_mac_phy_ch11_txelecidle_o),
        .fastp_pcie_mac_phy_ch11__ch11_width_o (dut_fastp_pcie_mac_phy_ch11_width_o),
        .fastp_pcie_mac_phy_ch11__ch11_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch11_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch11__ch11_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch11_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch11__ch11_rxtermination_o (dut_fastp_pcie_mac_phy_ch11_rxtermination_o),
        .fastp_pcie_mac_phy_ch11__ch11_srisenable_o (dut_fastp_pcie_mac_phy_ch11_srisenable_o),
        .fastp_pcie_mac_phy_ch11__ch11_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch11_pclkchangeack_o),
        .fastp_pcie_phy_mac_ch11__ch11_messagebus_i (dut_fastp_pcie_phy_mac_ch11_messagebus_i),
        .fastp_pcie_phy_mac_ch11__ch11_phystatus_i (dut_fastp_pcie_phy_mac_ch11_phystatus_i),
        .fastp_pcie_phy_mac_ch11__ch11_rxdata_i (dut_fastp_pcie_phy_mac_ch11_rxdata_i),
        .fastp_pcie_phy_mac_ch11__ch11_rxelecidle_i (dut_fastp_pcie_phy_mac_ch11_rxelecidle_i),
        .fastp_pcie_phy_mac_ch11__ch11_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch11_rxstandbystatus_i),
        .fastp_pcie_phy_mac_ch11__ch11_rxstatus_i (dut_fastp_pcie_phy_mac_ch11_rxstatus_i),
        .fastp_pcie_phy_mac_ch11__ch11_rxvalid_i (dut_fastp_pcie_phy_mac_ch11_rxvalid_i),
        .fastp_pcie_phy_mac_ch11__ch11_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch11_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch12__ch12_messagebus_o (dut_fastp_pcie_mac_phy_ch12_messagebus_o),
        .fastp_pcie_mac_phy_ch12__ch12_pclk_rate_o (dut_fastp_pcie_mac_phy_ch12_pclk_rate_o),
        .fastp_pcie_mac_phy_ch12__ch12_powerdown_o (dut_fastp_pcie_mac_phy_ch12_powerdown_o),
        .fastp_pcie_mac_phy_ch12__ch12_rate_o (dut_fastp_pcie_mac_phy_ch12_rate_o),
        .fastp_pcie_mac_phy_ch12__ch12_rxstandby_o (dut_fastp_pcie_mac_phy_ch12_rxstandby_o),
        .fastp_pcie_mac_phy_ch12__ch12_rxwidth_o (dut_fastp_pcie_mac_phy_ch12_rxwidth_o),
        .fastp_pcie_mac_phy_ch12__ch12_txdata_o (dut_fastp_pcie_mac_phy_ch12_txdata_o),
        .fastp_pcie_mac_phy_ch12__ch12_txdatavalid_o (dut_fastp_pcie_mac_phy_ch12_txdatavalid_o),
        .fastp_pcie_mac_phy_ch12__ch12_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch12_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch12__ch12_txelecidle_o (dut_fastp_pcie_mac_phy_ch12_txelecidle_o),
        .fastp_pcie_mac_phy_ch12__ch12_width_o (dut_fastp_pcie_mac_phy_ch12_width_o),
        .fastp_pcie_mac_phy_ch12__ch12_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch12_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch12__ch12_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch12_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch12__ch12_rxtermination_o (dut_fastp_pcie_mac_phy_ch12_rxtermination_o),
        .fastp_pcie_mac_phy_ch12__ch12_srisenable_o (dut_fastp_pcie_mac_phy_ch12_srisenable_o),
        .fastp_pcie_mac_phy_ch12__ch12_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch12_pclkchangeack_o),
        .fastp_pcie_phy_mac_ch12__ch12_messagebus_i (dut_fastp_pcie_phy_mac_ch12_messagebus_i),
        .fastp_pcie_phy_mac_ch12__ch12_phystatus_i (dut_fastp_pcie_phy_mac_ch12_phystatus_i),
        .fastp_pcie_phy_mac_ch12__ch12_rxdata_i (dut_fastp_pcie_phy_mac_ch12_rxdata_i),
        .fastp_pcie_phy_mac_ch12__ch12_rxelecidle_i (dut_fastp_pcie_phy_mac_ch12_rxelecidle_i),
        .fastp_pcie_phy_mac_ch12__ch12_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch12_rxstandbystatus_i),
        .fastp_pcie_phy_mac_ch12__ch12_rxstatus_i (dut_fastp_pcie_phy_mac_ch12_rxstatus_i),
        .fastp_pcie_phy_mac_ch12__ch12_rxvalid_i (dut_fastp_pcie_phy_mac_ch12_rxvalid_i),
        .fastp_pcie_phy_mac_ch12__ch12_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch12_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch13__ch13_messagebus_o (dut_fastp_pcie_mac_phy_ch13_messagebus_o),
        .fastp_pcie_mac_phy_ch13__ch13_pclk_rate_o (dut_fastp_pcie_mac_phy_ch13_pclk_rate_o),
        .fastp_pcie_mac_phy_ch13__ch13_powerdown_o (dut_fastp_pcie_mac_phy_ch13_powerdown_o),
        .fastp_pcie_mac_phy_ch13__ch13_rate_o (dut_fastp_pcie_mac_phy_ch13_rate_o),
        .fastp_pcie_mac_phy_ch13__ch13_rxstandby_o (dut_fastp_pcie_mac_phy_ch13_rxstandby_o),
        .fastp_pcie_mac_phy_ch13__ch13_rxwidth_o (dut_fastp_pcie_mac_phy_ch13_rxwidth_o),
        .fastp_pcie_mac_phy_ch13__ch13_txdata_o (dut_fastp_pcie_mac_phy_ch13_txdata_o),
        .fastp_pcie_mac_phy_ch13__ch13_txdatavalid_o (dut_fastp_pcie_mac_phy_ch13_txdatavalid_o),
        .fastp_pcie_mac_phy_ch13__ch13_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch13_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch13__ch13_txelecidle_o (dut_fastp_pcie_mac_phy_ch13_txelecidle_o),
        .fastp_pcie_mac_phy_ch13__ch13_width_o (dut_fastp_pcie_mac_phy_ch13_width_o),
        .fastp_pcie_mac_phy_ch13__ch13_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch13_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch13__ch13_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch13_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch13__ch13_rxtermination_o (dut_fastp_pcie_mac_phy_ch13_rxtermination_o),
        .fastp_pcie_mac_phy_ch13__ch13_srisenable_o (dut_fastp_pcie_mac_phy_ch13_srisenable_o),
        .fastp_pcie_mac_phy_ch13__ch13_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch13_pclkchangeack_o),
        .fastp_pcie_phy_mac_ch13__ch13_messagebus_i (dut_fastp_pcie_phy_mac_ch13_messagebus_i),
        .fastp_pcie_phy_mac_ch13__ch13_phystatus_i (dut_fastp_pcie_phy_mac_ch13_phystatus_i),
        .fastp_pcie_phy_mac_ch13__ch13_rxdata_i (dut_fastp_pcie_phy_mac_ch13_rxdata_i),
        .fastp_pcie_phy_mac_ch13__ch13_rxelecidle_i (dut_fastp_pcie_phy_mac_ch13_rxelecidle_i),
        .fastp_pcie_phy_mac_ch13__ch13_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch13_rxstandbystatus_i),
        .fastp_pcie_phy_mac_ch13__ch13_rxstatus_i (dut_fastp_pcie_phy_mac_ch13_rxstatus_i),
        .fastp_pcie_phy_mac_ch13__ch13_rxvalid_i (dut_fastp_pcie_phy_mac_ch13_rxvalid_i),
        .fastp_pcie_phy_mac_ch13__ch13_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch13_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch14__ch14_messagebus_o (dut_fastp_pcie_mac_phy_ch14_messagebus_o),
        .fastp_pcie_mac_phy_ch14__ch14_pclk_rate_o (dut_fastp_pcie_mac_phy_ch14_pclk_rate_o),
        .fastp_pcie_mac_phy_ch14__ch14_powerdown_o (dut_fastp_pcie_mac_phy_ch14_powerdown_o),
        .fastp_pcie_mac_phy_ch14__ch14_rate_o (dut_fastp_pcie_mac_phy_ch14_rate_o),
        .fastp_pcie_mac_phy_ch14__ch14_rxstandby_o (dut_fastp_pcie_mac_phy_ch14_rxstandby_o),
        .fastp_pcie_mac_phy_ch14__ch14_rxwidth_o (dut_fastp_pcie_mac_phy_ch14_rxwidth_o),
        .fastp_pcie_mac_phy_ch14__ch14_txdata_o (dut_fastp_pcie_mac_phy_ch14_txdata_o),
        .fastp_pcie_mac_phy_ch14__ch14_txdatavalid_o (dut_fastp_pcie_mac_phy_ch14_txdatavalid_o),
        .fastp_pcie_mac_phy_ch14__ch14_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch14_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch14__ch14_txelecidle_o (dut_fastp_pcie_mac_phy_ch14_txelecidle_o),
        .fastp_pcie_mac_phy_ch14__ch14_width_o (dut_fastp_pcie_mac_phy_ch14_width_o),
        .fastp_pcie_mac_phy_ch14__ch14_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch14_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch14__ch14_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch14_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch14__ch14_rxtermination_o (dut_fastp_pcie_mac_phy_ch14_rxtermination_o),
        .fastp_pcie_mac_phy_ch14__ch14_srisenable_o (dut_fastp_pcie_mac_phy_ch14_srisenable_o),
        .fastp_pcie_mac_phy_ch14__ch14_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch14_pclkchangeack_o),
        .fastp_pcie_phy_mac_ch14__ch14_messagebus_i (dut_fastp_pcie_phy_mac_ch14_messagebus_i),
        .fastp_pcie_phy_mac_ch14__ch14_phystatus_i (dut_fastp_pcie_phy_mac_ch14_phystatus_i),
        .fastp_pcie_phy_mac_ch14__ch14_rxdata_i (dut_fastp_pcie_phy_mac_ch14_rxdata_i),
        .fastp_pcie_phy_mac_ch14__ch14_rxelecidle_i (dut_fastp_pcie_phy_mac_ch14_rxelecidle_i),
        .fastp_pcie_phy_mac_ch14__ch14_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch14_rxstandbystatus_i),
        .fastp_pcie_phy_mac_ch14__ch14_rxstatus_i (dut_fastp_pcie_phy_mac_ch14_rxstatus_i),
        .fastp_pcie_phy_mac_ch14__ch14_rxvalid_i (dut_fastp_pcie_phy_mac_ch14_rxvalid_i),
        .fastp_pcie_phy_mac_ch14__ch14_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch14_pclkchangeok_i),
        .fastp_pcie_mac_phy_ch15__ch15_messagebus_o (dut_fastp_pcie_mac_phy_ch15_messagebus_o),
        .fastp_pcie_mac_phy_ch15__ch15_pclk_rate_o (dut_fastp_pcie_mac_phy_ch15_pclk_rate_o),
        .fastp_pcie_mac_phy_ch15__ch15_powerdown_o (dut_fastp_pcie_mac_phy_ch15_powerdown_o),
        .fastp_pcie_mac_phy_ch15__ch15_rate_o (dut_fastp_pcie_mac_phy_ch15_rate_o),
        .fastp_pcie_mac_phy_ch15__ch15_rxstandby_o (dut_fastp_pcie_mac_phy_ch15_rxstandby_o),
        .fastp_pcie_mac_phy_ch15__ch15_rxwidth_o (dut_fastp_pcie_mac_phy_ch15_rxwidth_o),
        .fastp_pcie_mac_phy_ch15__ch15_txdata_o (dut_fastp_pcie_mac_phy_ch15_txdata_o),
        .fastp_pcie_mac_phy_ch15__ch15_txdatavalid_o (dut_fastp_pcie_mac_phy_ch15_txdatavalid_o),
        .fastp_pcie_mac_phy_ch15__ch15_txdetectrx_loopback_o (dut_fastp_pcie_mac_phy_ch15_txdetectrx_loopback_o),
        .fastp_pcie_mac_phy_ch15__ch15_txelecidle_o (dut_fastp_pcie_mac_phy_ch15_txelecidle_o),
        .fastp_pcie_mac_phy_ch15__ch15_width_o (dut_fastp_pcie_mac_phy_ch15_width_o),
        .fastp_pcie_mac_phy_ch15__ch15_rxelecidle_disable_o (dut_fastp_pcie_mac_phy_ch15_rxelecidle_disable_o),
        .fastp_pcie_mac_phy_ch15__ch15_txcmnmode_disable_o (dut_fastp_pcie_mac_phy_ch15_txcmnmode_disable_o),
        .fastp_pcie_mac_phy_ch15__ch15_rxtermination_o (dut_fastp_pcie_mac_phy_ch15_rxtermination_o),
        .fastp_pcie_mac_phy_ch15__ch15_srisenable_o (dut_fastp_pcie_mac_phy_ch15_srisenable_o),
        .fastp_pcie_mac_phy_ch15__ch15_pclkchangeack_o (dut_fastp_pcie_mac_phy_ch15_pclkchangeack_o),
        .fastp_pcie_phy_mac_ch15__ch15_pclkchangeok_i (dut_fastp_pcie_phy_mac_ch15_pclkchangeok_i),
        .fastp_pcie_phy_mac_ch15__ch15_messagebus_i (dut_fastp_pcie_phy_mac_ch15_messagebus_i),
        .fastp_pcie_phy_mac_ch15__ch15_phystatus_i (dut_fastp_pcie_phy_mac_ch15_phystatus_i),
        .fastp_pcie_phy_mac_ch15__ch15_rxdata_i (dut_fastp_pcie_phy_mac_ch15_rxdata_i),
        .fastp_pcie_phy_mac_ch15__ch15_rxelecidle_i (dut_fastp_pcie_phy_mac_ch15_rxelecidle_i),
        .fastp_pcie_phy_mac_ch15__ch15_rxstandbystatus_i (dut_fastp_pcie_phy_mac_ch15_rxstandbystatus_i),
        .fastp_pcie_phy_mac_ch15__ch15_rxstatus_i (dut_fastp_pcie_phy_mac_ch15_rxstatus_i),
        .fastp_pcie_phy_mac_ch15__ch15_rxvalid_i (dut_fastp_pcie_phy_mac_ch15_rxvalid_i),
        .fastp_pcie_phy_mac__rx0_clk_i (dut_fastp_pcie_phy_mac_rx0_clk_i),
        .fastp_pcie_phy_mac__rx1_clk_i (dut_fastp_pcie_phy_mac_rx1_clk_i),
        .fastp_pcie_phy_mac__rx2_clk_i (dut_fastp_pcie_phy_mac_rx2_clk_i),
        .fastp_pcie_phy_mac__rx3_clk_i (dut_fastp_pcie_phy_mac_rx3_clk_i),
        .fastp_pcie_phy_mac__rx4_clk_i (dut_fastp_pcie_phy_mac_rx4_clk_i),
        .fastp_pcie_phy_mac__rx5_clk_i (dut_fastp_pcie_phy_mac_rx5_clk_i),
        .fastp_pcie_phy_mac__rx6_clk_i (dut_fastp_pcie_phy_mac_rx6_clk_i),
        .fastp_pcie_phy_mac__rx7_clk_i (dut_fastp_pcie_phy_mac_rx7_clk_i),
        .fastp_pcie_phy_mac__rx8_clk_i (dut_fastp_pcie_phy_mac_rx8_clk_i),
        .fastp_pcie_phy_mac__rx9_clk_i (dut_fastp_pcie_phy_mac_rx9_clk_i),
        .fastp_pcie_phy_mac__rx10_clk_i (dut_fastp_pcie_phy_mac_rx10_clk_i),
        .fastp_pcie_phy_mac__rx11_clk_i (dut_fastp_pcie_phy_mac_rx11_clk_i),
        .fastp_pcie_phy_mac__rx12_clk_i (dut_fastp_pcie_phy_mac_rx12_clk_i),
        .fastp_pcie_phy_mac__rx13_clk_i (dut_fastp_pcie_phy_mac_rx13_clk_i),
        .fastp_pcie_phy_mac__rx14_clk_i (dut_fastp_pcie_phy_mac_rx14_clk_i),
        .fastp_pcie_phy_mac__rx15_clk_i (dut_fastp_pcie_phy_mac_rx15_clk_i),
        .pin_perst_reset_n (pin_perst_reset_n)
    );
