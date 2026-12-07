
module tb();

reg i_clk;
reg i_rst;
reg [6:0] i_duty_cycle;
wire o_pwm_clk;

pwm_gen #(
    .PERIOD(100),
    .WIDTH(7)
) DUT (
    .i_clk(i_clk),
    .i_rst(i_rst),
    .i_duty_cycle(i_duty_cycle),
    .o_pwm_clk(o_pwm_clk)
);

initial begin
    i_clk = 0;
    forever #5 i_clk = ~i_clk;
end

initial begin
    i_rst = 0;
    i_duty_cycle = 25;

    #20;
    i_rst = 1;

    #1000;
    i_duty_cycle = 50;

    #1000;
    i_duty_cycle = 75;

    #1000;
    i_duty_cycle = 100;

    #1000;
    $finish;
end

endmodule
