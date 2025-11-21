package ram_seq_item_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    class ram_seq_item extends uvm_sequence_item;
        `uvm_object_utils(ram_seq_item)

        bit       rst_n, rx_valid;
        logic   [9:0] din;
        logic   [9:0]old_din;
        bit          tx_valid;
        logic   [7:0] dout;

        function void post_randomize;
            old_din = din;
        endfunction

        function new(string name = "ram_seq_item");
            super.new(name);
        endfunction

        // constraint c_reset {
        //     rst_n dist {0:=3, 1:=97};
        // }
        constraint c_rx_valid {
            rx_valid dist {0:=3, 1:=97};
        }

        // Write only
        constraint write_only_c {
            (old_din[9:8] == 2'b00) -> din[9:8] dist {2'b00 :/ 30, 2'b01 :/ 70};
            (old_din[9:8] == 2'b01) -> (din[9:8] == 2'b00);
        }

        // Read only
        constraint read_only_c {
            (old_din[9:8] == 2'b10) -> (din[9:8] == 2'b11);
            (old_din[9:8] == 2'b11) -> (din[9:8] == 2'b10);
        }

        // random read/write
        constraint read_write_c {
            (old_din[9:8] == 2'b00) -> din[9:8] dist {2'b00 :/ 30, 2'b01 :/ 70};
            (old_din[9:8] == 2'b01) -> din[9:8] dist {2'b00 :/ 40, 2'b10 :/ 60};
            (old_din[9:8] == 2'b10) -> (din[9:8] == 2'b11);
            (old_din[9:8] == 2'b11) -> din[9:8] dist {2'b00 :/ 60, 2'b10 :/ 40};
        }

        function string convert2string();
            return $sformatf("%s, rst_n=%0b, rx_valid=%0b, din=%0b, tx_valid=%0b, dout=%0b",
                super.convert2string(), rst_n, rx_valid, din, tx_valid, dout);
        endfunction

        function string convert2string_stimulus();
            return $sformatf("rst_n=%0b, rx_valid=%0b, din=%0b,",
                                rst_n, rx_valid, din);
        endfunction
    endclass
endpackage