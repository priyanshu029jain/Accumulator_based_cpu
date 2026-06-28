module ROM (
    input wire clk,
    input wire rd, 
    input wire [7:0] addr,
    output reg [7:0] inst_out
);
    //memory array 
    reg [7:0] mem_array [0:255];

    // Read is fully combinational
    always @(*) begin : read
        if (rd) begin
            inst_out = mem_array[addr];
        end else begin
            inst_out = 8'hzz; 
        end
    end  
           
endmodule