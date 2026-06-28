module ACC(
    input wire clr,
    input wire clk,
    input wire ld,
    input wire [11:0] inst_in,
    output reg [11:0] inst_out
  );

  always @(posedge clk)
  begin
    if(clr)
      inst_out <= 12'h000;
    else if (ld)
      inst_out <= inst_in;
  end

endmodule
