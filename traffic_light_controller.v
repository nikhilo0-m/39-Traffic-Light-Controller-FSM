`timescale 1ns / 1ps

module traffic_light(

    input clk,          // System clock
    input rst,          // Active-high reset

    // North-South traffic signals
    output reg ns_red,
    output reg ns_yellow,
    output reg ns_green,

    // East-West traffic signals
    output reg ew_red,
    output reg ew_yellow,
    output reg ew_green
);

    // State Encoding
    parameter S0 = 2'b00; // NS Green , EW Red
    parameter S1 = 2'b01; // NS Yellow, EW Red
    parameter S2 = 2'b10; // NS Red   , EW Green
    parameter S3 = 2'b11; // NS Red   , EW Yellow

    reg [1:0] state;      // Current state
    reg [3:0] counter;    // Timer counter

    // State Transition Logic
    always @(posedge clk or posedge rst)
    begin
        // Reset condition
        if(rst)
        begin
            state <= S0;    // Start with NS Green
            counter <= 0;
        end
        else
        begin
            case(state)

                // State S0: NS Green, EW Red
                S0:
                begin
                    if(counter == 5)
                    begin
                        state <= S1; // Move to Yellow
                        counter <= 0;
                    end
                    else
                        counter <= counter + 1;
                end

                // State S1: NS Yellow, EW Red
                S1:
                begin
                    if(counter == 2)
                    begin
                        state <= S2; // Move to EW Green
                        counter <= 0;
                    end
                    else
                        counter <= counter + 1;
                end

                // State S2: NS Red, EW Green
                S2:
                begin
                    if(counter == 5)
                    begin
                        state <= S3; // Move to EW Yellow
                        counter <= 0;
                    end
                    else
                        counter <= counter + 1;
                end

                // State S3: NS Red, EW Yellow
                S3:
                begin
                    if(counter == 2)
                    begin
                        state <= S0; // Return to NS Green
                        counter <= 0;
                    end
                    else
                        counter <= counter + 1;
                end

            endcase
        end
    end

    // Output Logic
    always @(*)
    begin

        // Turn OFF all lights by default
        ns_red    = 0;
        ns_yellow = 0;
        ns_green  = 0;

        ew_red    = 0;
        ew_yellow = 0;
        ew_green  = 0;

        case(state)

            // North-South Green, East-West Red
            S0:
            begin
                ns_green = 1;
                ew_red   = 1;
            end

            // North-South Yellow, East-West Red
            S1:
            begin
                ns_yellow = 1;
                ew_red    = 1;
            end

            // North-South Red, East-West Green
            S2:
            begin
                ns_red   = 1;
                ew_green = 1;
            end

            // North-South Red, East-West Yellow
            S3:
            begin
                ns_red    = 1;
                ew_yellow = 1;
            end

        endcase

    end

endmodule