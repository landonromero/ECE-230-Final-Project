module mux2(
    input [5:0] A, B,
    input sel,
    output [5:0] Y
);
    assign Y = sel ? B : A;
endmodule
