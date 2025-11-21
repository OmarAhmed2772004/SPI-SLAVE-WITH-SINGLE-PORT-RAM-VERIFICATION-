module ram_sva (input clk, rst_n, rx_valid, tx_valid, input [9:0]din, input [7:0]dout);
    property reset_property;
		@(posedge clk)
		!rst_n |=> (!tx_valid && !dout);
	endproperty

	reset_assertion:assert property (reset_property);
	reset_coverage:cover property (reset_property);

    property chk_tx_valid_deasserted_property;
		@(posedge clk) disable iff (!rst_n)
		!(din[9:8] == 2'b11) && (rx_valid) |=> !(tx_valid);
	endproperty

	chk_tx_valid_deasserted_assertion:assert property (chk_tx_valid_deasserted_property);
	chk_tx_valid_deasserted_coverage:cover property (chk_tx_valid_deasserted_property);

    property chk_tx_valid_asserted_property;
		@(posedge clk) disable iff (!rst_n)
		(din[9:8] == 2'b11) && (rx_valid) |=> (tx_valid) ##1 !(tx_valid)[->1];
	endproperty

	chk_tx_valid_asserted_assertion:assert property (chk_tx_valid_asserted_property);
	chk_tx_valid_asserted_coverage:cover property (chk_tx_valid_asserted_property);
    
    property write_data_after_write_address_property;
		@(posedge clk) disable iff (!rst_n)
		(din[9:8] == 2'b00) |=> (din[9:8] == 2'b01)[->1];
	endproperty

	write_data_after_write_address_assertion:assert property (write_data_after_write_address_property);
	write_data_after_write_address_coverage:cover property (write_data_after_write_address_property);

    property read_data_after_read_address_property;
		@(posedge clk) disable iff (!rst_n)
		(din[9:8] == 2'b10) |=> (din[9:8] == 2'b11)[->1];
	endproperty

	read_data_after_read_address_assertion:assert property (read_data_after_read_address_property);
	read_data_after_read_address_coverage:cover property (read_data_after_read_address_property);
endmodule