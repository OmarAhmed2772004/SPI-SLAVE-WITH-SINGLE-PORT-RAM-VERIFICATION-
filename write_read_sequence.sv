package write_read_sequence_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    import slave_seq_item_pkg::*;

    class write_read_sequence extends uvm_sequence #(slave_seq_item);
        `uvm_object_utils(write_read_sequence)

        slave_seq_item seq_item;

        function new(string name = "write_read_sequence");
            super.new(name);
        endfunction

        task body;
            seq_item = slave_seq_item::type_id::create("seq_item");
            repeat (100000) begin
                start_item(seq_item);
                seq_item.ns_write_only_c.constraint_mode(0);
                seq_item.ns_read_only_c.constraint_mode(0);
                seq_item.ns_read_write_c.constraint_mode(1);
                assert(seq_item.randomize());
                finish_item(seq_item);
            end
        endtask
    endclass
endpackage