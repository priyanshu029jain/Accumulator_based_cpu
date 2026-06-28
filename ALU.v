module ALU(
    input wire enable,
    input wire [3:0] opcode,
    input wire [7:0] acc_data,
    input wire [7:0] data_in,
    output reg [3:0] flag, //[carry-out, zero, parity, ----]
    output reg [3:0] data_out
  );

  localparam ADD = 4'h0, // acc = acc + data
             SUB = 4'h1, //acc = acc - data
             ANA = 4'h2, // acc = acc | data
             ORA = 4'h3, // acc = acc & data
             XRA = 4'h4; // acc = acc ^ data

  always @(*)
  begin : ALU_opration
    if(enable)
    begin
      case(opcode)
        ADD :
          {flag[3], data_out} = acc_data + data_in;
        SUB :
          {flag[3], data_out} = acc_data - data_in;
        ANA :
          data_out = acc_data & data_in;
        ORA :
          data_out = acc_data | data_in;
        XRA :
          data_out = acc_data ^ data_in;
        default :
          data_out = acc_data;
      endcase

      flag[2] = ~(|data_out); // zero flag
      flag[1] = ^data_out; // odd parity
    end
  end

endmodule
