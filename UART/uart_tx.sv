
module uart_tx(
    input wire i_tx_clk,
    input wire i_tx_rst,
    input wire i_start_bit,
    input wire i_tick_baud,
    input wire [7:0] i_data_in,
    output reg o_tx_data_out,
    output reg o_tx_data_done,
    output reg o_tx_busy
);

    typedef enum logic [2:0] {
        S0_RESET_STATE  = 3'b000,
        S1_START_STATE  = 3'b001,
        S2_DATA_STATE   = 3'b010,
        S3_PARITY_STATE = 3'b011,
        S4_STOP_STATE   = 3'b100
    } state_t;

    state_t present_state, next_state;

    reg [7:0] temp_data;
    reg [2:0] bit_indx;

    // State Register

    always @(posedge i_tx_clk or negedge i_tx_rst) begin
        if (!i_tx_rst)
            present_state <= S0_RESET_STATE;
        else
            present_state <= next_state;
    end

    // Next State Logic

    always @(*) begin
        next_state = present_state;

        case (present_state)

            S0_RESET_STATE: begin
                if (i_start_bit)
                    next_state = S1_START_STATE;
            end

            S1_START_STATE: begin
                if (i_tick_baud)
                    next_state = S2_DATA_STATE;
            end

            S2_DATA_STATE: begin
                if (i_tick_baud && (&bit_indx))
                    next_state = S3_PARITY_STATE;
            end

            S3_PARITY_STATE: begin
                if (i_tick_baud)
                    next_state = S4_STOP_STATE;
            end

            S4_STOP_STATE: begin
                if (i_tick_baud)
                    next_state = S0_RESET_STATE;
            end

            default:
                next_state = S0_RESET_STATE;

        endcase
    end

    // Data Path and Output Logic

    always @(posedge i_tx_clk or negedge i_tx_rst) begin
        if (!i_tx_rst) begin
            temp_data      <= 8'b0;
            bit_indx       <= 3'b0;
            o_tx_data_done <= 1'b0;
        end
        else begin

            o_tx_data_done <= 1'b0;

            case (present_state)

                S0_RESET_STATE: begin
                    bit_indx <= 3'b0;

                    if (i_start_bit)
                        temp_data <= i_data_in;
                end

                S1_START_STATE: begin
                    if (i_tick_baud)
                        bit_indx <= 3'b0;
                end

                S2_DATA_STATE: begin
                    if (i_tick_baud) begin
                        if (bit_indx != 3'd7)
                            bit_indx <= bit_indx + 1'b1;
                    end
                end

                S3_PARITY_STATE: begin
                    // Even parity is generated in output logic
                end

                S4_STOP_STATE: begin
                    if (i_tick_baud)
                        o_tx_data_done <= 1'b1;
                end

                default: begin
                    bit_indx <= 3'b0;
                end

            endcase
        end
    end

    // TX Output Logic

    always @(*) begin

        o_tx_data_out = 1'b1;
        o_tx_busy     = 1'b0;

        case (present_state)

            S0_RESET_STATE: begin
                o_tx_data_out = 1'b1;
                o_tx_busy     = 1'b0;
            end

            S1_START_STATE: begin
                o_tx_data_out = 1'b0;
                o_tx_busy     = 1'b1;
            end

            S2_DATA_STATE: begin
                o_tx_data_out = temp_data[bit_indx];
                o_tx_busy     = 1'b1;
            end

            S3_PARITY_STATE: begin
                o_tx_data_out = ^temp_data;
                o_tx_busy     = 1'b1;
            end

            S4_STOP_STATE: begin
                o_tx_data_out = 1'b1;
                o_tx_busy     = 1'b1;
            end

            default: begin
                o_tx_data_out = 1'b1;
                o_tx_busy     = 1'b0;
            end

        endcase
    end

endmodule
