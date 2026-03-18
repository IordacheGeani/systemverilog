module counter (
    input  logic clk,
    input  logic reset,
    input  logic [2:0] count_max,
    input  logic count_reset,
    output logic [2:0] count,
    output logic reached_max
);
    always_ff @(posedge clk or posedge reset) begin
        if (reset || count_reset)
            count <= 0;
        else if (count == count_max)
            count <= 0;
        else
            count <= count + 1;
    end

    assign reached_max = (count == count_max);
endmodule