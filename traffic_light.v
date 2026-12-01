
module traffic_light(
    input clk,
    input reset,
    output reg red,
    output reg yellow,
    output reg green
);

    // Define the three states
    localparam RED    = 2'b00;
    localparam GREEN  = 2'b01;
    localparam YELLOW = 2'b10;

    // Store the current state
    reg [1:0] state;

    // State transition logic
    always @(posedge clk or posedge reset) begin

        if (reset) begin
            state <= RED;
        end

        else begin
            case (state)

                RED: begin
                    state <= GREEN;
                end

                GREEN: begin
                    state <= YELLOW;
                end

                YELLOW: begin
                    state <= RED;
                end

                default: begin
                    state <= RED;
                end

            endcase
        end
    end

    // Output logic
    always @(*) begin

        red = 1'b0;
        yellow = 1'b0;
        green = 1'b0;

        case (state)

            RED: begin
                red = 1'b1;
            end

            GREEN: begin
                green = 1'b1;
            end

            YELLOW: begin
                yellow = 1'b1;
            end

            default: begin
                red = 1'b1;
            end

        endcase
    end

endmodule

