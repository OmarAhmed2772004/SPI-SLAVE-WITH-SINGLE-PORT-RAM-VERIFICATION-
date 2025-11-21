module SPI_wrapper_sva (input clk, rst_n, SS_n, MISO, MOSI);
    property wrapper_reset_property;
		@(posedge clk)
		!rst_n |=> (!MISO);
	endproperty

    wrapper_reset_assertion:assert property (wrapper_reset_property);
	wrapper_reset_coverage:cover property (wrapper_reset_property);

    property MISO_is_stable_property;
		@(posedge clk) disable iff (!rst_n)
		!(WRAPPER.rx_data_din[9:8] == 2'b11) |-> $stable(MISO)[->1];
	endproperty

    MISO_is_stable_assertion:assert property (MISO_is_stable_property);
	MISO_is_stable_coverage:cover property (MISO_is_stable_property);
endmodule