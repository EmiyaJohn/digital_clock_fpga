
`timescale 1ns / 1ps
module top(
    input  clock, // 100 MHz
    input  reset,
    // OLED SPI interface
    output oled_spi_clk,
    output oled_spi_data,
    output oled_vdd,
    output oled_vbat,
    output oled_reset_n,
    output oled_dc_n
);

    // === Time generation ===
    wire tick_1Hz;
    wire [5:0] sec, min;
    wire [4:0] hour;

    clock_divider_1Hz CD1(
        .clock(clock),
        .reset(reset),
        .tick_1Hz(tick_1Hz)
    );

    time_counter TC(
        .clock(clock),
        .reset(reset),
        .tick_1Hz(tick_1Hz),
        .sec(sec),
        .min(min),
        .hour(hour)
    );

    // === Convert to ASCII ===
    wire [7:0] time_chars [0:7];
    time_to_ascii T2A(
        .hour(hour),
        .min(min),
        .sec(sec),
        .chars(time_chars)
    );

    // === Display control ===
    reg [3:0] index = 0;
    reg [7:0] current_char;
    reg sendDataValid;
    wire sendDone;

    always @(posedge clock or posedge reset) begin
        if (reset) begin
            index <= 0;
            sendDataValid <= 0;
        end else if (tick_1Hz) begin
            // restart sending at each 1Hz tick
            index <= 0;
            sendDataValid <= 1;
        end else if (sendDone && sendDataValid) begin
            if (index == 8) begin
                sendDataValid <= 0;
            end else begin
                index <= index + 1;
            end
        end
    end

    always @(*) begin
        current_char = time_chars[index];
    end

    oledControl OC(
        .clock(clock),
        .reset(reset),
        .oled_spi_clk(oled_spi_clk),
        .oled_spi_data(oled_spi_data),
        .oled_vdd(oled_vdd),
        .oled_vbat(oled_vbat),
        .oled_reset_n(oled_reset_n),
        .oled_dc_n(oled_dc_n),
        .sendData(current_char[6:0]), // charROM uses 7-bit ASCII
        .sendDataValid(sendDataValid),
        .sendDone(sendDone)
    );
endmodule