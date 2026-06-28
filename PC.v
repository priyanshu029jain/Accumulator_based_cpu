module ACC(
    input wire clr,
    input wire clk,
    input wire inc,
    output reg [7:0] pc_addr
  );

  always @(posedge clk)
  begin
    if(clr)
      pc_addr <= 8'h00;
    else if(inc)
      pc_addr <= pc_addr + 1'b1;
  end

endmodule