package spi_wrapper_test_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    import slave_config_obj_pkg::*;
    import ram_config_obj_pkg::*;
    import ram_env_pkg::*;
    import slave_env_pkg::*;
    import reset_sequence_pkg::*;
    import write_only_sequence_pkg::*;
    import read_only_sequence_pkg::*;
    import write_read_sequence_pkg::*;
    
    class spi_wrapper_test extends uvm_test;
        `uvm_component_utils(spi_wrapper_test)

        slave_config_obj slave_config_obj_test;
        ram_config_obj   ram_config_obj_test;
        slave_env slave_enviroment;
        ram_env   ram_enviroment;
        reset_sequence reset_seq;
        write_only_sequence write_only_seq;
        read_only_sequence read_only_seq;
        write_read_sequence write_read_seq;

        function new(string name = "spi_wrapper_test", uvm_component parent = null);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            slave_enviroment      = slave_env::type_id::create("slave_enviroment", this);
            ram_enviroment        = ram_env::type_id::create("ram_enviroment", this);
            slave_config_obj_test = slave_config_obj::type_id::create("slave_config_obj_test");
            ram_config_obj_test   = ram_config_obj::type_id::create("ram_config_obj_test");
            reset_seq             = reset_sequence::type_id::create("reset_seq");
            write_only_seq        = write_only_sequence::type_id::create("write_only_seq");
            read_only_seq         = read_only_sequence::type_id::create("read_only_seq");
            write_read_seq        = write_read_sequence::type_id::create("write_read_seq");       
            
            if (!uvm_config_db#(virtual slave_if)::get(this, "", "slave_if", slave_config_obj_test.slave_config_vif)) begin
                `uvm_fatal("build_phase", "Test - Unable to get the virtual interface");
            end
            if (!uvm_config_db#(virtual ram_if)::get(this, "", "ram_if", ram_config_obj_test.ram_config_vif)) begin
                `uvm_fatal("build_phase", "Test - Unable to get the virtual interface");
            end
            slave_config_obj_test.is_active = UVM_ACTIVE;
            ram_config_obj_test.is_active   = UVM_PASSIVE;

            uvm_config_db#(slave_config_obj)::set(this, "*", "CFG", slave_config_obj_test);
            uvm_config_db#(ram_config_obj)::set(this, "*", "RAM_CFG", ram_config_obj_test);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);
            `uvm_info("run_phase", "Reset Asserted", UVM_LOW);
            reset_seq.start(slave_enviroment.agt.sequencer);
            `uvm_info("run_phase", "Reset Deasserted", UVM_LOW);

            `uvm_info("run_phase", "Stimulus Generation Started", UVM_LOW);
            write_only_seq.start(slave_enviroment.agt.sequencer);
            read_only_seq.start(slave_enviroment.agt.sequencer);
            write_read_seq.start(slave_enviroment.agt.sequencer);
            `uvm_info("run_phase", "Stimulus Generation Ended", UVM_LOW);
            phase.drop_objection(this);
        endtask
    endclass
endpackage