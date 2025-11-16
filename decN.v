`timescale 1ns / 1ps

module decN(
    input wire [31:0] A,
    output wire [31:0] C
    );
    
    wire t;
    add_subN #(.N(32)) ADD(.S(C), .A(A), .B(1), .sel(1'b1), .cout(t));
    
endmodule
