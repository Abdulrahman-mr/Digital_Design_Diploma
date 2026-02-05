module block1(A, B, C, D, E, F, sel, out, out_bar);
input A, B, C, D, E, F, sel;
output out, out_bar;
wire L1, L2;
and(L1, A, B, C);
xnor(L2, D, E, F);
/*assign out = (sel)? L2 : L1;
assign out_bar = ~out;*/
assign {out, out_bar} = (sel)? {L2, ~L2} : {L1, ~L1};
endmodule