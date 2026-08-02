class driver;

    virtual uart_if vif;
mailbox #(transaction) gen2drv;
    transaction tr;

    // Clock cycles per UART bit
    parameter CLKS_PER_BIT = 5208;

    function new(mailbox gen2drv, virtual uart_if vif);
        this.gen2drv = gen2drv;
        this.vif = vif;
    endfunction

    // Send one UART frame
    task send_byte(input bit [7:0] data);

        integer i;

        // Ensure idle state
        vif.rx <= 1;
        repeat(CLKS_PER_BIT)
            @(posedge vif.clk);

        // Start bit
        vif.rx <= 0;
        repeat(CLKS_PER_BIT)
            @(posedge vif.clk);

        // Data bits (LSB first)
        for(i=0; i<8; i=i+1)
        begin
            vif.rx <= data[i];
            repeat(CLKS_PER_BIT)
                @(posedge vif.clk);
        end

        // Stop bit
        vif.rx <= 1;
        repeat(CLKS_PER_BIT)
            @(posedge vif.clk);

    endtask

    task run();

        forever
        begin

            gen2drv.get(tr);

            $display("[DRIVER] Sending Data = %h", tr.tx_data);

            send_byte(tr.tx_data);

        end

    endtask

endclass