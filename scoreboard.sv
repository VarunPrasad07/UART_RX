class scoreboard;
mailbox #(transaction) exp_mb;
mailbox #(transaction) act_mb;

    transaction exp_tr;
    transaction act_tr;

    int pass = 0;
    int fail = 0;
function new(
    mailbox #(transaction) exp_mb,
    mailbox #(transaction) act_mb
);

        this.exp_mb = exp_mb;
        this.act_mb = act_mb;

    endfunction

    task run();

        forever
        begin

            exp_mb.get(exp_tr);

            act_mb.get(act_tr);

            if(exp_tr.tx_data == act_tr.rx_data)
            begin

                pass++;

                $display("[PASS] Expected=%h Actual=%h",
                         exp_tr.tx_data,
                         act_tr.rx_data);

            end
            else
            begin

                fail++;

                $display("[FAIL] Expected=%h Actual=%h",
                         exp_tr.tx_data,
                         act_tr.rx_data);

            end

            $display("PASS=%0d FAIL=%0d",
                     pass,
                     fail);

        end

    endtask

endclass