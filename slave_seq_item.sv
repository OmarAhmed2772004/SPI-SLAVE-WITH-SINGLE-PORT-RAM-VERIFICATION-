package slave_seq_item_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    class slave_seq_item extends uvm_sequence_item;
        `uvm_object_utils(slave_seq_item)

        rand bit rst_n, SS_n;
        bit tx_valid;
        logic [7:0] tx_data;
        logic [9:0] rx_data;
        bit rx_valid, MISO;
        bit MOSI;

        bit [2:0] cs;
        rand bit [2:0] ns;
        int counter;
        int SS_n_limit = 13;

        function void pre_randomize;
            if (!rst_n) begin
                cs = 3'b000;
            end
        endfunction

        function void post_randomize;
            if (counter == 0) begin
                if(cs == 3'b111)
                    SS_n_limit = 23;
                else
                    SS_n_limit = 13;
            end
            if (!rst_n) begin
                counter = 0;
            end
            else begin
                if (counter > 0 && counter < 4) begin
                    MOSI = cs[3-counter];
                end
                else begin
                    MOSI = $random;
                end
                if (counter == SS_n_limit - 1) begin
                    cs = ns;
                end
                counter = (counter + 1) % SS_n_limit;
            end
        endfunction

        function new(string name = "slave_seq_item");
            super.new(name);
        endfunction

        constraint c_reset {
            rst_n dist {0:=3, 1:=97};
        }

        constraint ns_c {
            ns inside {3'b000, 3'b001, 3'b110, 3'b111};
        }

        constraint SS_n_c {
            (!rst_n) -> (SS_n == 1);
            (counter < SS_n_limit - 1) -> (SS_n == 0);
            (counter == SS_n_limit - 1) -> (SS_n == 1);
        }

        // // part 1
        // constraint ns_part1_c {
        //     (cs == 3'b000) -> (ns == 3'b001);
        //     (cs == 3'b001) -> (ns == 3'b110);
        //     (cs == 3'b110) -> (ns == 3'b111);
        //     (cs == 3'b111) -> (ns == 3'b000);
        // }

        // part 3
        // Write only
        constraint ns_write_only_c {
            (cs == 3'b000) -> ns dist {3'b000 :/ 30, 3'b001 :/ 70};
            (cs == 3'b001) -> (ns == 3'b000);
        }

        // read only
        constraint ns_read_only_c {
            (cs == 3'b000) -> (ns == 3'b110);
            (cs == 3'b001) -> (ns == 3'b110);
            (cs == 3'b110) -> (ns == 3'b111);
            (cs == 3'b111) -> (ns == 3'b110);
        }

        // random read/write
        constraint ns_read_write_c {
            (cs == 3'b000) -> ns dist {3'b000 :/ 30, 3'b001 :/ 70};
            (cs == 3'b001) -> ns dist {3'b000 :/ 40, 3'b110 :/ 60};
            (cs == 3'b110) -> ns == 3'b111;
            (cs == 3'b111) -> ns dist {3'b000 :/ 60, 3'b110 :/ 40};
        }

        function string convert2string();
            return $sformatf("%s, rst_n=%0b, SS_n=%0b, MOSI=%0b, tx_valid=%0b, tx_data=%0b, rx_valid=%0b, rx_data=%0b, MISO=%0b",
                super.convert2string(), rst_n, SS_n, MOSI, tx_valid, tx_data, rx_valid, rx_data, MISO);
        endfunction

        function string convert2string_stimulus();
            return $sformatf("rst_n=%0b, SS_n=%0b, MOSI=%0b, tx_valid=%0b, tx_data=%0b",
                rst_n, SS_n, MOSI, tx_valid, tx_data);
        endfunction
    endclass
endpackage