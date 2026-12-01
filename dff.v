module dff(
 input D,
 input C,
 input R,
 output reg q
);
initial begin
    q <= 0;
 end
 always @(posedge C, posedge R) begin
    if (R)
        q <= 0;
    else
    q <= D;
 end

endmodule