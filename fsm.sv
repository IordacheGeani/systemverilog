module fsm (
    input  logic clk,
    input  logic reset,
    input  logic request,
    input  logic reached_max,
    output logic [2:0] count_max,
    output logic count_reset,
    output logic pedestrian_red,
    output logic pedestrian_green,
    output logic pedestrian_blue,
    output logic car_red,
    output logic car_green,
    output logic car_blue
);
    typedef enum logic [1:0] {
        Q0, Q1, Q2, Q3
    } state_t;

    state_t state, next;

    always_ff @(posedge clk or posedge reset) begin
        if (reset)
            state <= Q0;
        else
            state <= next;
    end

    always_comb begin
        next = state;
        count_max = 3'd7;
        count_reset = 0;

        case (state)
            Q0: begin
                count_max = 3'd7;
                if (reached_max) next = Q1;
            end

            Q1: begin
                count_max = 3'd7;
                if (reached_max)
                    next = (request ? Q3 : Q2);
            end

            Q2: begin
                count_max = 3'd3;
                if (reached_max) next = Q3;
            end

            Q3: begin
                count_max = 3'd3;
                if (reached_max) next = Q0;
            end
        endcase

        count_reset = (state != next);
    end

    always_comb begin
        pedestrian_red = 0;
        pedestrian_green = 0;
        pedestrian_blue = 0;
        car_red = 0;
        car_green = 0;
        car_blue = 0;

        case (state)
            Q0: begin
                car_red = 1;
                pedestrian_green = 1;
            end
            Q1: begin
                car_green = 1;
                pedestrian_red = 1;
            end
            Q2: begin
                car_green = 1;
                pedestrian_red = 1;
            end
            Q3: begin
                car_red = 1;
                car_green = 1;
                pedestrian_red = 1;
            end
        endcase
    end
endmodule