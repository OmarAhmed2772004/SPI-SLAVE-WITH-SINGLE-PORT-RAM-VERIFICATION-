package ram_test_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    import ram_config_obj_pkg::*;
    import ram_env_pkg::*;
    import ram_reset_sequence_pkg::*;
    import ram_write_only_sequence_pkg::*;
    import ram_read_only_sequence_pkg::*;
    import ram_write_read_sequence_pkg::*;

    class ram_test extends uvm_test;
        `uvm_component_utils(ram_test)

        ram_config_obj ram_config_obj_test;
        ram_env env;
        ram_reset_sequence reset_seq;
        ram_write_only_sequence write_only_seq;
        ram_read_only_sequence read_only_seq;
        ram_write_read_sequence write_read_seq;

        function new(string name = "ram_test", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            env                   = ram_env::type_id::create("ram_env", this);
            ram_config_obj_test   = ram_config_obj::type_id::create("ram_config_obj_test");
            reset_seq             = ram_reset_sequence::type_id::create("reset_seq");
            write_only_seq        = ram_write_only_sequence::type_id::create("write_only_seq");
            read_only_seq         = ram_read_only_sequence::type_id::create("read_only_seq");
            write_read_seq        = ram_write_read_sequence::type_id::create("write_read_seq");   
            
            if (!uvm_config_db#(virtual ram_if)::get(this, "", "ram_if", ram_config_obj_test.ram_config_vif)) begin
                `uvm_fatal("build_phase", "Test - Unable to get the virtual interface");
            end

            uvm_config_db#(ram_config_obj)::set(this, "*", "CFG", ram_config_obj_test);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);
            `uvm_info("run_phase", "Reset Asserted", UVM_LOW);
            reset_seq.start(env.agt.sequencer);
            `uvm_info("run_phase", "Reset Deasserted", UVM_LOW);

            `uvm_info("run_phase", "Stimulus Generation Started", UVM_LOW);
            write_only_seq.start(env.agt.sequencer);
            read_only_seq.start(env.agt.sequencer);
            write_read_seq.start(env.agt.sequencer);
            `uvm_info("run_phase", "Stimulus Generation Ended", UVM_LOW);
            phase.drop_objection(this);
        endtask
    endclass
endpackage