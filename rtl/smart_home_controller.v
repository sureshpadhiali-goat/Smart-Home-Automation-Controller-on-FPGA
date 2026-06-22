module smart_home_controller(
    input clk,
    input rst,

    input motion_detected,
    input temperature_high,
    input door_open,

    output reg light_on,
    output reg fan_on,
    output reg alarm_on
);

    // State Encoding
    parameter IDLE     = 2'b00;
    parameter LIGHT    = 2'b01;
    parameter FAN      = 2'b10;
    parameter SECURITY = 2'b11;

   reg [1:0] current_state;
   reg [1:0] next_state;

// Debug Signals
wire [1:0] debug_current_state;
wire [1:0] debug_next_state;

assign debug_current_state = current_state;
assign debug_next_state    = next_state;
    //--------------------------------------------------
    // State Register
    //--------------------------------------------------
    always @(posedge clk or posedge rst)
    begin
        if(rst)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    //--------------------------------------------------
    // Next State Logic
    //--------------------------------------------------
    always @(*)
    begin

        case(current_state)

            IDLE:
            begin
                if(motion_detected)
                    next_state = LIGHT;

                else if(temperature_high)
                    next_state = FAN;

                else if(door_open && !motion_detected)
                    next_state = SECURITY;

                else
                    next_state = IDLE;
            end

            LIGHT:
            begin
                if(!motion_detected)
                    next_state = IDLE;
                else
                    next_state = LIGHT;
            end

            FAN:
            begin
                if(!temperature_high)
                    next_state = IDLE;
                else
                    next_state = FAN;
            end

            SECURITY:
            begin
                if(!door_open)
                    next_state = IDLE;
                else
                    next_state = SECURITY;
            end

            default:
                next_state = IDLE;

        endcase

    end

    //--------------------------------------------------
    // Output Logic (Moore FSM)
    //--------------------------------------------------
    always @(*)
    begin

        light_on = 0;
        fan_on   = 0;
        alarm_on = 0;

        case(current_state)

            LIGHT:
                light_on = 1;

            FAN:
                fan_on = 1;

            SECURITY:
                alarm_on = 1;

            default:
            begin
                light_on = 0;
                fan_on   = 0;
                alarm_on = 0;
            end

        endcase

    end

endmodule