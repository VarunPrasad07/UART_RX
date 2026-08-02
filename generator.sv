class generator;

    mailbox #(transaction) gen2drv;
    mailbox #(transaction) exp_mb;

    transaction tr;
    event done;

    function new(
        mailbox #(transaction) gen2drv,
        mailbox #(transaction) exp_mb
    );

        this.gen2drv = gen2drv;
        this.exp_mb  = exp_mb;

    endfunction

    task run();

        repeat(10)
        begin

            tr = new();

            assert(tr.randomize() == 1);

            tr.display("GENERATOR");

            gen2drv.put(tr);
            exp_mb.put(tr);

        end

        ->done;

    endtask

endclass