`timescale 1ns/1ps

module tb_traffic_light;

reg clk, reset, pedestrian;
wire red, yellow, green;

// Instantiate DUT
traffic_light uut (
    .clk(clk),
    .reset(reset),
    .pedestrian(pedestrian),
    .red(red),
    .yellow(yellow),
    .green(green)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;
    pedestrian = 0;

    #10 reset = 0;

    // Normal operation
    #100;

    // Press pedestrian button
    pedestrian = 1;
    #50;

    // Release button
    pedestrian = 0;

    #500;

    $finish;
end

endmodule