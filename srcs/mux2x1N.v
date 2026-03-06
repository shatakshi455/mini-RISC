module mux2x1N #(parameter N = 32)(
    input wire [N-1:0] d0, d1,
    input wire sel,
    output wire [N-1:0] Z
);
    assign Z = sel ? d1 : d0;
endmodule