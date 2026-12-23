`timescale 1ns/1ps

module uart_top_tb;

    // Clock and Reset
    reg clk_i;
    reg rst_ni;

    // UART Control
    reg tx_enable;
    reg rx_enable;

    // Baud Rate
    reg tick_baud_x16;

    // TX Interface
    reg tx_start;
    reg parity_enable;
    reg tx_parity;
    reg [7:0] tx_data;

    wire tx;
    wire tx_idle;

    // RX Interface
    reg parity_odd;
    reg rx;

    wire rx_tick_baud;
    wire rx_valid;
    wire [7:0] rx_data;
    wire rx_idle;
    wire frame_err;
    wire rx_parity_err;


    // DUT Instantiation
    uart_top DUT (
        .clk_i          (clk_i),
        .rst_ni         (rst_ni),

        .tx_enable      (tx_enable),
        .rx_enable      (rx_enable),

        .tick_baud_x16  (tick_baud_x16),

        .tx_start       (tx_start),
        .parity_enable  (parity_enable),
        .tx_parity      (tx_parity),
        .tx_data        (tx_data),

        .tx             (tx),
        .tx_idle        (tx_idle),

        .parity_odd     (parity_odd),
        .rx             (rx),

        .rx_tick_baud   (rx_tick_baud),
        .rx_valid       (rx_valid),
        .rx_data        (rx_data),
        .rx_idle        (rx_idle),
        .frame_err      (frame_err),
        .rx_parity_err  (rx_parity_err)
    );


    // Clock Generation
    initial begin
        clk_i = 1'b0;
        forever #5 clk_i = ~clk_i;
    end


    // 16x Baud Tick Generation
    initial begin
        tick_baud_x16 = 1'b0;

        forever begin
            repeat (10) @(posedge clk_i);
            tick_baud_x16 = 1'b1;
            @(posedge clk_i);
            tick_baud_x16 = 1'b0;
        end
    end


    // Reset Generation
    initial begin
        rst_ni        = 1'b0;
        tx_enable     = 1'b0;
        rx_enable     = 1'b0;

        tx_start      = 1'b0;
        tx_data       = 8'h00;
        tx_parity     = 1'b0;

        parity_enable = 1'b0;
        parity_odd    = 1'b0;

        rx            = 1'b1;

        repeat (5) @(posedge clk_i);
        rst_ni = 1'b1;

        tx_enable = 1'b1;
        rx_enable = 1'b1;

    end


    // Baud Period
    // 16 ticks of tick_baud_x16 = 1 UART bit period
    localparam integer BIT_PERIOD = 1600;


    // TX Task
    task uart_tx_send(input [7:0] data,
                      input       parity_en,
                      input       parity_bit);

        begin
            wait (tx_idle == 1'b1);

            @(negedge clk_i);

            tx_data       = data;
            parity_enable = parity_en;
            tx_parity     = parity_bit;

            tx_start = 1'b1;

            @(negedge clk_i);
            tx_start = 1'b0;

            wait (tx_idle == 1'b1);

            repeat (5) @(posedge clk_i);

        end
    endtask


    // RX Serial Data Generation
    task uart_rx_send(input [7:0] data,
                      input       parity_en,
                      input       parity_bit);

        integer i;

        begin

            parity_enable = parity_en;

            // Start Bit
            rx = 1'b0;
            #(BIT_PERIOD);

            // Data Bits - LSB First
            for (i = 0; i < 8; i = i + 1) begin
                rx = data[i];
                #(BIT_PERIOD);
            end

            // Parity Bit
            if (parity_en) begin
                rx = parity_bit;
                #(BIT_PERIOD);
            end

            // Stop Bit
            rx = 1'b1;
            #(BIT_PERIOD);

            repeat (5) @(posedge clk_i);

        end
    endtask


    // RX Data Monitor
    always @(posedge clk_i) begin

        if (rx_valid) begin

            $display("----------------------------------");
            $display("RX DATA       = %h", rx_data);
            $display("FRAME ERROR   = %b", frame_err);
            $display("PARITY ERROR  = %b", rx_parity_err);
            $display("----------------------------------");

        end

    end


    // Main Test
    initial begin

        wait (rst_ni == 1'b1);
        repeat (10) @(posedge clk_i);

        $display("\n==================================");
        $display("       UART TEST STARTED");
        $display("==================================");


        // TEST 1: TX without parity
        $display("\nTEST 1: TX without parity");

        uart_tx_send(8'hA5, 1'b0, 1'b0);


        // TEST 2: TX with even parity
        $display("\nTEST 2: TX with even parity");

        uart_tx_send(8'h55, 1'b1, ^8'h55);


        // TEST 3: RX without parity
        $display("\nTEST 3: RX without parity");

        parity_odd = 1'b0;

        uart_rx_send(8'hA5, 1'b0, 1'b0);

        if (rx_data == 8'hA5)
            $display("RX TEST PASSED");
        else
            $display("RX TEST FAILED: Expected A5, Got %h", rx_data);


        // TEST 4: RX with even parity
        $display("\nTEST 4: RX with even parity");

        parity_odd = 1'b0;

        uart_rx_send(8'h55, 1'b1, ^8'h55);

        if (rx_data == 8'h55 && !rx_parity_err)
            $display("RX PARITY TEST PASSED");
        else
            $display("RX PARITY TEST FAILED");


        // TEST 5: RX with odd parity
        $display("\nTEST 5: RX with odd parity");

        parity_odd = 1'b1;

        uart_rx_send(8'hAA, 1'b1, ~(^8'hAA));

        if (rx_data == 8'hAA && !rx_parity_err)
            $display("RX ODD PARITY TEST PASSED");
        else
            $display("RX ODD PARITY TEST FAILED");


        // TEST COMPLETED
        $display("\n==================================");
        $display("       UART TEST COMPLETED");
        $display("==================================");

        #100;
        $finish;

    end

endmodule
