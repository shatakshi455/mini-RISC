`timescale 1ns / 1ps


module add_subN #(parameter N = 32)(
    input wire [N-1:0] A, B, 
    input wire sel,                      
    output wire [N-1:0] S, 
    output wire cout
    );

    wire [N-1:0] B_xor;                 
    wire [N:0] carry;

    assign B_xor = B ^ {N{sel}};        
    assign carry[0] = sel;              
    assign cout = carry[N];

    genvar i;
    generate 
        for (i = 0; i < N; i = i + 1) begin
            fulladder ADD (
                .a(A[i]), 
                .b(B_xor[i]), 
                .cin(carry[i]), 
                .s(S[i]), 
                .cout(carry[i+1])
            );
        end
    endgenerate
        
endmodule
