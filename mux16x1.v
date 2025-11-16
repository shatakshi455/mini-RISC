`timescale 1ns / 1ps


module mux16x1(
    input wire [15:0] D,
    input wire [3:0] S,
    output reg Z
    );
    
 
always @(*) begin
    case (S)
        4'd0: Z = D[0];
        4'd1: Z = D[1];
        4'd2: Z = D[2];
        4'd3: Z = D[3];
        4'd4: Z = D[4];
        4'd5: Z = D[5];
        4'd6: Z = D[6];
        4'd7: Z = D[7];
        4'd8: Z = D[8];
        4'd9: Z = D[9];
        4'd10: Z = D[10];
        4'd11: Z = D[11];
        4'd12: Z = D[12];
        4'd13: Z = D[13];
        4'd14: Z = D[14];
        4'd15: Z = D[15];
        default: Z = 1'b0; 
    endcase
end

endmodule

