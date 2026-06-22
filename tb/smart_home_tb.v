`timescale 1ns/1ps

module smart_home_tb;

    reg clk;
    reg rst;

    reg motion_detected;
    reg temperature_high;
    reg door_open;

    wire light_on;
    wire fan_on;
    wire alarm_on;

    //--------------------------------------------------
    // DUT Instantiation
    //--------------------------------------------------
    smart_home_controller DUT (
        .clk(clk),
        .rst(rst),
        .motion_detected(motion_detected),
        .temperature_high(temperature_high),
        .door_open(door_open),
        .light_on(light_on),
        .fan_on(fan_on),
        .alarm_on(alarm_on)
    );

    //--------------------------------------------------
    // Clock Generation
    //--------------------------------------------------
    always #5 clk = ~clk;

    //--------------------------------------------------
    // Stimulus
    //--------------------------------------------------
    initial begin

        clk = 0;
        rst = 1;

        motion_detected = 0;
        temperature_high = 0;
        door_open = 0;

        // Reset active
        #20;
        rst = 0;

        //--------------------------------------------------
        // LIGHT MODE TEST
        //--------------------------------------------------
        #20;
        motion_detected = 1;

        #40;
        motion_detected = 0;

        //--------------------------------------------------
        // FAN MODE TEST
        //--------------------------------------------------
        #20;
        temperature_high = 1;

        #40;
        temperature_high = 0;

        //--------------------------------------------------
        // SECURITY MODE TEST
        //--------------------------------------------------
        #20;
        door_open = 1;

        #40;
        door_open = 0;

        //--------------------------------------------------
        // Finish Simulation
        //--------------------------------------------------
        #50;
        $finish;

    end

    //--------------------------------------------------
    // VCD Dump
    //--------------------------------------------------
    initial begin
        $dumpfile("sim/smart_home.vcd");
        $dumpvars(0, smart_home_tb);
        $dumpvars(1, DUT);
    end

endmodule