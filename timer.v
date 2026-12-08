module timer(
    input clk,
    input rst,
    input en,
    input load,
    input [5:0] load_value,
    output [5:0] state
);
    wire [5:0] decrement;
    wire [5:0] next_state;

    assign decrement[0] = ~state[0];
    assign decrement[1] = state[1] ^ (~state[0]);
    assign decrement[2] = state[2] ^ (~|state[1:0]);
    assign decrement[3] = state[3] ^ (~|state[2:0]);
    assign decrement[4] = state[4] ^ (~|state[3:0]);
    assign decrement[5] = state[5] ^ (~|state[4:0]);

    assign next_state = load ? load_value : (en && (state != 6'd0)) ? decrement : state;


    dff bit0(.D(next_state[0]), .C(clk), .R(rst), .q(state[0]));
    dff bit1(.D(next_state[1]), .C(clk), .R(rst), .q(state[1]));
    dff bit2(.D(next_state[2]), .C(clk), .R(rst), .q(state[2]));
    dff bit3(.D(next_state[3]), .C(clk), .R(rst), .q(state[3]));
    dff bit4(.D(next_state[4]), .C(clk), .R(rst), .q(state[4]));
    dff bit5(.D(next_state[5]), .C(clk), .R(rst), .q(state[5]));
endmodule
