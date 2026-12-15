`timescale 1ns / 1ps

module uart_tx_tb;

    // Inputs
    reg i_tx_clk;
    reg i_tx_rst;
    reg i_start_bit;
    reg [7:0] i_data_in;
    //reg i_parity_bit;
    //reg i_stop_bit;

    // Outputs
    wire o_tx_data_out;
    wire o_tx_data_done;
    wire o_tx_busy;

    // Instantiate the UART Transmitter
    uart_tx DUT (
        .i_tx_clk(i_tx_clk),
        .i_tx_rst(i_tx_rst),
        .i_start_bit(i_start_bit),
        .i_data_in(i_data_in),
        //.i_parity_bit(i_parity_bit),
        //.i_stop_bit(i_stop_bit),
        .o_tx_data_out(o_tx_data_out),
        .o_tx_data_done(o_tx_data_done),
        .o_tx_busy(o_tx_busy)
    );

    // Clock generation
    initial i_tx_clk = 1;
    always #1 i_tx_clk = ~i_tx_clk; // 10ns period => 100MHz clock

    initial begin
        // Initialize inputs
        i_tx_rst = 0;
        i_start_bit = 0;
        i_data_in = 8'b10100011;
        //i_parity_bit = 0;
        //i_stop_bit = 1;

        // Apply reset
        #4;
        i_tx_rst = 1;

        // Wait a bit before starting transmission
        #2;
        //@(posedge i_tx_clk)
        // Set data to transmit
        //i_data_in = 8'b10101011; // Example data        // Enable parity
        //i_stop_bit = 1;

        // Pulse start bit to begin transmission
        i_start_bit = 1;
        #2;
        i_start_bit = 0;

        // Wait for transmission to complete
        wait(o_tx_data_done);
        #100;

        // Finish simulation
        $display("Transmission completed.");
        
        $finish;
        //$stop;
    end

endmodule


// module uart_tx_tb;

//     reg clk_i;
//     reg rst_ni;

//     reg tx_enable;
//     reg tick_baud_x16;
//     reg parity_enable;

//     reg wr;
//     reg wr_parity;
//     reg [7:0] wr_data;

//     wire idle;
//     wire tx;

//     // DUT instantiation
//     uart_tx DUT (
//         .clk_i          (clk_i),
//         .rst_ni         (rst_ni),
//         .tx_enable      (tx_enable),
//         .tick_baud_x16  (tick_baud_x16),
//         .parity_enable  (parity_enable),
//         .wr             (wr),
//         .wr_parity      (wr_parity),
//         .wr_data        (wr_data),
//         .idle           (idle),
//         .tx             (tx)
//     );

//     // Clock generation: 10 ns period
//     initial begin
//         clk_i = 1'b0;
//         forever #5 clk_i = ~clk_i;
//     end

//     // Generate one 16x baud tick
//     task baud_tick;
//         begin
//             repeat (16) begin
//                 @(negedge clk_i);
//                 tick_baud_x16 = 1'b1;
//             end

//             @(negedge clk_i);
//             tick_baud_x16 = 1'b0;

//             // Allow baud divider to update
//             wait (DUT.tick_baud_q == 1'b1);
//             @(negedge clk_i);
//         end
//     endtask

//     // Apply reset
//     task reset_dut;
//         begin
//             rst_ni        = 1'b0;
//             tx_enable     = 1'b0;
//             tick_baud_x16 = 1'b0;
//             parity_enable = 1'b0;
//             wr            = 1'b0;
//             wr_parity     = 1'b0;
//             wr_data       = 8'h00;

//             repeat (3) @(negedge clk_i);
//             rst_ni = 1'b1;

//             @(negedge clk_i);
//         end
//     endtask

//     // Load data into transmitter
//     task load_data(input [7:0] data, input parity_en,
//                    input parity_bit);
//         begin
//             @(negedge clk_i);
//             wr            = 1'b1;
//             wr_data       = data;
//             parity_enable = parity_en;
//             wr_parity     = parity_bit;

//             @(negedge clk_i);
//             wr = 1'b0;
//         end
//     endtask

//     // Check transmitted bit
//     task check_tx(input expected_bit, input [8*20:1] bit_name);
//         begin
//             baud_tick();

//             if (tx !== expected_bit) begin
//                 $display("FAIL: %0s Expected=%b Actual=%b Time=%0t",
//                          bit_name, expected_bit, tx, $time);
//             end
//             else begin
//                 $display("PASS: %0s TX=%b Time=%0t",
//                          bit_name, tx, $time);
//             end
//         end
//     endtask

//     // Main test sequence
//     initial begin

//         $display("----------------------------------");
//         $display(" UART TX TESTBENCH STARTED");
//         $display("----------------------------------");

//         reset_dut();

//         // Enable transmitter
//         tx_enable = 1'b1;

//         // Check reset/idle condition
//         if (tx !== 1'b1 || idle !== 1'b1)
//             $display("FAIL: Reset/Idle check");
//         else
//             $display("PASS: Reset/Idle check");

//         // ---------------------------------
//         // TEST 1: Transmission without parity
//         // Data = 8'hA5
//         // ---------------------------------

//         $display("\nTEST 1: UART TX WITHOUT PARITY");

//         load_data(8'hA5, 1'b0, 1'b0);

//         // Start bit
//         check_tx(1'b0, "START BIT");

//         // Data bits: LSB first
//         check_tx(1'b1, "DATA BIT 0");
//         check_tx(1'b0, "DATA BIT 1");
//         check_tx(1'b1, "DATA BIT 2");
//         check_tx(1'b0, "DATA BIT 3");
//         check_tx(1'b0, "DATA BIT 4");
//         check_tx(1'b1, "DATA BIT 5");
//         check_tx(1'b0, "DATA BIT 6");
//         check_tx(1'b1, "DATA BIT 7");

//         // Stop bit
//         check_tx(1'b1, "STOP BIT");

//         // Check idle
//         @(negedge clk_i);
//         if (idle !== 1'b1)
//             $display("FAIL: Idle check after transmission");
//         else
//             $display("PASS: Idle check after transmission");


//         // ---------------------------------
//         // TEST 2: Transmission with parity
//         // Data = 8'h53
//         // External parity = 1
//         // ---------------------------------

//         $display("\nTEST 2: UART TX WITH PARITY");

//         load_data(8'h53, 1'b1, 1'b1);

//         // Start bit
//         check_tx(1'b0, "START BIT");

//         // Data bits: LSB first
//         check_tx(1'b1, "DATA BIT 0");
//         check_tx(1'b1, "DATA BIT 1");
//         check_tx(1'b0, "DATA BIT 2");
//         check_tx(1'b0, "DATA BIT 3");
//         check_tx(1'b1, "DATA BIT 4");
//         check_tx(1'b0, "DATA BIT 5");
//         check_tx(1'b1, "DATA BIT 6");
//         check_tx(1'b0, "DATA BIT 7");

//         // Parity bit
//         check_tx(1'b1, "PARITY BIT");

//         // Stop bit
//         check_tx(1'b1, "STOP BIT");

//         // Check idle
//         @(negedge clk_i);
//         if (idle !== 1'b1)
//             $display("FAIL: Idle check after parity transmission");
//         else
//             $display("PASS: Idle check after parity transmission");


//         // ---------------------------------
//         // TEST 3: Disable transmitter
//         // ---------------------------------

//         $display("\nTEST 3: TX DISABLE");

//         tx_enable = 1'b0;

//         @(negedge clk_i);

//         if (tx !== 1'b1 || idle !== 1'b1)
//             $display("FAIL: TX disable check");
//         else
//             $display("PASS: TX disable check");

//         $display("\n----------------------------------");
//         $display(" UART TX TESTBENCH COMPLETED");
//         $display("----------------------------------");

//         #20;
//         $finish;
//     end

// endmodule
