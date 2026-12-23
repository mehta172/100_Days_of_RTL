// module uart_rx (
//     input  wire        i_rx_clk,
//     input  wire        i_rx_rst,
//     input  wire        i_tx_rx_data,
//     output reg  [7:0]  o_rx_data,
//     output reg         o_rx_data_valid,
//     output reg         o_rx_data_error,
//     output reg         o_rx_busy
// );

//     // FSM states
//     typedef enum logic [2:0] {
//         S_RESET  = 3'b000,
//         S_START  = 3'b001,
//         S_DATA   = 3'b010,
//         S_PARITY = 3'b011,
//         S_STOP   = 3'b100
//     } state_t;

//     state_t present_state, next_state;

//     reg [7:0] temp_data;
//     reg [2:0] bit_index;
//     reg       parity_bit;
//     reg       flag =0;

//     // State Register

//     always @(posedge i_rx_clk or negedge i_rx_rst) begin
//         if (!i_rx_rst)
//             present_state <= S_RESET;
//         else
//             present_state <= next_state;
//     end

//     //  Next State Logic

//     always @(*) begin
//         next_state = present_state;
//         case (present_state)

//             S_RESET:
//                 next_state = S_START;

//             S_START:
//                 if (i_tx_rx_data == 1'b0)
//                     next_state = S_DATA;

//             S_DATA:
//                 if (bit_index == 3'd7)
//                     next_state = S_PARITY;

//             S_PARITY: begin
//                 next_state = S_STOP;
//                 //flag = 0;
//             end
//             S_STOP:
//                 next_state = S_RESET;

//             default:
//                 next_state = S_RESET;

//         endcase
//     end

//     //  Data Path & Output Logic

//     always @(posedge i_rx_clk or negedge i_rx_rst) begin
//         if (!i_rx_rst) begin
//             temp_data        <= 8'b0;
//             bit_index        <= 3'b0;
//             o_rx_data        <= 8'b0;
//             o_rx_data_valid  <= 1'b0;
//             o_rx_data_error  <= 1'b0;
//             o_rx_busy        <= 1'b0;
//             parity_bit       <= 1'b0;
//         end
//         else begin
//             o_rx_data_valid <= 1'b0;

//             case (present_state)

//                 S_START: begin
//                     o_rx_busy  <= 1'b1;
//                     bit_index  <= 3'b0;
//                     temp_data  <= 'h0;
//                 end

//                 S_DATA: begin
//                     temp_data[bit_index] <= i_tx_rx_data;

//                     if(bit_index == 3'd7)begin
//                         bit_index <= 3'd0;
//                         flag <= 1;
//                     end
//                     else begin
//                         bit_index <= bit_index + 1'b1;
//                     end
//                 end

//                 S_PARITY: begin
//                     parity_bit <= i_tx_rx_data;
//                 end

//                 S_STOP: begin
//                     o_rx_busy <= 1'b0;
//                     if (i_tx_rx_data == 1'b1) begin
//                         o_rx_data       <= temp_data;
//                         o_rx_data_valid <= 1'b1;
//                         o_rx_data_error <= (parity_bit != ^temp_data);
//                     end
//                 end

//             endcase
//         end
//     end

// endmodule


module uart_rx (
    input  logic       i_rx_clk,
    input  logic       i_rx_rst,
    input  logic       i_tick_baud,
    input  logic       i_tx_rx_data,
    output logic [7:0] o_rx_data,
    output logic       o_rx_data_valid,
    output logic       o_rx_data_error,
    output logic       o_rx_busy
);

    typedef enum logic [1:0] {
        S_IDLE   = 2'b00,
        S_DATA   = 2'b01,
        S_PARITY = 2'b10,
        S_STOP   = 2'b11
    } state_t;

    state_t present_state, next_state;

    logic [7:0] temp_data;
    logic [2:0] bit_index;
    logic       parity_bit;

    // 1. State Register
    always_ff @(posedge i_rx_clk or negedge i_rx_rst) begin
        if (!i_rx_rst)
            present_state <= S_IDLE;
        else
            present_state <= next_state;
    end

    // 2. Next-State Logic
    always_comb begin
        next_state = present_state;

        case (present_state)

            S_IDLE: begin
                if (i_tx_rx_data == 1'b0)
                    next_state = S_DATA;
            end

            S_DATA: begin
                if (i_tick_baud && bit_index == 3'd7)
                    next_state = S_PARITY;
            end

            S_PARITY: begin
                if (i_tick_baud)
                    next_state = S_STOP;
            end

            S_STOP: begin
                if (i_tick_baud)
                    next_state = S_IDLE;
            end

            default: begin
                next_state = S_IDLE;
            end

        endcase
    end

    // 3. Datapath and Output Logic
    always_ff @(posedge i_rx_clk or negedge i_rx_rst) begin
        if (!i_rx_rst) begin
            temp_data       <= 8'b0;
            bit_index       <= 3'b0;
            parity_bit      <= 1'b0;
            o_rx_data       <= 8'b0;
            o_rx_data_valid <= 1'b0;
            o_rx_data_error <= 1'b0;
            o_rx_busy       <= 1'b0;
        end
        else begin

            o_rx_data_valid <= 1'b0;

            case (present_state)

                S_IDLE: begin
                    bit_index <= 3'b0;

                    if (i_tx_rx_data == 1'b0) begin
                        temp_data       <= 8'b0;
                        o_rx_busy       <= 1'b1;
                        o_rx_data_error <= 1'b0;
                    end
                    else begin
                        o_rx_busy <= 1'b0;
                    end
                end

                S_DATA: begin
                    if (i_tick_baud) begin

                        temp_data[bit_index] <= i_tx_rx_data;

                        if (bit_index == 3'd7)
                            bit_index <= 3'b0;
                        else
                            bit_index <= bit_index + 1'b1;

                    end
                end

                S_PARITY: begin
                    if (i_tick_baud)
                        parity_bit <= i_tx_rx_data;
                end

                S_STOP: begin
                    if (i_tick_baud) begin

                        o_rx_busy <= 1'b0;

                        if (i_tx_rx_data == 1'b1) begin
                            o_rx_data       <= temp_data;
                            o_rx_data_valid <= 1'b1;
                            o_rx_data_error <= (parity_bit != ^temp_data);
                        end
                        else begin
                            o_rx_data_error <= 1'b1;
                        end

                    end
                end

                default: begin
                    o_rx_busy <= 1'b0;
                end

            endcase
        end
    end

endmodule

