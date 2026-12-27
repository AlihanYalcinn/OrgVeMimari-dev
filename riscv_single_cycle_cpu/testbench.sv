module testbench;
    logic clk;
    logic rst;

    riscv_single_cycle dut (
        .clk(clk),
        .rst(rst)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);

        rst = 1'b1;
        #10;
        rst = 1'b0;

        #100;

        $display("x1 (beklenen 10)     = %0d", dut.rf_unit.rf[1]);
        $display("x2 (beklenen 6)      = %0d", dut.rf_unit.rf[2]);
        $display("x3 (beklenen 16)     = %0d", dut.rf_unit.rf[3]);
        $display("x4 (beklenen 4)      = %0d", dut.rf_unit.rf[4]);
        $display("RAM[4] (beklenen 16) = %0d", dut.dmem_unit.ram[1]);
        $display("x5 (beklenen 16)     = %0d", dut.rf_unit.rf[5]);
        $display("x6 (beklenen 0)      = %0d", dut.rf_unit.rf[6]);
        $display("x7 (beklenen 20)     = %0d", dut.rf_unit.rf[7]);

        if (dut.rf_unit.rf[1] == 32'd10 &&
            dut.rf_unit.rf[2] == 32'd6  &&
            dut.rf_unit.rf[3] == 32'd16 &&
            dut.rf_unit.rf[4] == 32'd4  &&
            dut.dmem_unit.ram[1] == 32'd16 &&
            dut.rf_unit.rf[5] == 32'd16 &&
            dut.rf_unit.rf[6] == 32'd0  &&
            dut.rf_unit.rf[7] == 32'd20) begin
            $display("DOGRULAMA BASARILI!");
        end else begin
            $display("DOGRULAMA HATALI!");
        end

        $finish;
    end

    always @(posedge clk) begin
        if (!rst) begin
            $display("t=%0t | PC=0x%02h | Instr=0x%08h | ALU=%0d | Zero=%b | PCSrc=%b",
                     $time, dut.pc, dut.instr, dut.alu_result, dut.zero, dut.pc_src);
        end
    end
endmodule
