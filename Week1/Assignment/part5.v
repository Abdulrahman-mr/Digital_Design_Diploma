module p5(A, out_with_parity);
input [7:0] A;
output [8:0] out_with_parity;
wire p;
assign p = ^A; //if p=0, even; if p=1, odd.
assign out_with_parity = {A, p};
endmodule


