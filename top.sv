module top (
    input  logic clk_100MHz,
    input  logic reset,
    input  logic pedestrian_request,
    output logic pedestrian_red,
    output logic pedestrian_green,
    output logic pedestrian_blue,
    output logic car_red,
    output logic car_green,
    output logic car_blue
);
    logic clk_1Hz;
    logic [2:0] count;
    logic reached_max;
    logic [2:0] count_max;
    logic count_reset;
    logic request_ff;

    clk_div clkdiv (.clk_100MHz(clk_100MHz), .reset(reset), .clk_1Hz(clk_1Hz));
    counter cnt (.clk(clk_1Hz), .reset(reset), .count_max(count_max), .count_reset(count_reset), .count(count), .reached_max(reached_max));
    ff_request flipflop (.clk(clk_1Hz), .reset(reset), .request(pedestrian_request), .clear(count_reset), .q(request_ff));
    fsm controller (.clk(clk_1Hz), .reset(reset), .request(request_ff), .reached_max(reached_max),
        .count_max(count_max), .count_reset(count_reset),
        .pedestrian_red(pedestrian_red), .pedestrian_green(pedestrian_green), .pedestrian_blue(pedestrian_blue),
        .car_red(car_red), .car_green(car_green), .car_blue(car_blue));
endmodule