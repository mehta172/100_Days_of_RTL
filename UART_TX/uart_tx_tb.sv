
`timescale 1ns/1ps

module uart_tx_tb;

    // Clock and Reset
    reg i_tx_clk;
    reg i_tx_rst;

    // Inputs
    reg       i_start_bit;
    reg       i_baud_tick;
    reg [7:0] i_data_in;

    // Outputs
    wire o_tx_data_out;
    wire o_tx_data_done;
    wire o_tx_busy;

    // DUT Instantiation
    uart_tx DUT (
        .i_tx_clk       (i_tx_clk),
        .i_tx_rst       (i_tx_rst),
        .i_start_bit    (i_start_bit),
        .i_baud_tick    (i_baud_tick),
        .i_data_in      (i_data_in),
        .o_tx_data_out  (o_tx_data_out),
        .o_tx_data_done (o_tx_data_done),
        .o_tx_busy      (o_tx_busy)
    );

    // Clock Generation: 100 MHz
    initial begin
        i_tx_clk = 1'b0;
        forever #5 i_tx_clk = ~i_tx_clk;
    end

    // External Baud Tick Generation
    // One input tick every 10 clock cycles
    initial begin
        i_baud_tick = 1'b0;

        forever begin
            repeat(10) @(negedge i_tx_clk);
            i_baud_tick = 1'b1;

            @(negedge i_tx_clk);
            i_baud_tick = 1'b0;
        end
    end

    // Stimulus
    initial begin

        i_tx_rst    = 1'b0;
        i_start_bit = 1'b0;
        i_data_in   = 8'h00;

        // Apply Reset
        repeat(5) @(posedge i_tx_clk);
        i_tx_rst = 1'b1;

        // Wait for reset release
        repeat(5) @(posedge i_tx_clk);

        // First Transmission: A5
        $display("\n--------------------------------");
        $display("Starting UART TX: Data = A5");
        $display("--------------------------------");

        i_data_in   = 8'hA5;
        i_start_bit = 1'b1;

        // Wait until transmitter becomes busy
        //wait(o_tx_busy == 1'b1);

        @(posedge i_tx_clk);
        i_start_bit = 1'b0;

        // Wait until transmission completes
        wait(o_tx_data_done == 1'b1);

        $display("First Transmission Completed");

        repeat(175) @(posedge i_tx_clk);

        // Second Transmission: 3C
        $display("\n--------------------------------");
        $display("Starting UART TX: Data = 3C");
        $display("--------------------------------");

        i_data_in   = 8'h3C;
        i_start_bit = 1'b1;

        wait(o_tx_busy == 1'b1);

        @(posedge i_tx_clk);
        i_start_bit = 1'b0;

        wait(o_tx_data_done == 1'b1);

        $display("Second Transmission Completed");

        repeat(180) @(posedge i_tx_clk);

        $display("\nSimulation Completed");

        $finish;
    end

    // Monitor
    initial begin
        $monitor("TIME=%0t | RST=%b | START=%b | DATA=%h | TX=%b | BUSY=%b | DONE=%b",
                 $time,
                 i_tx_rst,
                 i_start_bit,
                 i_data_in,
                 o_tx_data_out,
                 o_tx_busy,
                 o_tx_data_done);
    end

    // Simulation Timeout
    initial begin
        #2000000;
        $display("ERROR: Simulation Timeout");
        $finish;
    end

endmodule
