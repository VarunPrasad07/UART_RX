class monitor;

    virtual uart_if vif;

    mailbox #(transaction) act_mb;

    transaction tr;

    function new(mailbox #(transaction) act_mb,
                 virtual uart_if vif);

        this.act_mb = act_mb;
        this.vif    = vif;

    endfunction

    task run();

        forever begin

            @(posedge vif.clk);

            if(vif.data_valid) begin

                tr = new();

                tr.rx_data = vif.data_out;

                $display("[MONITOR] RX = %h", tr.rx_data);

                act_mb.put(tr);

            end

        end

    endtask

endclass