package ram_coverage_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    
    import ram_seq_item_pkg::*;

    class ram_coverage extends uvm_component;
        `uvm_component_utils(ram_coverage)
        
        uvm_analysis_export #(ram_seq_item) cov_export;
        uvm_tlm_analysis_fifo #(ram_seq_item) cov_fifo;
        ram_seq_item seq_item_cov;

        covergroup ram_cg;
            din_cp: coverpoint seq_item_cov.din[9:8] {
                bins write_address = {2'b00};
                bins write_data    = {2'b01};
                bins read_address  = {2'b10};
                bins read_data     = {2'b11};

                bins write_address_write_data_transition = (2'b00 => 2'b01);
                bins read_address_read_data   = (2'b10 => 2'b11);
            }
            tx_valid_cp: coverpoint seq_item_cov.tx_valid {
                bins tx_valid_high = {1'b1};
                bins tx_valid_low  = {1'b0};
            }
            rx_valid_cp: coverpoint seq_item_cov.rx_valid {
                bins rx_valid_high = {1'b1};
                bins rx_valid_low  = {1'b0};
            }

            din_rx_valid_cx: cross din_cp, rx_valid_cp {
                bins din_rx_valid_high_cross = binsof (rx_valid_cp.rx_valid_high) && binsof(din_cp);
                option.cross_auto_bin_max = 0;
                option.weight = 5;
            }
            din_tx_valid_cx: cross din_cp, tx_valid_cp {
                bins din_tx_valid_high_cross = binsof (tx_valid_cp.tx_valid_high) && binsof(din_cp.read_data);
                option.cross_auto_bin_max = 0;
                option.weight = 5;
            }
        endgroup

        function new(string name = "ram_coverage", uvm_component parent = null);
            super.new(name, parent);
            ram_cg = new();
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            cov_export = new("cov_export", this);
            cov_fifo   = new("cov_fifo", this);
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            cov_export.connect(cov_fifo.analysis_export);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                cov_fifo.get(seq_item_cov);
                ram_cg.sample();
            end
        endtask
    endclass
endpackage