module alu#(parameter N= 4)( op, A, B, result);
input [1:0] op;
input [N-1:0]A, B;
output reg [N-1:0]result;
always @* begin
    case(op)
    2'b00: result = A + B;
    2'b01: result = A - B;
    2'b10: result = A & B;
    2'b11: result = A | B;
    default: result = 0;
endcase
end
endmodule