module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state
);
    reg [5:0] current_state = 6'd0;
    wire [5:0] sum;
    wire carry0, carry1, carry2, carry3, carry4, carry5;
    assign state = current_state;

    full_adder full_adder1(.A(current_state[0]), .B(1'b1), .C(1'b0), .Y(sum[0]), .Cout(carry0));
    full_adder full_adder2(.A(current_state[1]), .B(1'b0), .C(carry0), .Y(sum[1]), .Cout(carry1));
    full_adder full_adder3(.A(current_state[2]), .B(1'b0), .C(carry1), .Y(sum[2]), .Cout(carry2));
    full_adder full_adder4(.A(current_state[3]), .B(1'b0), .C(carry2), .Y(sum[3]), .Cout(carry3));
    full_adder full_adder5(.A(current_state[4]), .B(1'b0), .C(carry3), .Y(sum[4]), .Cout(carry4));
    full_adder full_adder6(.A(current_state[5]), .B(1'b0), .C(carry4), .Y(sum[5]), .Cout(carry5));

    //Check if reset then reset if true or reset if == 59 else update sum
    always @(posedge clk or posedge rst) begin
        if (rst)
            current_state <= 6'd0;
        else if (en) begin
            if (current_state == 6'd59)
                current_state <= 6'd0;
            else
                current_state <= sum;
        end
    end
endmodule
