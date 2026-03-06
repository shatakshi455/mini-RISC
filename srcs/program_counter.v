module program_counter(
    input rst,clk,updPC,
    input [31:0] PCin,
    output reg [31:0] PCout
);

    always @(posedge clk, posedge rst)
    begin
        if(rst) begin
            PCout <= 0;
        end
        else if (updPC) begin
            PCout <= PCin;
        end
    end

endmodule