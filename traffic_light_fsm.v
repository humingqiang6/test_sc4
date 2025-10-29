// Traffic Light Controller using Finite State Machine
// Controls a simple traffic light system with Red, Yellow, Green lights
// States: RED -> GREEN -> YELLOW -> RED (cycle repeats)

module traffic_light_fsm (
    input clk,          // System clock
    input reset,        // Reset signal (active high)
    output reg [2:0] ns_lights,  // North/South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_lights   // East/West lights: [2]Red, [1]Yellow, [0]Green
);

    // Define states for the traffic light FSM
    typedef enum reg [2:0] {
        NS_RED    = 3'b000,  // North/South Red, East/West Red
        NS_GREEN  = 3'b001,  // North/South Green, East/West Red
        NS_YELLOW = 3'b010,  // North/South Yellow, East/West Red
        EW_RED    = 3'b011,  // North/South Red, East/West Red (transition)
        EW_GREEN  = 3'b100,  // North/South Red, East/West Green
        EW_YELLOW = 3'b101   // North/South Red, East/West Yellow
    } state_t;

    state_t current_state, next_state;

    // Timer for controlling light durations
    reg [23:0] timer;  // 24-bit timer for longer durations
    parameter NS_GREEN_TIME = 24'd5000000;   // Time for NS Green (5 seconds at 1MHz)
    parameter NS_YELLOW_TIME = 24'd2000000;  // Time for NS Yellow (2 seconds at 1MHz)
    parameter EW_GREEN_TIME = 24'd5000000;   // Time for EW Green (5 seconds at 1MHz)
    parameter EW_YELLOW_TIME = 24'd2000000;  // Time for EW Yellow (2 seconds at 1MHz)
    parameter ALL_RED_TIME = 24'd500000;     // Time for all-red transition (0.5 seconds)

    // State register - updates on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_RED;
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

    // Next state logic - determines next state based on current state and timer
    always @(*) begin
        case (current_state)
            NS_RED: begin
                if (timer >= ALL_RED_TIME) 
                    next_state = NS_GREEN;
                else
                    next_state = NS_RED;
            end
            
            NS_GREEN: begin
                if (timer >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            end
            
            NS_YELLOW: begin
                if (timer >= NS_YELLOW_TIME)
                    next_state = EW_RED;
                else
                    next_state = NS_YELLOW;
            end
            
            EW_RED: begin
                if (timer >= ALL_RED_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = EW_RED;
            end
            
            EW_GREEN: begin
                if (timer >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            
            EW_YELLOW: begin
                if (timer >= EW_YELLOW_TIME)
                    next_state = NS_RED;
                else
                    next_state = EW_YELLOW;
            end
            
            default: next_state = NS_RED;
        endcase
    end

    // Output logic - sets the light values based on current state
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                ns_lights = 3'b001;  // NS Green ON
                ew_lights = 3'b100;  // EW Red ON
            end
            NS_YELLOW: begin
                ns_lights = 3'b010;  // NS Yellow ON
                ew_lights = 3'b100;  // EW Red ON
            end
            EW_GREEN: begin
                ns_lights = 3'b100;  // NS Red ON
                ew_lights = 3'b001;  // EW Green ON
            end
            EW_YELLOW: begin
                ns_lights = 3'b100;  // NS Red ON
                ew_lights = 3'b010;  // EW Yellow ON
            end
            // In transition states (NS_RED and EW_RED), both directions have red
            default: begin  // NS_RED and EW_RED
                ns_lights = 3'b100;  // NS Red ON
                ew_lights = 3'b100;  // EW Red ON
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] ns_lights;
    wire [2:0] ew_lights;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_lights(ns_lights),
        .ew_lights(ew_lights)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #500 clk = ~clk;  // 1MHz clock (1us period)
    end
    
    // Initialize and run simulation
    initial begin
        reset = 1;
        #1000;
        reset = 0;
        
        // Run simulation for several cycles to observe state transitions
        #100000000;  // Run for 100ms
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time=%0t, State=%b, NS_Lights=[R:%b,Y:%b,G:%b], EW_Lights=[R:%b,Y:%b,G:%b]", 
                 $time, uut.current_state, 
                 ns_lights[2], ns_lights[1], ns_lights[0],
                 ew_lights[2], ew_lights[1], ew_lights[0]);
    end
endmodule