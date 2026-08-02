interface uart_if;

    logic clk;
    logic rst;
    logic rx;

    logic [7:0] data_out;
    logic data_valid;

endinterface