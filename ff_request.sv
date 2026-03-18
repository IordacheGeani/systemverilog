module ff_request (
    input  logic clk,
    input  logic reset,
    input  logic request,
    input  logic clear,
    output logic q
);
    always_ff @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;
        else if (clear)
            q <= 0;
        else if (request)
            q <= 1;
    end
endmodule