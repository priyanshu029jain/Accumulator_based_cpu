module ROM (
    input wire clk,
    input wire rd,
    input wire [7:0] addr,
    output reg [11:0] inst_out
  );
  //memory array
  reg [11:0] mem_array [0:255];

  //extract the data from external .mem file
  initial
  begin : initilize
    $readmemh("ROM.mem" , mem_array);
  end
  
  // Read is fully combinational
  always @(*)
  begin : read
    if (rd)
    begin
      inst_out = mem_array[addr];
    end
    else
    begin
      inst_out = 8'hzz;
    end
  end

endmodule
