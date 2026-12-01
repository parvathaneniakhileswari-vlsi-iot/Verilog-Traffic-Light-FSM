
`timescale 1ns/1ps

module traffic_light_tb;

    reg clk;
    reg reset;

    wire red;
    wire yellow;
    wire green;

    // Instantiate the design
    traffic_light dut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

    // Generate clock: 10 ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Apply reset and observe states
    initial begin

        $dumpfile("traffic_light/waveforms/traffic_light.vcd");
        $dumpvars(0, traffic_light_tb);

        reset = 1;

        #12;
        reset = 0;

        repeat (6) begin
            @(posedge clk);
            #1;
            $display("Time=%0t RED=%b YELLOW=%b GREEN=%b",
                     $time, red, yellow, green);
        end

        $finish;
    end

endmodule
