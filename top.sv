import uvm_pkg::*;
`include "uvm_macros.svh"

import spi_wrapper_test_pkg::*;
import ref_pkg::*;

module top;
    bit clk;
    
    initial begin
        forever begin
            #1 clk = ~clk;
        end
    end

    slave_if slaveif (clk);
    ram_if ramif (clk);

    WRAPPER DUT (
        .MOSI(slaveif.MOSI), 
        .MISO(slaveif.MISO), 
        .SS_n(slaveif.SS_n), 
        .clk(slaveif.clk), 
        .rst_n(slaveif.rst_n)
    );

    SPI_wrapper_reference Wrapper_reference (
        .MOSI(slaveif.MOSI), 
        .MISO(MISO_ref), 
        .SS_n(slaveif.SS_n), 
        .clk(slaveif.clk), 
        .rst_n(slaveif.rst_n)
    );
    
    assign rx_data_ref      = Wrapper_reference.rx_data;
    assign rx_valid_ref     = Wrapper_reference.rx_valid;
    assign tx_valid_ref     = Wrapper_reference.tx_valid;
    assign dout_ref         = Wrapper_reference.tx_data;
    assign slaveif.rx_data  = DUT.rx_data_din;
    assign slaveif.rx_valid = DUT.rx_valid;
    assign slaveif.tx_data  = DUT.tx_data_dout;
    assign slaveif.tx_valid = DUT.tx_valid;
    assign ramif.rst_n      = slaveif.rst_n;
    assign ramif.din        = DUT.rx_data_din;
    assign ramif.rx_valid   = DUT.rx_valid;
    assign ramif.dout       = DUT.tx_data_dout;
    assign ramif.tx_valid   = DUT.tx_valid;

    // Slave assertions are in the design
    bind RAM ram_sva ram_sva_inst(
        .clk(ramif.clk),
        .rst_n(ramif.rst_n),
        .rx_valid(ramif.rx_valid),
        .din(ramif.din),
        .tx_valid(ramif.tx_valid),
        .dout(ramif.dout)
        );
        
    bind WRAPPER SPI_wrapper_sva SPI_wrapper_sva_inst(
        .MOSI(slaveif.MOSI), 
        .MISO(slaveif.MISO), 
        .SS_n(slaveif.SS_n), 
        .clk(slaveif.clk), 
        .rst_n(slaveif.rst_n)
        );

    initial begin
        uvm_config_db#(virtual slave_if)::set(null, "uvm_test_top", "slave_if", slaveif);
        uvm_config_db#(virtual ram_if)::set(null, "uvm_test_top", "ram_if", ramif);
        run_test("spi_wrapper_test");
    end
endmodule