module Alu_decoder(
    input [6:0] op, func7,
    input [2:0] func3,
    input [1:0] ALUop,
    output reg [2:0] ALUControl
);

// intermediate wire
wire [1:0] concat;
assign concat = {op[5],func7[5]};

always @* begin
    case(ALUop)
    2'b00: ALUControl = 3'b000;
    2'b01: ALUControl = 3'b001;
    2'b10: begin
            case(func3)
            3'b000: begin
                    ALUControl = (concat==2'b11)? 3'b001: 3'b000;
                    end
            3'b010: ALUControl = 3'b101;
            3'b110: ALUControl = 3'b011;
            3'b111: ALUControl = 3'b010;
            default: ALUControl = 3'b000;
            endcase
            end
    default: ALUControl = 3'b000;
    endcase
end
endmodule