`timescale 1ns / 1ps

module SLT(
    input wire signed [31:0] A, B,
    output wire [31:0] C
    );
    
    assign C[31:1] = {(31){1'b0}};
    assign C[0] = A < B;
endmodule
