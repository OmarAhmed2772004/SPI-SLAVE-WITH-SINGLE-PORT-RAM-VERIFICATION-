package slave_coverage_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    
    import slave_seq_item_pkg::*;

    class slave_coverage extends uvm_component;
        `uvm_component_utils(slave_coverage)
        
        uvm_analysis_export #(slave_seq_item) cov_export;
        uvm_tlm_analysis_fifo #(slave_seq_item) cov_fifo;
        slave_seq_item seq_item_cov;

        covergroup slave_cg;
            rx_data_cp: coverpoint seq_item_cov.rx_data[9:8] {
                bins write_address = {2'b00};
                bins write_data    = {2'b01};
                bins read_address  = {2'b10};
                bins read_data     = {2'b11};

                bins write_address_write_data_transition = (2'b00 => 2'b01);
                ignore_bins write_data_read_address_transition  = (2'b01 => 2'b10);    // never happening because rx_data change its value serially
                bins read_address_read_data_transition   = (2'b10 => 2'b11);
                ignore_bins read_data_write_address_transition  = (2'b11 => 2'b00);    // could happen because rx_data reset its value at IDLE state
            }
            SS_n_full_txn_cp: coverpoint seq_item_cov.SS_n {
                bins full_txn_duration = (1 => 0[*12] => 1);
            }
            SS_n_extended_txn_cp: coverpoint seq_item_cov.SS_n {
                bins extended_txn_duration = (1 => 0[*22] => 1);
            }
            MOSI_valid_transition_cp: coverpoint seq_item_cov.MOSI {
                bins write_address = (0 => 0 => 0);
                bins write_data    = (0 => 0 => 1);
                bins read_address  = (1 => 1 => 0);
                bins read_data     = (1 => 1 => 1);
            }

            SS_n_full_txn_MOSI_cx: cross SS_n_full_txn_cp, MOSI_valid_transition_cp {
                ignore_bins read_data_SS_n_cx = binsof (MOSI_valid_transition_cp.read_data) && binsof(SS_n_full_txn_cp);
                option.weight = 5;
            }
            SS_n_extended_txn_MOSI_cx: cross SS_n_extended_txn_cp, MOSI_valid_transition_cp {
                bins read_data_SS_n_cx = binsof (MOSI_valid_transition_cp.read_data) && binsof(SS_n_extended_txn_cp);
                option.cross_auto_bin_max = 0;
                option.weight = 5;
            }
            
        endgroup

        function new(string name = "slave_coverage", uvm_component parent = null);
            super.new(name, parent);
            slave_cg = new();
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
                slave_cg.sample();
            end
        endtask
    endclass
endpackage