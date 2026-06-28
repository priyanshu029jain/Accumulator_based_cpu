module ACC(
    input wire clr,
    input wire clk,
    input wire [7:0] addr_in,
    output reg [7:0] addr_out
  );

  always @(posedge clk)
  begin
    if(clr)
      addr_out <= 8'h00;
    else
      addr_out <= addr_in;
  end

endmodule
