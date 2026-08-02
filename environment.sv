class environment;

    // Component Handles
    generator  gen;
    driver     drv;
    monitor    mon;
    scoreboard sb;

    // Mailboxes
   mailbox #(transaction) gen2drv;
mailbox #(transaction) exp_mb;
mailbox #(transaction) act_mb;

    // Virtual Interface
    virtual uart_if vif;

    // Constructor
    function new(virtual uart_if vif);

        this.vif = vif;

        // Create Mailboxes
        gen2drv = new();
        exp_mb  = new();
        act_mb  = new();

        // Create Components
        gen = new(gen2drv, exp_mb);
        drv = new(gen2drv, vif);
        mon = new(act_mb, vif);
        sb  = new(exp_mb, act_mb);

    endfunction

    // Run all components
    task run();

        fork
            gen.run();
            drv.run();
            mon.run();
            sb.run();
        join_none

    endtask

endclass