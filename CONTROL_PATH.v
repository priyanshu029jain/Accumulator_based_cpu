module CONTROL_PATH(
    input wire clk,
    input wire rst_n,

    input wire [11:0] IR_inst,
    input wire [3:0] flag,

    output reg en_ALU,
    output reg clr,
    output reg ld_ACC,
    output reg ld_AR,
    output reg ld_IR,
    output reg inc_PC,
    output reg rd_ROM,
    output reg rd_RAM,
    output reg wr_RAM,
    output reg [3:0] opcode,
    output reg [7:0] addr_AR
  );

  localparam IDLE = 3'b000,
             RESET = 3'b001,
             FETCH = 3'b010,
             DECODE = 3'b011,
             EXECUTE = 3'b100,
             DOWN = 3'b101;

  reg [2:0] current_state, next_state;

  always @(posedge clk or negedge rst_n)
  begin
    if (rst_n)
      current_state <= IDLE;
    else
      current_state <= next_state;
  end

  always @(*)
  begin

    en_ALU = 1'b0;
    clr = 1'b0;
    ld_ACC = 1'b0;
    ld_AR = 1'b0;
    ld_IR = 1'b0;
    inc_PC = 1'b0;
    rd_ROM = 1'b0;
    rd_RAM = 1'b0;
    wr_RAM = 1'b0;

    case(current_state)
      IDLE :
        next_state = RESET;

      RESET :
      begin
        clr = 1'b1;
        next_state = FETCH;
      end

      // IR <- ROM[addr_PC], PC <- PC + 1
      FETCH :
      begin
        rd_ROM = 1'b1;
        ld_IR = 1'b1;
        inc_PC = 1'b1;
      end

      //opcode <- IR[11:8], addr_data <- IR[7:0]
      DECODE :
      begin
        opcode = IR_inst[11:8];
        addr_AR = IR_inst[7:0];
        ld_AR = 1'b1;

        next_state = (opcode == 4'hF) ? DOWN : EXECUTE;
      end


      EXECUTE :
      begin
        case(opcode)
          4'h0 :
          begin
            ld_ACC = 1'b1;
            en_ALU = 1'b1;
            rd_RAM = 1'b1;
            wr_RAM = 1'b0;
          end
          4'h1 :
          begin
            ld_ACC = 1'b1;
            en_ALU  = 1'b1;
            rd_RAM = 1'b1;
            wr_RAM = 1'b0;
          end
          4'h2 :
          begin
            ld_ACC = 1'b1;
            en_ALU  = 1'b1;
            rd_RAM = 1'b1;
            wr_RAM = 1'b0;
          end
          4'h3 :
          begin
            ld_ACC = 1'b1;
            en_ALU  = 1'b1;
            rd_RAM = 1'b1;
            wr_RAM = 1'b0;
          end
          4'h4 :
          begin
            ld_ACC = 1'b1;
            en_ALU  = 1'b1;
            rd_RAM = 1'b1;
            wr_RAM = 1'b0;
          end
          4'h5 :
          begin
            ld_ACC = 1'b1;
            en_ALU  = 1'b0;
            rd_RAM = 1'b1;
            wr_RAM = 1'b0;
          end
          4'h6 :
          begin
            ld_ACC = 1'b1;
            en_ALU  = 1'b0;
            rd_RAM = 1'b0;
            wr_RAM = 1'b1;
          end
          default :
          begin
            ld_ACC = 1'b0;
            en_ALU = 1'b0;
            rd_RAM = 1'b0;
            wr_RAM = 1'b0;
          end
        endcase

        next_state = FETCH;
      end

      DOWN :
        next_state = IDLE;
      default :
        next_state = IDLE;

    endcase
  end

endmodule
