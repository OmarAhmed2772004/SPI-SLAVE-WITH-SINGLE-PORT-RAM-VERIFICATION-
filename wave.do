onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider {Slave interface}
add wave -noupdate /top/slaveif/clk
add wave -noupdate /top/slaveif/rst_n
add wave -noupdate /top/slaveif/MOSI
add wave -noupdate /top/slaveif/SS_n
add wave -noupdate /top/slaveif/tx_valid
add wave -noupdate /top/slaveif/tx_data
add wave -noupdate /top/slaveif/rx_data
add wave -noupdate /top/slaveif/rx_valid
add wave -noupdate /top/slaveif/MISO
add wave -noupdate -divider {Ram interface}
add wave -noupdate /top/ramif/clk
add wave -noupdate /top/ramif/rst_n
add wave -noupdate /top/ramif/rx_valid
add wave -noupdate /top/ramif/din
add wave -noupdate /top/ramif/dout
add wave -noupdate /top/ramif/tx_valid
add wave -noupdate -divider Reference
add wave -noupdate /ref_pkg::MISO_ref
add wave -noupdate /ref_pkg::rx_valid_ref
add wave -noupdate /ref_pkg::rx_data_ref
add wave -noupdate /ref_pkg::tx_valid_ref
add wave -noupdate /ref_pkg::dout_ref
add wave -noupdate -divider {States and internal signals}
add wave -noupdate /top/DUT/SLAVE_instance/cs
add wave -noupdate /top/Wrapper_reference/SPI_slave/cs
add wave -noupdate /top/DUT/SLAVE_instance/ns
add wave -noupdate /top/Wrapper_reference/SPI_slave/ns
add wave -noupdate /top/DUT/SLAVE_instance/received_address
add wave -noupdate /top/Wrapper_reference/SPI_slave/is_read_address_received
add wave -noupdate -divider Counters
add wave -noupdate -radix unsigned /uvm_root/uvm_test_top/slave_enviroment/sb/correct_count
add wave -noupdate -radix unsigned /uvm_root/uvm_test_top/slave_enviroment/sb/error_count
add wave -noupdate -radix unsigned /uvm_root/uvm_test_top/ram_enviroment/sb/correct_count
add wave -noupdate -radix unsigned /uvm_root/uvm_test_top/ram_enviroment/sb/error_count
add wave -noupdate -divider Assertions
add wave -noupdate /top/DUT/RAM_instance/ram_sva_inst/reset_assertion
add wave -noupdate /top/DUT/RAM_instance/ram_sva_inst/chk_tx_valid_deasserted_assertion
add wave -noupdate /top/DUT/RAM_instance/ram_sva_inst/chk_tx_valid_asserted_assertion
add wave -noupdate /top/DUT/RAM_instance/ram_sva_inst/write_data_after_write_address_assertion
add wave -noupdate /top/DUT/RAM_instance/ram_sva_inst/read_data_after_read_address_assertion
add wave -noupdate /top/DUT/SLAVE_instance/reset_assertion
add wave -noupdate /top/DUT/SLAVE_instance/rx_valid_assertion
add wave -noupdate /top/DUT/SLAVE_instance/SS_n_assertion
add wave -noupdate /top/DUT/SLAVE_instance/SS_n_extended_assertion
add wave -noupdate /top/DUT/SLAVE_instance/IDLE_transitions_assertion
add wave -noupdate /top/DUT/SLAVE_instance/CHK_CMD_transitions_assertion
add wave -noupdate /top/DUT/SLAVE_instance/WRITE_transitions_assertion
add wave -noupdate /top/DUT/SLAVE_instance/READ_ADD_transitions_assertion
add wave -noupdate /top/DUT/SLAVE_instance/READ_DATA_transitions_assertion
add wave -noupdate /top/DUT/SPI_wrapper_sva_inst/wrapper_reset_assertion
add wave -noupdate /top/DUT/SPI_wrapper_sva_inst/MISO_is_stable_assertion
add wave -noupdate -divider Memory
add wave -noupdate /top/DUT/RAM_instance/MEM
add wave -noupdate /top/Wrapper_reference/RAM/mem
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {77984 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 363
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {77970 ns} {78021 ns}
