module pwm_gen #(
    parameter WIDTH = 7,
    parameter PERIOD = 100
)
(
    input wire i_clk,
    input wire i_rst,
    input wire [WIDTH-1:0] i_duty_cycle,
    output wire o_pwm_clk
);

reg [WIDTH-1:0] r_count;

always@(posedge i_clk or negedge i_rst)begin
    if(!i_rst)begin
        r_count <= 'h0;
    end
    else begin
        if(r_count == PERIOD-1)begin
            r_count <= 'h0;
        end
        else begin
            r_count <= r_count + 1;
        end
    end
end

assign o_pwm_clk = (r_count < i_duty_cycle);

endmodule