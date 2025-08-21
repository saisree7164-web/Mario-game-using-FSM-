module mario(clk, rst, i, o1, o2, o3, o4, o5,o6);
    input clk, rst;
    input [2:0] i;
    output reg [6:0] o1, o2, o3, o4, o5,o6;

    // State Encoding
    parameter sma = 3'b000,
              super = 3'b001,
              fire = 3'b010,
              cape = 3'b011;

    reg [2:0] state;
    reg [2:0] life;
reg [2:0] point;

    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            // Reset block
            life <= 3'd3;
            state <= sma;
point<=3'b000;

            // Initialize displays
            o1 <= 7'b0110000;
            o2 <= 7'b0010010;
            o3 <= 7'b1001110;
            o4 <= 7'b0001000;
            o5 <= 7'b1001110;
o6<=7'b10000000;
        end else begin
            case (state)
                sma: begin
o2 <= 7'd1;
            o3 <= 7'd1;
            o4 <= 7'd1;
o5 <= 7'b1111001;
point<=point+1'b1;
o6 <= 7'b1111001;

if (i == 3'b000) begin // Enemy hit
                        if (life > 0) life <= life - 1;

                        if (life == 3) o1 <= 7'b0100100;
                        else if (life == 2) o1 <= 7'b1111001;
                        else begin
                            o1 <= 7'b1000000;
                            o2 <= 7'b1000000;
                            o3 <= 7'b1000001;
                            o4 <= 7'b0000110;
                            o5 <= 7'b0001000;
                        end
                        state <= sma;
                    end else if (i == 3'b001)
 state <= super;  // Mushroom
                    else if (i == 3'b010)
 state <= fire;       // Flower
                    else if (i == 3'b011)
 state <= cape;       // Feather
                end

                super: begin
point<=point+1'b1;
o2 <= 7'd1;
            o3 <= 7'd1;
            o4 <= 7'd1;
o5 <= 7'b0100100;
o6 <= 7'b0100100;
                    if (i == 3'b000) begin // Enemy hit
                        if (life > 0) life <= life - 1;

                        if (life == 3) o1 <= 7'b0100100;
                        else if (life == 2) o1 <= 7'b1111001;
                        else begin
                            o1 <= 7'b1000000;
                            o2 <= 7'b1000000;
                            o3 <= 7'b1000001;
                            o4 <= 7'b0000110;
                            o5 <= 7'b0001000;
                        end
                        state <= sma;
                    end else if (i == 3'b010) state <= fire;
                    else state <= super;
                end

                fire: begin
point<=point+1'b1;
o2 <= 7'd1;
            o3 <= 7'd1;
            o4 <= 7'd1;
o5 <= 7'b0110000;
o6<=7'b0110000;
                    if (i == 3'b000) begin // Enemy hit
                        if (life > 0) life <= life - 1;

                        if (life == 3) o1 <= 7'b0100100;
                        else if (life == 2) o1 <= 7'b1111001;
                        else begin
                            o1 <= 7'b1000000;
                            o2 <= 7'b1000000;
                            o3 <= 7'b1000001;
                            o4 <= 7'b0000110;
                            o5 <= 7'b0001000;
                        end
                        state <= super;
                    end else if (i == 3'b011) state <= cape;
                    else state <= fire;
                end

                cape: begin
point<=point+1'b1;
o2 <= 7'd1;
o3 <= 7'd1;
                o4 <= 7'd1;
o5 <= 7'b0011001;
if(point==4)begin
life<=life+1'b1;
o1<=7'b1000000;
o6<=7'b1000000;
end
else
life<=life;
                    if (i == 3'b000) begin // Enemy hit
                        if (life > 0)
life <= life - 1;
                        if (life == 3)
o1 <= 7'b0100100;
                        else if (life == 2)
o1 <= 7'b1111001;
                        else begin
                            o1 <= 7'b1000000;
                            o2 <= 7'b1000000;
                            o3 <= 7'b1000001;
                            o4 <= 7'b0000110;
                            o5 <= 7'b0001000;
                        end
                        state <= fire;
                    end else state <= cape;
                end

                default: begin
                    state <= sma;
                    o1 <= 7'b1111111;
                    o2 <= 7'b1111111;
                    o3 <= 7'b1111111;
                    o4 <= 7'b1111111;
                    o5 <= 7'b1111111;
                end
            endcase
        end
    end
endmodule