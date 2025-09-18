module ALU (
    input  logic clk,
    input  logic [31:0] a,
    input  logic [31:0] b,
    input  logic [2:0] alu_op,
    output logic [31:0] result
);

    logic [31:0] a_reg, b_reg;
    logic [2:0]  op_reg;
    logic [31:0] result_next;

    // Input registers
    always_ff @(posedge clk) begin
        a_reg  <= a;
        b_reg  <= b;
        op_reg <= alu_op;
    end

    // Combinational ALU logic
    always_comb begin
        case (op_reg)
            3'b000: result_next = a_reg + b_reg;   // ADD
            3'b001: result_next = a_reg - b_reg;   // SUB
            3'b010: result_next = a_reg & b_reg;   // AND
            3'b011: result_next = a_reg | b_reg;   // OR
            3'b100: result_next = a_reg ^ b_reg;   // XOR
            default: result_next = 32'h0;
        endcase
    end

    // Output register
    always_ff @(posedge clk) begin
        result <= result_next;
    end

endmodule
