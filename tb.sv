module tb;

    // Interface Instance
    uart_if intf();

    // DUT Instance
    uart_rx #(
        .CLKS_PER_BIT(5208)
    ) dut (
        .clk        (intf.clk),
        .rst        (intf.rst),
        .rx         (intf.rx),
        .data_out   (intf.data_out),
        .data_valid (intf.data_valid)
    );

    // Environment Handle
    environment env;

    //--------------------------------------------------
    // Clock Generation (50 MHz)
    //--------------------------------------------------
    initial begin
        intf.clk = 0;
        forever #10 intf.clk = ~intf.clk;
    end

    //--------------------------------------------------
    // Reset
    //--------------------------------------------------
    initial begin
        intf.rst = 1;
        intf.rx  = 1;      // UART Idle State

        #100;
        intf.rst = 0;
    end

    //--------------------------------------------------
    // Start Environment
    //--------------------------------------------------
    initial begin

        env = new(intf);

        wait(intf.rst == 0);

        env.run();

    end

    //--------------------------------------------------
    // Waveform
    //--------------------------------------------------
    initial begin
        $dumpfile("uart_rx.vcd");
        $dumpvars(0, tb);
    end

    //--------------------------------------------------
    // End of Test
    //--------------------------------------------------
    initial begin
        @(env.gen.done);

        // Wait for DUT to process last byte + scoreboard to finish
        repeat(200000) @(posedge intf.clk);

        $display("--------------------------------");
        $display("Simulation Complete");
        $display("--------------------------------");

        $finish;
    end

    //--------------------------------------------------
    // Simulation Timeout (backup)
    //--------------------------------------------------
    initial begin
        #25000000;

        $display("--------------------------------");
        $display("Simulation Timeout");
        $display("--------------------------------");

        $finish;
    end

    // Bind assertion module
    bind uart_rx uart_assertions u_assertions (
        .clk        (clk),
        .rst        (rst),
        .rx         (rx),
        .data_valid (data_valid)
    );

endmodule