
`timescale 1ns / 1ps
module time_counter(
    input  clock,
    input  reset,
    input  tick_1Hz, // from clock_divider
    output reg [5:0] sec,
    output reg [5:0] min,
    output reg [4:0] hour
);
    always @(posedge clock or posedge reset) begin
        if (reset) begin
            sec <= 0;
            min <= 0;
            hour <= 0;
        end else if (tick_1Hz) begin
            if (sec == 59) begin
                sec <= 0;
                if (min == 59) begin
                    min <= 0;
                    if (hour == 23)
                        hour <= 0;
                    else
                        hour <= hour + 1;
                end else begin
                    min <= min + 1;
                end
            end else begin
                sec <= sec + 1;
            end
        end
    end
endmodule