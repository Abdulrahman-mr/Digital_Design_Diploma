module p2(A, B, C, D, sel, out, out_bar);
input A, B, C, sel;
input [2:0] D;
output reg out, out_bar;
wire L1, L2, L3;
assign L1 = D[0] & D[1];
assign L2 = ~(A ^ B ^ C);
assign L3 = D[2] | L1;
always @(*) begin
    if (sel) begin
        out = L2;
    end 
    else begin
        out = L3;
    end
    out_bar = ~out;
end
endmodule
