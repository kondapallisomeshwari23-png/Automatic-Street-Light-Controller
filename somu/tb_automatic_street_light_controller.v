`timescale 1ns/1ps

module tb_automatic_street_light_controller;

    reg clk;
    reg reset;
    reg ldr;

    wire street_light;

    automatic_street_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ldr(ldr),
        .street_light(street_light)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $monitor("Time=%0t | Reset=%b | LDR=%b | Street Light=%b",
                 $time, reset, ldr, street_light);

        clk = 0;
        reset = 1;
        ldr = 0;

        #10;
        reset = 0;

        // Bright condition
        ldr = 0;
        #10;

        // Dark condition
        ldr = 1;
        #10;

        // Bright condition
        ldr = 0;
        #10;

        // Dark condition
        ldr = 1;
        #10;

        $finish;
    end

endmodule