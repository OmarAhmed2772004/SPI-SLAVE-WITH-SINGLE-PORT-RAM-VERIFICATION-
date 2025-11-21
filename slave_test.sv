package slave_test_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    import slave_config_obj_pkg::*;
    import slave_env_pkg::*;
    import slave_reset_sequence_pkg::*;
    import slave_main_sequence_pkg::*;
    
    class slave_test extends uvm_test;
        `uvm_component_utils(slave_test)

        slave_config_obj slave_config_obj_test;
        slave_env env;
        slave_reset_sequence reset_seq;
        slave_main_sequence main_seq;

        function new(string name = "slave_test", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            env                   = slave_env::type_id::create("env", this);
            slave_config_obj_test = slave_config_obj::type_id::create("slave_config_obj_test");
            reset_seq             = slave_reset_sequence::type_id::create("reset_seq");
            main_seq              = slave_main_sequence::type_id::create("main_seq");     
            
            if (!uvm_config_db#(virtual slave_if)::get(this, "", "slave_if", slave_config_obj_test.slave_config_vif)) begin
                `uvm_fatal("build_phase", "Test - Unable to get the virtual interface");
            end

            uvm_config_db#(slave_config_obj)::set(this, "*", "CFG", slave_config_obj_test);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);
            `uvm_info("run_phase", "Reset Asserted", UVM_LOW);
            reset_seq.start(env.agt.sequencer);
            `uvm_info("run_phase", "Reset Deasserted", UVM_LOW);

            `uvm_info("run_phase", "Stimulus Generation Started", UVM_LOW);
            main_seq.start(env.agt.sequencer);
            `uvm_info("run_phase", "Stimulus Generation Ended", UVM_LOW);
            phase.drop_objection(this);
        endtask
    endclass
endpackage