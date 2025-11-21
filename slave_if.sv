interface slave_if(clk);
    input       clk;
    logic       rst_n, MOSI, SS_n, tx_valid;
    logic [7:0] tx_data;
    logic [9:0] rx_data;
    logic       rx_valid, MISO;
endinterface