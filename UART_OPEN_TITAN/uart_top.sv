`include "uart_tx.sv"
`include "uart_rx.sv"

module uart_top (
    input               clk_i,
    input               rst_ni,

    // UART Control
    input               tx_enable,
    input               rx_enable,

    // Baud Rate
    input               tick_baud_x16,

    // TX Interface
    input               tx_start,
    input               parity_enable,
    input               tx_parity,
    input       [7:0]   tx_data,

    output              tx,
    output              tx_idle,

    // RX Interface
    input               parity_odd,
    input               rx,

    output              rx_tick_baud,
    output              rx_valid,
    output      [7:0]   rx_data,
    output              rx_idle,
    output              frame_err,
    output              rx_parity_err
);

    // ------------------------------------------------
    // UART TX Instance
    // ------------------------------------------------

    uart_tx u_uart_tx (
        .clk_i          (clk_i),
        .rst_ni         (rst_ni),

        .tx_enable      (tx_enable),
        .tick_baud_x16  (tick_baud_x16),

        .parity_enable  (parity_enable),

        .wr             (tx_start),
        .wr_parity      (tx_parity),
        .wr_data        (tx_data),

        .idle           (tx_idle),
        .tx             (tx)
    );


    // ------------------------------------------------
    // UART RX Instance
    // ------------------------------------------------

    uart_rx u_uart_rx (
        .clk_i          (clk_i),
        .rst_ni         (rst_ni),

        .rx_enable      (rx_enable),
        .tick_baud_x16  (tick_baud_x16),

        .parity_enable  (parity_enable),
        .parity_odd     (parity_odd),

        .tick_baud      (rx_tick_baud),
        .rx_valid       (rx_valid),
        .rx_data        (rx_data),
        .idle           (rx_idle),
        .frame_err      (frame_err),
        .rx_parity_err  (rx_parity_err),

        .rx             (rx)
    );

endmodule

