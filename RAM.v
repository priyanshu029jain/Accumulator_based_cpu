module RAM (
    input wire clk,
    input wire rw, // ~wr
    input wire [7:0] addr,
    input wire [7:0] data_in,
    output reg [7:0] data_out
);
    //memory array 
    reg [7:0] mem_array [0:255];
    
      //extract the data from external .mem file
    initial begin : initilize
        $readmemh("RAM.mem" , mem_array);
    end

    // write the data_in to RAM memory array 
    always @(posedge clk) begin : write
        if (!rw) begin
            mem_array[addr] <= data_in; 
        end
    end
   
    // Read is fully combinational
    always @(*) begin : read
        if (rw) begin
            data_out = mem_array[addr];
        end else begin
            data_out = 8'hzz; 
        end
    end  
           
endmodule