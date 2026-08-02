module uart_assertions (
    input logic clk,
    input logic rst,
    input logic rx,
    input logic data_valid
);

    property valid_check;
        @(posedge clk)
        disable iff (rst)
        data_valid |-> (rx == 1);
    endproperty

    assert property(valid_check)
    else $error("Assertion Failed: data_valid asserted but rx is not 1");

endmodule