module uart_tx(
    input wire i_tx_clk,
    input wire i_tx_rst,
    input wire i_start_bit,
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

    wire [2:0] indx;
    assign indx = bit_indx;

    always @(posedge i_tx_clk or negedge i_tx_rst) begin
        if (!i_tx_rst) begin
            o_tx_data_out  <= 1'b1;
            o_tx_data_done <= 1'b0;
            o_tx_busy      <= 1'b0;
            bit_indx       <= 3'b0;
            temp_data      <= 8'b0;
        end
        else begin
            case (present_state)

                S0_RESET_STATE: begin
                    o_tx_data_out  <= 1'b1;
                    o_tx_data_done <= 1'b0;
                    o_tx_busy      <= 1'b0;
                    bit_indx       <= 3'b0;
                end

                S1_START_STATE: begin
                    o_tx_data_out  <= 1'b0;
                    o_tx_data_done <= 1'b0;
                    o_tx_busy      <= 1'b1;
                    if (i_start_bit) begin
                        temp_data <= i_data_in;
                        //bit_indx  <= 3'b0;
                    end
                end

                S2_DATA_STATE: begin
                    //o_tx_data_out <= temp_data[bit_indx];
                    //temp_data <= temp_data << 1;
                    if (!(&bit_indx))
                        bit_indx <= bit_indx + 1'b1;
                end

                S3_PARITY_STATE: begin
                    //o_tx_data_out <= ^temp_data;
                end

                S4_STOP_STATE: begin
                    //o_tx_data_out  <= 1'b1;
                    o_tx_data_done <= 1'b1;
                    o_tx_busy      <= 1'b0;
                end

            endcase
        end
    end

    always @(*) begin
        next_state = present_state;
        case (present_state)

            S0_RESET_STATE:
                next_state = S1_START_STATE;

            S1_START_STATE:
                if (i_start_bit)
                    next_state = S2_DATA_STATE;

            S2_DATA_STATE:begin
                o_tx_data_out <= temp_data[bit_indx];
                if (&bit_indx)
                    next_state = S3_PARITY_STATE;
            end
            S3_PARITY_STATE:begin
                o_tx_data_out <= ^temp_data;
                next_state = S4_STOP_STATE;
            end
            S4_STOP_STATE:begin
                o_tx_data_out  <= 1'b1;
                next_state = S0_RESET_STATE;
            end

        endcase
    end

    always @(posedge i_tx_clk or negedge i_tx_rst) begin
        if (!i_tx_rst)
            present_state <= S0_RESET_STATE;
        else
            present_state <= next_state;
    end

endmodule


// module uart_tx (
//   input               clk_i,
//   input               rst_ni,

//   input               tx_enable,
//   input               tick_baud_x16,
//   input  logic        parity_enable,

//   input               wr,
//   input  logic        wr_parity,
//   input   [7:0]       wr_data,
//   output              idle,

//   output logic        tx
// );


//   logic    [3:0] baud_div_q;
//   logic          tick_baud_q;

//   logic    [3:0] bit_cnt_q, bit_cnt_d;
//   logic   [10:0] sreg_q, sreg_d;
//   logic          tx_q, tx_d;

//   assign tx = tx_q;

//   always_ff @(posedge clk_i or negedge rst_ni) begin
//     if (!rst_ni) begin
//       baud_div_q  <= 4'h0;
//       tick_baud_q <= 1'b0;
//     end else if (tick_baud_x16) begin
//       {tick_baud_q, baud_div_q} <= {1'b0,baud_div_q} + 5'h1;
//     end else begin
//       tick_baud_q <= 1'b0;
//     end
//   end

//   always_ff @(posedge clk_i or negedge rst_ni) begin
//     if (!rst_ni) begin
//       bit_cnt_q <= 4'h0;
//       sreg_q    <= 11'h7ff;
//       tx_q      <= 1'b1;
//     end else begin
//       bit_cnt_q <= bit_cnt_d;
//       sreg_q    <= sreg_d;
//       tx_q      <= tx_d;
//     end
//   end

//   always_comb begin
//     if (!tx_enable) begin
//       bit_cnt_d = 4'h0;
//       sreg_d    = 11'h7ff;
//       tx_d      = 1'b1;
//     end else begin
//       bit_cnt_d = bit_cnt_q;
//       sreg_d    = sreg_q;
//       tx_d      = tx_q;
//       if (wr) begin
//         sreg_d    = {1'b1, (parity_enable ? wr_parity : 1'b1), wr_data, 1'b0};
//         bit_cnt_d = (parity_enable ? 4'd11 : 4'd10);
//       end else if (tick_baud_q && (bit_cnt_q != 4'h0)) begin
//         sreg_d    = {1'b1, sreg_q[10:1]};
//         tx_d      = sreg_q[0];
//         bit_cnt_d = bit_cnt_q - 4'h1;
//       end
//     end
//   end

//   assign idle = (tx_enable) ? (bit_cnt_q == 4'h0) : 1'b1;

// endmodule