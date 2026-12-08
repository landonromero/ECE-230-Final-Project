module timer(
    input clk,
    input rst,
    input en,
    input load,
    input [5:0] load_value,
    output [5:0] state
);
    reg [5:0] current_state = 6'd0;
    wire [5:0] decrement;
    assign state = current_state;

    assign decrement[0] = ~current_state[0];
    assign decrement[1] = current_state[1] ^ (~current_state[0]);
    assign decrement[2] = current_state[2] ^ (~|current_state[1:0]);
    assign decrement[3] = current_state[3] ^ (~|current_state[2:0]);
    assign decrement[4] = current_state[4] ^ (~|current_state[3:0]);
    assign decrement[5] = current_state[5] ^ (~|current_state[4:0]);

    //Check if reset else check if load then load else decrease count and update
    always @(posedge clk or posedge rst) begin
        if (rst)
            current_state <= 6'd0;
        else if (load)
            current_state <= load_value;
        else if (en && (current_state != 6'd0))
            current_state <= decrement;
    end
endmodule
