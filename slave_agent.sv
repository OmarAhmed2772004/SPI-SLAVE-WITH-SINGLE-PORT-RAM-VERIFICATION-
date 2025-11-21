package slave_agent_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    import slave_seq_item_pkg::*;
    import slave_monitor_pkg::*;
    import slave_driver_pkg::*;
    import slave_sequencer_pkg::*;
    import slave_config_obj_pkg::*;

    class slave_agent extends uvm_agent;
        `uvm_component_utils(slave_agent)

        slave_config_obj slave_cfg;
        slave_sequencer sequencer;
        slave_driver driver;
        slave_monitor monitor;
        uvm_analysis_port #(slave_seq_item) agt_ap;

        function new(string name = "slave_agent", uvm_component parent = null);
            super.new(name, parent);            
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            if (!uvm_config_db #(slave_config_obj)::get(this, "", "CFG", slave_cfg)) begin
                `uvm_fatal("build_phase", "Agent - Unable to get the configuration object");
            end
            if (slave_cfg.is_active == UVM_ACTIVE) begin
                sequencer = slave_sequencer::type_id::create("sequencer", this);
                driver    = slave_driver::type_id::create("driver", this);
            end
            
            monitor   = slave_monitor::type_id::create("monitor", this);
            agt_ap = new("agt_ap", this);
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            if (slave_cfg.is_active == UVM_ACTIVE) begin
                driver.slave_driver_vif   = slave_cfg.slave_config_vif;
                driver.seq_item_port.connect(sequencer.seq_item_export);
            end
            monitor.slave_monitor_vif = slave_cfg.slave_config_vif;
            monitor.mon_ap.connect(agt_ap);
        endfunction
    endclass
endpackage