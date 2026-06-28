module DATAPATH(
    input wire clk,
    input wire en_ALU,
    input wire clr,
    input wire ld_ACC,
    input wire ld_AR,
    input wire ld_IR,
    input wire inc_PC,
    input wire rd_ROM,
    input wire rd_RAM,
    input wire wr_RAM,
    input wire [3:0] opcode,
    input wire [7:0] addr_AR,

    output wire [11:0] IR_inst,
    output wire [3:0] flag
  );

  //data = 8 bit
  //addr = 8 bit
  //instruction = 12 bit
  // X_data data from X data_X data to X
  wire [7:0] acc_data, RAM_data, data_acc;
  wire [7:0] addr_RAM, addr_ROM ;
  wire [11:0] ROM_INST;

  ALU alu(
        .enable(en_ALU),
        .opcode(opcode),
        .acc_data(acc_data), // data from acc
        .data_in(RAM_data), // data from RAM
        .flag(flag),
        .data_out(data_acc) // data to acc
      );

  //8 bit
  ACC accumulator(
        .cla(rst),
        .clk(clk),
        .ld(ld_ACC),
        .data_in(data_acc), // data to acc
        .acc_data(acc_data) //data from acc
      );

  // 8 bit
  AR addr_reg(
       .clr(rst),
       .clk(clk),
       .ld(ld_AR),
       .addr_in(addr_AR), //address to AR--
       .addr_out(addr_RAM) // address to RAM
     );

  //12 bit
  IR instr_reg(
       .clr(rst),
       .clk(clk),
       .ld(ld_IR),
       .inst_in(ROM_inst), //instrustion from ROM
       .inst_out(IR_inst) //instruction from IR --
     );

  //8 bit
  PC prog_count(
       .clr(rst),
       .clk(clk),
       .inc(inc_PC),
       .pc_addr(addr_ROM) // addr to ROM
     );

  // 256 block of 8 bit
  RAM data_mem(
        .clk(clk),
        .rd(rd_RAM),
        .wr(WR_RAM),
        .addr(addr_RAM), // addr to RAM
        .data_in(acc_data), // data from acc
        .data_out(RAM_data) // data from RAM
      );

  //256 block of 12 bit
  ROM instr_mem(
        .clk(clk),
        .rd(rd_ROM),
        .addr(addr_ROM), // addr to ROM
        .inst_out(ROM_inst) // instruction from ROM
      );

endmodule
