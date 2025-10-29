// Traffic Light Controller using Finite State Machine
// Controls traffic lights for an intersection with two directions:
// North-South (NS) and East-West (EW)

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // Reset signal
    output reg [2:0] ns_light, // North-South light: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light  // East-West light: [2]Red, [1]Yellow, [0]Green
);

// Define states for the traffic light controller
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,    // North-South has green light
          NS_YELLOW = 3'b010,   // North-South has yellow light
          EW_GREEN = 3'b011,    // East-West has green light
          EW_YELLOW = 3'b100;   // East-West has yellow light

// State registers
reg [2:0] current_state, next_state;

// Timer for controlling light duration
reg [23:0] timer; // 24-bit timer for longer delays
parameter NS_GREEN_TIME = 24'd5000000;  // Time for NS green (adjust as needed)
parameter YELLOW_TIME = 24'd1000000;   // Time for yellow (adjust as needed)
parameter EW_GREEN_TIME = 24'd5000000;  // Time for EW green (adjust as needed)

// State register - updates on clock edge
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        timer <= 24'd0;
    end else begin
        current_state <= next_state;
        if (current_state != next_state) begin
            timer <= 24'd0;  // Reset timer when changing states
        end else begin
            timer <= timer + 24'd1;  // Increment timer
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE: next_state = NS_GREEN;
        
        NS_GREEN: 
            if (timer >= NS_GREEN_TIME)
                next_state = NS_YELLOW;
            else
                next_state = NS_GREEN;
                
        NS_YELLOW:
            if (timer >= YELLOW_TIME)
                next_state = EW_GREEN;
            else
                next_state = NS_YELLOW;
                
        EW_GREEN:
            if (timer >= EW_GREEN_TIME)
                next_state = EW_YELLOW;
            else
                next_state = EW_GREEN;
                
        EW_YELLOW:
            if (timer >= YELLOW_TIME)
                next_state = NS_GREEN;
            else
                next_state = EW_YELLOW;
                
        default: next_state = IDLE;
    endcase
end

// Output logic - determine light states based on current state
always @(posedge clk or posedge reset) begin
    if (reset) begin
        ns_light <= 3'b100; // Start with NS red
        ew_light <= 3'b001; // Start with EW green (opposite of NS)
    end else begin
        case (current_state)
            NS_GREEN: begin
                ns_light <= 3'b001; // NS Green
                ew_light <= 3'b100; // EW Red
            end
            NS_YELLOW: begin
                ns_light <= 3'b010; // NS Yellow
                ew_light <= 3'b100; // EW Red
            end
            EW_GREEN: begin
                ns_light <= 3'b100; // NS Red
                ew_light <= 3'b001; // EW Green
            end
            EW_YELLOW: begin
                ns_light <= 3'b100; // NS Red
                ew_light <= 3'b010; // EW Yellow
            end
            default: begin
                ns_light <= 3'b100; // NS Red
                ew_light <= 3'b100; // EW Red (both red in error state)
            end
        endcase
    end
end

endmodule