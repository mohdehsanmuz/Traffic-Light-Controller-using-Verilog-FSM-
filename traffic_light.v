module traffic_light (
    input clk,
    input reset,
    input pedestrian,
    output reg red,
    output reg yellow,
    output reg green
);

// States
parameter RED = 2'b00,
          GREEN = 2'b01,
          YELLOW = 2'b10;

reg [1:0] state;
reg [4:0] count;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= RED;
        count <= 0;
    end else begin
        case(state)

            RED: begin
                red <= 1; yellow <= 0; green <= 0;
                if (count == 20) begin
                    state <= GREEN;
                    count <= 0;
                end else begin
                    count <= count + 1;
                end
            end

            GREEN: begin
                red <= 0; yellow <= 0; green <= 1;

                // If pedestrian requests → shorten green
                if (pedestrian && count >= 5) begin
                    state <= YELLOW;
                    count <= 0;
                end
                else if (count == 20) begin
                    state <= YELLOW;
                    count <= 0;
                end
                else begin
                    count <= count + 1;
                end
            end

            YELLOW: begin
                red <= 0; yellow <= 1; green <= 0;
                if (count == 5) begin
                    state <= RED;
                    count <= 0;
                end else begin
                    count <= count + 1;
                end
            end

        endcase
    end
end

endmodule