module p6 #(parameter M=4)(A, B, Op, en, a, b, c, d, e, f, g);
input [M-1:0]A, B;
input [1:0]Op;
input en;
output reg a, b, c, d, e, f, g;
wire [M-1:0] result;
alu #(.N(M)) alucopy(.op(Op), .A(A), .B(B), .result(result));
always @(*) begin
if (en) begin
    case(result)
    4'h0: {a, b, c, d, e, f, g} = 7'b1111110;
    4'h1: {a, b, c, d, e, f, g} = 7'b0110000;
    4'h2: {a, b, c, d, e, f, g} = 7'b1101101;
    4'h3: {a, b, c, d, e, f, g} = 7'b1111001;
    4'h4: {a, b, c, d, e, f, g} = 7'b0110011;
    4'h5: {a, b, c, d, e, f, g} = 7'b1011011;
    4'h6: {a, b, c, d, e, f, g} = 7'b1011111;
    4'h7: {a, b, c, d, e, f, g} = 7'b1110000;
    4'h8: {a, b, c, d, e, f, g} = 7'b1111111;
    4'h9: {a, b, c, d, e, f, g} = 7'b1111011;
    4'hA: {a, b, c, d, e, f, g} = 7'b1110111;
    4'hB: {a, b, c, d, e, f, g} = 7'b0011111;
    4'hC: {a, b, c, d, e, f, g} = 7'b1001110;
    4'hD: {a, b, c, d, e, f, g} = 7'b0111101;
    4'hE: {a, b, c, d, e, f, g} = 7'b1001111;
    4'hF: {a, b, c, d, e, f, g} = 7'b1000111;
    default: {a, b, c, d, e, f, g} = 7'b0000000;
    endcase
end
else {a, b, c, d, e, f, g} = 7'b0000000;
end
endmodule