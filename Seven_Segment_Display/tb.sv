
module tb();

reg i_clk;
reg i_rst;

reg [3:0] i_digit1;
reg [3:0] i_digit2;
reg [3:0] i_digit3;
reg [3:0] i_digit4;

wire [6:0] o_seg_dis;
wire [3:0] o_dig_sel;

// DUT
seven_seg_disp #(
    .FREQ(1000),
    .REFRESH_RATE(10)
) DUT (
    .i_clk(i_clk),
    .i_rst(i_rst),

    .i_digit1(i_digit1),
    .i_digit2(i_digit2),
    .i_digit3(i_digit3),
    .i_digit4(i_digit4),

    .o_seg_dis(o_seg_dis),
    .o_dig_sel(o_dig_sel)
);

// Clock generation
initial begin
    i_clk = 1'b0;
    forever #5 i_clk = ~i_clk;
end

// Stimulus
initial begin

    i_rst = 1'b0;

    i_digit1 = 4'd1;
    i_digit2 = 4'd2;
    i_digit3 = 4'd3;
    i_digit4 = 4'd4;

    #20;
    i_rst = 1'b1;

    // Observe digit scanning
    #5000;

    // Change input digits
    i_digit1 = 4'd5;
    i_digit2 = 4'd6;
    i_digit3 = 4'd7;
    i_digit4 = 4'd8;

    #5000;

    // Test invalid BCD inputs
    i_digit1 = 4'd10;
    i_digit2 = 4'd11;
    i_digit3 = 4'd12;
    i_digit4 = 4'd13;

    #5000;

    $finish;

end

// Monitor
initial begin
    $monitor("Time=%0t | Reset=%b | Scan=%b | BCD=%d | Digit Select=%b | Segment=%b",
             $time,
             i_rst,
             DUT.r_scan,
             DUT.r_bcd,
             o_dig_sel,
             o_seg_dis);
end

endmodule
