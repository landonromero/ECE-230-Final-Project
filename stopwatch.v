//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] count     //6-bits to represent the highest number 59
);

    wire [5:0] sum;
    wire carry0, carry1, carry2, carry3, carry4, carry5;
    wire terminal_count;
    wire [5:0] next_count;


    
    //Add one
    full_adder full_adder1(.A(count[0]), .B(1'b1), .C(1'b0), .Y(sum[0]), .Cout(carry0));
    full_adder full_adder2(.A(count[1]), .B(1'b0), .C(carry0), .Y(sum[1]), .Cout(carry1));
    full_adder full_adder3(.A(count[2]), .B(1'b0), .C(carry1), .Y(sum[2]), .Cout(carry2));
    full_adder full_adder4(.A(count[3]), .B(1'b0), .C(carry2), .Y(sum[3]), .Cout(carry3));
    full_adder full_adder5(.A(count[4]), .B(1'b0), .C(carry3), .Y(sum[4]), .Cout(carry4));
    full_adder full_adder6(.A(count[5]), .B(1'b0), .C(carry4), .Y(sum[5]), .Cout(carry5));


    //detect 59
    assign terminal_count = count[5] & count[4] & count[3] & ~count[2] & count[1] & count[0];
    
    //reset count
    assign next_count[0] = en ? (sum[0] & ~terminal_count) : count[0];
    assign next_count[1] = en ? (sum[1] & ~terminal_count) : count[1];
    assign next_count[2] = en ? (sum[2] & ~terminal_count) : count[2];
    assign next_count[3] = en ? (sum[3] & ~terminal_count) : count[3];
    assign next_count[4] = en ? (sum[4] & ~terminal_count) : count[4];
    assign next_count[5] = en ? (sum[5] & ~terminal_count) : count[5];

    //Store values
    dff bit0(.D(next_count[0]), .C(clk), .R(rst), .q(count[0]));
    dff bit1(.D(next_count[1]), .C(clk), .R(rst), .q(count[1]));
    dff bit2(.D(next_count[2]), .C(clk), .R(rst), .q(count[2]));
    dff bit3(.D(next_count[3]), .C(clk), .R(rst), .q(count[3]));
    dff bit4(.D(next_count[4]), .C(clk), .R(rst), .q(count[4]));
    dff bit5(.D(next_count[5]), .C(clk), .R(rst), .q(count[5]));
    
    
   
endmodule




