module pcie_ed_sim_MEM0 (
		input  wire          clk,        //   clk1.clk
		input  wire [7:0]    address,    //     s1.address
		input  wire          clken,      //       .clken
		input  wire          chipselect, //       .chipselect
		input  wire          write,      //       .write
		output wire [1023:0] readdata,   //       .readdata
		input  wire [1023:0] writedata,  //       .writedata
		input  wire [127:0]  byteenable, //       .byteenable
		input  wire          reset       // reset1.reset
	);
endmodule

