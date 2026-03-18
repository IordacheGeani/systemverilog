module clk_div (
    input  logic clk_100MHz,
    input  logic reset,
    output logic clk_1Hz
);
    logic [25:0] count;

    always_ff @(posedge clk_100MHz or posedge reset) begin
        if (reset) begin
            count <= 0;
            clk_1Hz <= 0;
        end else if (count == 49_999_999) begin
            count <= 0;
            clk_1Hz <= ~clk_1Hz;
        end else begin
            count <= count + 1;
        end
    end
endmodule