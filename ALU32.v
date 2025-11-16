`timescale 1ns / 1ps

module ALU32 (
    input wire [31:0] A, B,
    input wire [3:0] func,
    output reg [31:0] RES
    );
    
    wire [31:0] outs [15:0];
    wire t1, t2;
    
    add_subN ADD(.A(A),.B(B),.S(outs[0]), .sel(1'b0), .cout(t1));
    add_subN SUB(.A(A),.B(B),.S(outs[1]), .sel(1'b1), .cout(t2));
    assign outs[2] = A & B;
    assign outs[3] = A | B;
    assign outs[4] = A ^ B;
    assign outs[5] = ~(A|B);
    SLN SL(.A(A),.B(B),.C(outs[6])); 
    SRLN SRL(.A(A),.B(B),.C(outs[7])); 
    SRAN SRA(.A(A),.B(B),.C(outs[8])); 
    SLT SLT(.A(A), .B(B), .C(outs[9]));
    SGT SGT(.A(A), .B(B), .C(outs[10]));
    assign outs[11] = ~B;
    incN INC(.A(B), .C(outs[12]));
    decN DEC(.A(B), .C(outs[13]));
    HAM HAMM(.A(B), .weight(outs[14]));
    assign outs[15] = {B[15:0], {(16){1'b0}}};
    
    always @(*) begin
    case (func)
        4'd0: RES = outs[0];
        4'd1: RES = outs[1];
        4'd2: RES = outs[2];
        4'd3: RES = outs[3];
        4'd4: RES = outs[4];
        4'd5: RES = outs[5];
        4'd6: RES = outs[6];
        4'd7: RES = outs[7];
        4'd8: RES = outs[8];
        4'd9: RES = outs[9];
        4'd10: RES = outs[10];
        4'd11: RES = outs[11];
        4'd12: RES = outs[12];
        4'd13: RES = outs[13];
        4'd14: RES = outs[14];
        4'd15: RES = outs[15];
        default: RES = 32'd0; 
        endcase
    end
    
endmodule
