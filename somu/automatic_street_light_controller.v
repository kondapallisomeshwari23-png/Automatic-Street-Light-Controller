module automatic_street_light_controller (
    input  wire clk,
    input  wire reset,
    input  wire ldr,          // 1 = dark, 0 = bright
    output reg street_light
);

    always @(posedge clk or posedge reset) begin
        if (reset)
            street_light <= 1'b0;
        else if (ldr)
            street_light <= 1'b1;
        else
            street_light <= 1'b0;
    end

endmodule