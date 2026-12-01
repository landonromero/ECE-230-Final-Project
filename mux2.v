module mux2(
    input [5:0]A, [5:0]B,
    input [1:0] sel,
    input Enable,
    output [5:0]Y
);

    assign Y = (sel == 1'b0 && Enable ? A : sel == 1'b1 && Enable ? B

endmodule