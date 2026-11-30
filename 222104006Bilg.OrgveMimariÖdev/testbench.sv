`timescale 1ns/1ps

module testbench;

    logic       clk;
    logic       rst;
    logic       en;
    logic       jump_en;
    logic [7:0] jump_addr;
    logic [7:0] pc;

    int error_count = 0;

    program_counter dut (
        .clk       (clk),
        .rst       (rst),
        .en        (en),
        .jump_en   (jump_en),
        .jump_addr (jump_addr),
        .pc        (pc)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    task automatic check_pc(input logic [7:0] expected_pc, input string desc);
        if (pc !== expected_pc) begin
            $display("[HATA] t=%0t ns | Beklenen pc=%0d, Okunan pc=%0d | %s",
                     $time, expected_pc, pc, desc);
            error_count++;
        end else begin
            $display("[OK]   t=%0t ns | rst=%0b en=%0b jump_en=%0b jump_addr=%0d | pc=%0d | %s",
                     $time, rst, en, jump_en, jump_addr, pc, desc);
        end
    endtask

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, testbench);

        rst       = 1'b1;
        en        = 1'b0;
        jump_en   = 1'b0;
        jump_addr = 8'd0;
        #1;
        check_pc(8'd0, "Asenkron Reset (0-12 ns)");

        #11;
        rst = 1'b0;
        en  = 1'b1;

        @(posedge clk); #1;
        check_pc(8'd1, "1. Saat Vurusu (15 ns) - Ardisil artis");

        @(posedge clk); #1;
        check_pc(8'd2, "2. Saat Vurusu (25 ns) - Ardisil artis");

        @(posedge clk); #1;
        check_pc(8'd3, "3. Saat Vurusu (35 ns) - Ardisil artis");

        @(negedge clk);
        en = 1'b0;

        @(posedge clk); #1;
        check_pc(8'd3, "4. Saat Vurusu (45 ns) - Duraklatma (en=0)");

        @(posedge clk); #1;
        check_pc(8'd3, "5. Saat Vurusu (55 ns) - Duraklatma (en=0)");

        @(negedge clk);
        en        = 1'b1;
        jump_en   = 1'b1;
        jump_addr = 8'd20;

        @(posedge clk); #1;
        check_pc(8'd20, "6. Saat Vurusu (65 ns) - Atlama (Jump -> 20)");

        @(negedge clk);
        jump_en = 1'b0;

        @(posedge clk); #1;
        check_pc(8'd21, "7. Saat Vurusu (75 ns) - Yeni adresten artis");

        @(posedge clk); #1;
        check_pc(8'd22, "8. Saat Vurusu (85 ns) - Yeni adresten artis");

        #4;
        if (error_count == 0)
            $display("\nTUM TESTLER BASARIYLA GECTI (0 hata).");
        else
            $display("\nTOPLAM %0d HATA BULUNDU!", error_count);

        $finish;
    end

endmodule
