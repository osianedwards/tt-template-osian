/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_osian_beam_controller (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);

    // ui_in[1:0] selects one of four beam-control patterns.
    reg [7:0] beam_pattern;

    always @(*) begin
        case (ui_in[1:0])
            2'b00: beam_pattern = 8'b0000_0001;
            2'b01: beam_pattern = 8'b0000_0010;
            2'b10: beam_pattern = 8'b0000_0100;
            2'b11: beam_pattern = 8'b0000_1000;
            default: beam_pattern = 8'b0000_0000;
        endcase
    end

    assign uo_out = beam_pattern;

    // Bidirectional pins are unused in this first version.
    assign uio_out = 8'b0000_0000;
    assign uio_oe  = 8'b0000_0000;

    // Prevent warnings for currently unused inputs.
    wire _unused = &{ena, clk, rst_n, uio_in, 1'b0};

endmodule
