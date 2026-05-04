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


// (C) 2001-2016 Altera Corporation. All rights reserved.
// Your use of Altera Corporat's design                tools, logic functions and other
// software and tools, and its AMPP partner logic functions, and any output
// files any of the foregoing (including device programming or simulation
// files), and any associated documentation or information are expressly subject
// to the terms and conditions of the Altera Program License Subscription
// Agreement, Altera MegaCore Function License Agreement, or other applicable
// license agreement, including, without limitation, that your use is for the
// sole purpose of programming logic devices manufactured by Altera and sold by
// Altera or its authorized distributors.  Please refer to the applicable
// agreement for further details.

// synthesis translate_off
`timescale 1ns / 1ps
// synthesis translate_on

//`default_nettype none

module intel_pcie_reset_sync #(
  parameter                  WIDTH_RST              = 1
) (
  input                      clk,
  input                      rst_n,
  output [WIDTH_RST-1:0]     srst_n
);

  wire                       sync_rst_n;

  reg   [WIDTH_RST-1:0]      sync_rst_n_r /* synthesis dont_merge */;
  reg   [WIDTH_RST-1:0]      sync_rst_n_rr /* synthesis dont_merge */;

  assign srst_n              = sync_rst_n_rr;

  intel_std_synchronizer_nocut sync (.clk (clk), .reset_n (rst_n), .din (1'b1), .dout (sync_rst_n) );

  always @(posedge clk) begin
    sync_rst_n_r             <= {(WIDTH_RST){sync_rst_n}};
    sync_rst_n_rr            <= {(WIDTH_RST){sync_rst_n_r}};
  end 


endmodule
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "kVr4ZerBv17jGe2Thll6cARdL2PpCFVIX/Uqppe/qVAoGiiWfMIyTmAwvtEuo9MGll+eLCaKFB/pj1f3aA1zrnB/TrmakNbeBKtdpeblRbbhzMJzdZ5jbK4IpXZUjnFnIfTRvBp2Psm5O8AjbOO3hdBv292epqQeiSrfw5Lq6HvoaXGqlQnAaaixCpLh4gHURJvvSyIzhEBr89C4zH/To5gsMwrlWzVzCwAEhNBLfv3Z+MZWK+T9N/884l8G52syJz5xzCt8MYP7KlSKJOX8wvNiGmiw3Ix+BrH9ryNDXrj+a2gx3cMm44oECPxQeWwQL1I5cPFLUWimMRsn2Tgkz9+7k3qedMP7dbF6KG1W1uYbP0glZa+z0SIQThYDXkDaOTmYT/vg3ayYBgLoXBKWK8FEIzNSGbaUKajpLIFBHLHYrcxyyPgmE5MzKYzUqu+lydAxMaUOjvm6KYT721Hk2122Da87fvr9GKnfe4deP0VHN4Kr9PS233+8dx7pZrfTSQMxKDPwHVMEZ03qcC1QvxhW7k/siVbnIgOd53a+WvZN2oHwClwiOZL6yXUEZW4GEKndFMrcB+/VjG/TqtUB2bAW89oM4nsSCgIhIo+vd93Jl7NC+nAj/0Z0PHyASX0wU4ucQ51s02KCs1YlBkWIJ/2N/fCz4s/U832cFiG8idtnMjJf6lTUUzOZdF0CIQCZeYuCCNYESyeO7xt94xNa1nj6epOVUcjH1rd6BuYWGShpwE/21Iu/bFfRe5Wq8vd+8pR1YrA5POVpV6uhZfs0vhs9gsdVHuqxOL0sZQAmd05pSm08Un69PifGeqmLfuxdX1bOqsvmf3ItIHiOpBmgOCSFvPmnpCE7FRMb0Smb7+uR2RcNwhmBhTOJL9KKkiZ5C+B3+QlrrQk37tuWnZojby/uVd1gQXDYEyQnI6Xs+Qb+Kf0xxoRhe/SZGEqYLY7DL5kSbKMM1lcsT6hf8w9a1tRx9M65x2Q/+yZWwwZZ83EpwK9KhuzsmdQpuZFm4GwA"
`endif