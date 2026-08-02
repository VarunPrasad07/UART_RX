class transaction;

    rand bit [7:0] tx_data;
         bit [7:0] rx_data;

    function void display(string name);
        $display("[%s] TX=%0h RX=%0h", name, tx_data, rx_data);
    endfunction

endclass