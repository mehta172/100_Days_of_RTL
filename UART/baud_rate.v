
module baud_rate #(
    parameter clk_rate = 150000000,
    parameter Baud_rate = 9600
)(
    input  logic i_clk,
    output logic o_tx_clk,
    output logic o_rx_clk
);

    // TX: One tick per baud period
    localparam Rate_tx = clk_rate / Baud_rate;

    // RX: 16x oversampling
    localparam Rate_rx = clk_rate / (Baud_rate * 16);

    localparam Rate_tx_cnt_width = (Rate_tx > 1) ? $clog2(Rate_tx) : 1;
    localparam Rate_rx_cnt_width = (Rate_rx > 1) ? $clog2(Rate_rx) : 1;

    reg [Rate_tx_cnt_width-1:0] tx_counter = 0;
    reg [Rate_rx_cnt_width-1:0] rx_counter = 0;

    initial begin
        o_tx_clk = 1'b0;
        o_rx_clk = 1'b0;
    end

    // TX baud tick
    always @(posedge i_clk) begin
        o_tx_clk <= 1'b0;

        if (tx_counter == Rate_tx - 1) begin
            tx_counter <= 0;
            o_tx_clk <= 1'b1;
        end
        else begin
            tx_counter <= tx_counter + 1'b1;
        end
    end

    // RX 16x baud tick
    always @(posedge i_clk) begin
        o_rx_clk <= 1'b0;

        if (rx_counter == Rate_rx - 1) begin
            rx_counter <= 0;
            o_rx_clk <= 1'b1;
        end
        else begin
            rx_counter <= rx_counter + 1'b1;
        end
    end

endmodule
