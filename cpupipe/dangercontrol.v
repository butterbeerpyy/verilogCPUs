`timescale 1ns / 1ps
module branchandjumphazard
(
    input wire Jump,
    input wire no_branch,
    output wire IF_ID_Flush,
    output wire ID_EX_Flush
);

assign IF_ID_Flush = Jump || !no_branch;
assign ID_EX_Flush = !no_branch;

endmodule
