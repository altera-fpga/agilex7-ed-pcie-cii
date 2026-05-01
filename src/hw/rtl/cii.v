module cii (
    input   wire		clk,
	input	wire		reset_n,
	input 	wire        cii_req,         
	input 	wire        cii_hdr_poisoned,
	input 	wire [3:0]  cii_hdr_first_be,
	input 	wire        cii_wr,          
	input 	wire [9:0]  cii_addr,        
	input 	wire [31:0] cii_dout,        
	output  wire        cii_override_en, 
	output  wire [31:0] cii_override_din,
	output  wire        cii_halt        
);

	reg	    cii_override_en_q;
	reg [31:0]  cii_override_din_q;
	reg 	    cii_halt_q;
	reg [6:0]   cii_req_q;

	wire	    deassert_halt;
	
	// output assignment
	assign cii_halt = cii_halt_q;
	assign cii_override_en = cii_override_en_q;
	assign cii_override_din = cii_override_din_q;

	// cii_req shift register
	always @(posedge clk or negedge reset_n)
	  if (!reset_n)
            cii_req_q <= 7'h00;
          else
	        cii_req_q <= {cii_req_q[5:0],cii_req};

	// generate cii_halt pulse upon cii_req
	assign deassert_halt = cii_req & ~cii_req_q[0];

	always @(posedge clk or negedge reset_n)
	  begin
	    if (!reset_n) begin
	       cii_halt_q <= 1'b1;
	       cii_override_en_q <= 1'b0;
	       cii_override_din_q <= 32'd0;
	       end 
	    else begin
			if (deassert_halt) begin
				cii_halt_q <= 1'b0;

				// Override Capabilities Pointer
				//  - byte offset: 12'h034 (dword offset: 10'h00d)
				//  - override start of the capability chain

				if (cii_addr == 10'h00d) begin 
					cii_override_en_q <= 1'b1;	    // override
					cii_override_din_q <= 32'h060;  // read data with 0x60
				end
				
				// Insert VPD Capability register
				//  - byte offset: 12'h060 (dword offset: 10'h018)
				
				if (cii_addr == 10'h018) begin 
					cii_override_en_q <= 1'b1;		  // override read data
					cii_override_din_q <= 32'h04003;  // next cap. ptr=0x40, ID=0x03
				end

				// Override Command register 
				// - byte offset: 12'h004 (dword offset: 10'h001)
				//   - bit[1] Memory Space Enable
				//   - bit[2] Bus Master Enable

                                if (cii_addr == 10'h001) begin
                                        cii_override_en_q <= 1'b1;
                                        cii_override_din_q <= 32'h00100106;
                                end

				// Override Class Code and Revision ID register 
				// - byte offset: 12'h008 (dword offset: 10'h002)
				//   - bit[31:24] Base Class Code       0xca
				//   - bit[23:16] Sub-Class Code        0xfe
				//   - bit[15:8]  Programming Interface 0x00
				//   - bit[7:0]   Revision ID           0x02

				if (cii_addr == 10'h002) begin	
					cii_override_en_q <= 1'b1;
					cii_override_din_q <= 32'hcafe0002;  
				end

			end
			else begin
				cii_halt_q <= 1'b1;
				cii_override_en_q <= 1'b0;
				cii_override_din_q <= 32'h00000000;
			end 
		end
	 end
endmodule
