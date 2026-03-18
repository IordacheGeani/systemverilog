`timescale 1ns/1ps

module tb_top;
    logic clk_100MHz;
    logic reset;
    logic pedestrian_request;
    logic pedestrian_red, pedestrian_green, pedestrian_blue;
    logic car_red, car_green, car_blue;

    top DUT (
        .clk_100MHz(clk_100MHz),
        .reset(reset),
        .pedestrian_request(pedestrian_request),
        .pedestrian_red(pedestrian_red),
        .pedestrian_green(pedestrian_green),
        .pedestrian_blue(pedestrian_blue),
        .car_red(car_red),
        .car_green(car_green),
        .car_blue(car_blue)
    );

    // Ceas 100 MHz = 10ns perioada
    always #5 clk_100MHz = ~clk_100MHz;

    initial begin
        $display("Start test...");
        $dumpfile("test.vcd");
        $dumpvars(0, DUT);

        clk_100MHz = 0;
        reset = 1;
        pedestrian_request = 0;
        #100;
        reset = 0;

        #400;
        pedestrian_request = 1;
        #20;
        pedestrian_request = 0;

        #1000;
        pedestrian_request = 1;
        #20;
        pedestrian_request = 0;

        #2000;
        $finish;
    end
endmodule