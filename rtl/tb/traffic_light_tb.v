
`timescale 1ms/1us

module traffic_light_tb;

    // Testbench clock and reset
    reg clk;
    reg reset;

    // Traffic light outputs
    wire a_red, a_yellow, a_green;
    wire b_red, b_yellow, b_green;

    // Accelerated simulation settings
    // 10 clock cycles represent one second.
    localparam integer TEST_CLK_FREQ_HZ = 10;

    localparam integer GREEN_TIME = 10;
    localparam integer YELLOW_TIME = 3;

    integer errors;

    // Instantiate the traffic light controller
    traffic_light_controller #(
        .CLK_FREQ_HZ(TEST_CLK_FREQ_HZ),
        .GREEN_SECONDS(GREEN_TIME),
        .YELLOW_SECONDS(YELLOW_TIME)
    ) dut (
        .clk(clk),
        .reset(reset),

        .a_red(a_red),
        .a_yellow(a_yellow),
        .a_green(a_green),

        .b_red(b_red),
        .b_yellow(b_yellow),
        .b_green(b_green)
    );

    // Monitor FSM state transitions
    always @(dut.state) begin

        if (dut.state === 2'b00)
            $display("Time %0t: S1 - Road A GREEN, Road B RED", $time);

        else if (dut.state === 2'b01)
            $display("Time %0t: S2 - Road A YELLOW, Road B RED", $time);

        else if (dut.state === 2'b10)
            $display("Time %0t: S3 - Road A RED, Road B GREEN", $time);

        else if (dut.state === 2'b11)
            $display("Time %0t: S4 - Road A RED, Road B YELLOW", $time);

    end
    
    // Generate a 10 Hz clock.
    // Each complete clock cycle lasts 100 milliseconds.
    
    initial begin
        clk = 1'b0;
        forever #50 clk = ~clk;
    end

    // Task to verify a traffic light state
    task check_state;

        input [5:0] expected_lights;
        input integer number_of_cycles;

        integer cycle;

        begin

            for (cycle = 0;
                 cycle < number_of_cycles;
                 cycle = cycle + 1) begin

                // Check the six traffic light outputs
                if ({a_red, a_yellow, a_green,
                     b_red, b_yellow, b_green}
                     !== expected_lights) begin

                    $display(
                        "ERROR at time %0t: Expected %b, Received %b",
                        $time,
                        expected_lights,
                        {a_red, a_yellow, a_green,
                         b_red, b_yellow, b_green}
                    );

                    errors = errors + 1;

                end

                // Both roads must never display Green together
                if (a_green && b_green) begin

                    $display(
                        "SAFETY ERROR: Both roads are Green!"
                    );

                    errors = errors + 1;

                end

                // Wait for the next clock cycle
                if (cycle < number_of_cycles - 1)
                    @(negedge clk);

            end

        end

    endtask

    // Main test procedure
    initial begin

        $dumpfile("traffic_light_controller.vcd");
        $dumpvars(0, traffic_light_tb);
        
        errors = 0;
        reset = 1'b1;

        $display("-----------------------------------");
        $display("TRAFFIC LIGHT CONTROLLER TEST");
        $display("-----------------------------------");

        // Hold reset for two clock cycles
        repeat (2) @(posedge clk);

        // Release reset on the falling clock edge
        @(negedge clk);
        reset = 1'b0;

        $display("Reset released. Starting tests.");

        // STATE 1: Road A Green, Road B Red
        $display("Testing State 1...");
        check_state(6'b001100, 100);

        // STATE 2: Road A Yellow, Road B Red
        @(negedge clk);
        $display("Testing State 2...");
        check_state(6'b010100, 30);

        // STATE 3: Road A Red, Road B Green
        @(negedge clk);
        $display("Testing State 3...");
        check_state(6'b100001, 100);

        // STATE 4: Road A Red, Road B Yellow
        @(negedge clk);
        $display("Testing State 4...");
        check_state(6'b100010, 30);

        // Verify that the sequence returns to State 1
        @(negedge clk);
        $display("Testing return to State 1...");
        check_state(6'b001100, 100);

        // Verify a second complete cycle

@(negedge clk);
$display("Second cycle: Testing State 2...");
check_state(6'b010100, 30);

@(negedge clk);
$display("Second cycle: Testing State 3...");
check_state(6'b100001, 100);

@(negedge clk);
$display("Second cycle: Testing State 4...");
check_state(6'b100010, 30);

@(negedge clk);
$display("Second cycle: Testing return to State 1...");
check_state(6'b001100, 100);

        // Display final verification result
        $display("-----------------------------------");

        if (errors == 0) begin
            $display("ALL TESTS PASSED!");
        end
        else begin
            $display("TEST FAILED: %0d errors detected.", errors);
        end

        $display("-----------------------------------");

        $finish;

    end

endmodule
