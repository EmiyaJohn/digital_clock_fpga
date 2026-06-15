
`timescale 1ns / 1ps
module clock_divider_1Hz(
    input  clock,      // 100 MHz FPGA clock
    input  reset,
    output reg tick_1Hz
);
    // 100 MHz -> 1 Hz requires 100,000,000 cycles
    localparam DIV_MAX = 100_000_000 - 1;
    reg [26:0] counter; // enough for 100 million

    always @(posedge clock or posedge reset) begin
        if (reset) begin
            counter <= 0;
            tick_1Hz <= 0;
        end else begin
            if (counter == DIV_MAX) begin
                counter <= 0;
                tick_1Hz <= 1;
            end else begin
                counter <= counter + 1;
                tick_1Hz <= 0;
            end
        end
    end
endmodule
