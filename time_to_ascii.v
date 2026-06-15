
`timescale 1ns / 1ps
module time_to_ascii(
    input  [4:0] hour,
    input  [5:0] min,
    input  [5:0] sec,
    output [7:0] chars [0:7] // HH:MM:SS (8 chars including colons)
);
    wire [3:0] h_tens = hour / 10;
    wire [3:0] h_ones = hour % 10;
    wire [3:0] m_tens = min / 10;
    wire [3:0] m_ones = min % 10;
    wire [3:0] s_tens = sec / 10;
    wire [3:0] s_ones = sec % 10;

    assign chars[0] = "0" + h_tens;
    assign chars[1] = "0" + h_ones;
    assign chars[2] = ":";
    assign chars[3] = "0" + m_tens;
    assign chars[4] = "0" + m_ones;
    assign chars[5] = ":";
    assign chars[6] = "0" + s_tens;
    assign chars[7] = "0" + s_ones;
endmodule