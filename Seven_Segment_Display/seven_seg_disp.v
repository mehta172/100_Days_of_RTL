module seven_seg_disp #(
    parameter FREQ = 50000000,
    parameter REFRESH_RATE = 1000
)
    (
    input wire i_clk,
    input wire i_rst,

    input wire [3:0] i_digit1,
    input wire [3:0] i_digit2,
    input wire [3:0] i_digit3,
    input wire [3:0] i_digit4,

    output reg [6:0] o_seg_dis,
    output reg [3:0] o_dig_sel
);

localparam DIV_COUNT = (FREQ / (REFRESH_RATE * 4));

reg [$clog2(DIV_COUNT)-1:0] r_count;
reg [1:0] r_scan;
reg [3:0] r_bcd;

always@(posedge i_clk or negedge i_rst)begin
    if(!i_rst)begin
        r_count <= 'h0;
        r_scan <= 2'b00;
    end
    else begin
        if(r_count == DIV_COUNT-1)begin
            r_count <= 'h0;
            r_scan  <= r_scan + 1;
        end
        else begin
            r_count <= r_count + 1;
        end
    end
end

always@(*)begin
    case(r_scan)
        2'b00:begin 
            r_bcd = i_digit1;
            o_dig_sel = 4'b0001;
        end
        2'b01:begin 
            r_bcd = i_digit2;
            o_dig_sel = 4'b0010;
        end
        2'b10:begin 
            r_bcd = i_digit3;
            o_dig_sel = 4'b0100;
        end
        2'b11:begin 
            r_bcd = i_digit4;
            o_dig_sel = 4'b1000;
        end
        default: begin
            r_bcd = 4'd0;
            o_dig_sel = 4'b0000;
        end
    endcase
end

always@(*)begin
    case(r_bcd)
        //                7'b abcdefg
        4'd0 : o_seg_dis = 7'b1111110;
        4'd1 : o_seg_dis = 7'b0110000;
        4'd2 : o_seg_dis = 7'b1101101;
        4'd3 : o_seg_dis = 7'b1111001;
        4'd4 : o_seg_dis = 7'b0110011;
        4'd5 : o_seg_dis = 7'b1011011;
        4'd6 : o_seg_dis = 7'b1011111;
        4'd7 : o_seg_dis = 7'b1110000;
        4'd8 : o_seg_dis = 7'b1111111;
        4'd9 : o_seg_dis = 7'b1111011;

        default : o_seg_dis = 7'b0000000;
    endcase
end
    
endmodule