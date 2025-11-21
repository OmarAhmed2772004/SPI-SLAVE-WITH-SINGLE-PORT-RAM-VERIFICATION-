package ram_agent_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    import ram_seq_item_pkg::*;
    import ram_monitor_pkg::*;
    import ram_driver_pkg::*;
    import ram_sequencer_pkg::*;
    import ram_config_obj_pkg::*;

    class ram_agent extends uvm_agent;
        `uvm_component_utils(ram_agent)

        ram_config_obj ram_cfg;
        ram_sequencer sequencer;
        ram_driver driver;
        ram_monitor monitor;
        uvm_analysis_port #(ram_seq_item) agt_ap;

        function new(string name = "ram_agent", uvm_component parent = null);
            super.new(name, parent);            
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            if (!uvm_config_db #(ram_config_obj)::get(this, "", "RAM_CFG", ram_cfg)) begin
                `uvm_fatal("build_phase", "Agent - Unable to get the configuration object");
            end

            if (ram_cfg.is_active == UVM_ACTIVE) begin
                sequencer = ram_sequencer::type_id::create("sequencer", this);
                driver    = ram_driver::type_id::create("driver", this);
            end
            
            monitor   = ram_monitor::type_id::create("monitor", this);
            agt_ap = new("agt_ap", this);
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            if (ram_cfg.is_active == UVM_ACTIVE) begin
                driver.ram_driver_vif   = ram_cfg.ram_config_vif;
                driver.seq_item_port.connect(sequencer.seq_item_export);
            end
            monitor.ram_monitor_vif = ram_cfg.ram_config_vif;
            monitor.mon_ap.connect(agt_ap);
        endfunction
    endclass
endpackage