`timescale 1ns / 1ps

module risc_tb;
    reg clk, rst, sel;
    wire signed [15:0] disp;
    
    risc uut(.boardclk(clk), .rst(rst), .sel(sel), .disp(disp));
    
    initial begin
        $monitor("Time = %0t | sel = %b | disp = %b (decimal: %d) |", $time, sel, disp, disp);
        clk = 0; 
        rst = 1;
        sel = 0;  // Start with lower 16 bits
        
        #200 rst = 0;
        #100 sel = 0;   // Switch back to lower 16 bits
    end
    
    always #1 clk = ~clk;
endmodule