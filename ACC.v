module ACC(
    input wire cla,
    input wire clk,
    input wire ld,
    input wire [7:0] data_in,
    output reg [7:0] acc_data
  );

  always @(posedge clk)
  begin
    if(cla)
      acc_data <= 8'h00;
    else if (ld)
      acc_data <= data_in;
  end

endmodule
