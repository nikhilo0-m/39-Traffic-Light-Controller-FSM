`timescale 1ns/1ps

module traffic_light_tb;

    reg clk;      // Clock signal
    reg rst;      // Reset signal

    wire ns_red;
    wire ns_yellow;
    wire ns_green;

    wire ew_red;
    wire ew_yellow;
    wire ew_green;

    // Instantiate DUT
    traffic_light uut(
        .clk(clk),
        .rst(rst),
        .ns_red(ns_red),
        .ns_yellow(ns_yellow),
        .ns_green(ns_green),
        .ew_red(ew_red),
        .ew_yellow(ew_yellow),
        .ew_green(ew_green)
    );

    // Clock Generation (10 ns period)
    always #5 clk = ~clk;

    initial
    begin
        clk = 0;
        rst = 1;      // Apply reset

        #10 rst = 0;  // Release reset

        #200;         // Run simulation

        $finish;      // End simulation
    end

    // Display signal values during simulation
    initial
    begin
        $monitor("Time=%0t | NS: R=%b Y=%b G=%b | EW: R=%b Y=%b G=%b",
                  $time,
                  ns_red, ns_yellow, ns_green,
                  ew_red, ew_yellow, ew_green);
    end

endmodule
