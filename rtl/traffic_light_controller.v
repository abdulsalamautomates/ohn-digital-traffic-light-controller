
module traffic_light_controller #(
    parameter integer CLK_FREQ_HZ = 50000000,
    parameter integer GREEN_SECONDS = 10,
    parameter integer YELLOW_SECONDS = 3
)(
    input wire clk,
    input wire reset,

    // Road A outputs
    output reg a_red,
    output reg a_yellow,
    output reg a_green,

    // Road B outputs
    output reg b_red,
    output reg b_yellow,
    output reg b_green
);

    // Define the four FSM states
    localparam [1:0] S_A_GREEN  = 2'b00;
    localparam [1:0] S_A_YELLOW = 2'b01;
    localparam [1:0] S_B_GREEN  = 2'b10;
    localparam [1:0] S_B_YELLOW = 2'b11;

    // Calculate the required clock cycles
    localparam integer GREEN_CYCLES =
        CLK_FREQ_HZ * GREEN_SECONDS;

    localparam integer YELLOW_CYCLES =
        CLK_FREQ_HZ * YELLOW_SECONDS;

    // State register and timing counter
    reg [1:0] state;
    reg [31:0] timer_count;

    // Sequential logic: FSM and counter
    always @(posedge clk) begin

        if (reset) begin
            state <= S_A_GREEN;
            timer_count <= 32'd0;
        end

        else begin

            case (state)

                S_A_GREEN: begin
                    if (timer_count == GREEN_CYCLES - 1) begin
                        state <= S_A_YELLOW;
                        timer_count <= 32'd0;
                    end
                    else begin
                        timer_count <= timer_count + 1'b1;
                    end
                end

                S_A_YELLOW: begin
                    if (timer_count == YELLOW_CYCLES - 1) begin
                        state <= S_B_GREEN;
                        timer_count <= 32'd0;
                    end
                    else begin
                        timer_count <= timer_count + 1'b1;
                    end
                end

                S_B_GREEN: begin
                    if (timer_count == GREEN_CYCLES - 1) begin
                        state <= S_B_YELLOW;
                        timer_count <= 32'd0;
                    end
                    else begin
                        timer_count <= timer_count + 1'b1;
                    end
                end

                S_B_YELLOW: begin
                    if (timer_count == YELLOW_CYCLES - 1) begin
                        state <= S_A_GREEN;
                        timer_count <= 32'd0;
                    end
                    else begin
                        timer_count <= timer_count + 1'b1;
                    end
                end

                default: begin
                    state <= S_A_GREEN;
                    timer_count <= 32'd0;
                end

            endcase
        end
    end

    // Combinational logic: traffic light outputs
    always @(*) begin

        // Default outputs: all lights OFF
        a_red = 1'b0;
        a_yellow = 1'b0;
        a_green = 1'b0;

        b_red = 1'b0;
        b_yellow = 1'b0;
        b_green = 1'b0;

        case (state)

            S_A_GREEN: begin
                a_green = 1'b1;
                b_red = 1'b1;
            end

            S_A_YELLOW: begin
                a_yellow = 1'b1;
                b_red = 1'b1;
            end

            S_B_GREEN: begin
                a_red = 1'b1;
                b_green = 1'b1;
            end

            S_B_YELLOW: begin
                a_red = 1'b1;
                b_yellow = 1'b1;
            end

            default: begin
                a_red = 1'b1;
                b_red = 1'b1;
            end

        endcase
    end

endmodule
