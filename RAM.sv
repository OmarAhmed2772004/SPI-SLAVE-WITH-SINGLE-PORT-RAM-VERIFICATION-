module RAM (ram_if ramif/*din,clk,rst_n,rx_valid,dout,tx_valid*/);

// input      [9:0] din;
// input            clk, rst_n, rx_valid;

// output reg [7:0] dout;
// output reg       tx_valid;

reg [7:0] MEM [255:0];

reg [7:0] Rd_Addr, Wr_Addr;

always @(posedge ramif.clk) begin
    if (~ramif.rst_n) begin
        ramif.dout <= 0;
        ramif.tx_valid <= 0;
        Rd_Addr <= 0;
        Wr_Addr <= 0;
    end
    else  begin
        if (ramif.rx_valid)    
            case (ramif.din[9:8])
                2'b00 : Wr_Addr <= ramif.din[7:0];
                2'b01 : MEM[Wr_Addr] <= ramif.din[7:0];
                2'b10 : Rd_Addr <= ramif.din[7:0];
                2'b11 : begin
                    ramif.dout <= MEM[Rd_Addr];  // Rd_Addr not Wr_Addr
                    ramif.tx_valid <= 1;
                end 
                default : ramif.dout <= 0;
            endcase
        // ramif.tx_valid <= (ramif.din[9] && ramif.din[8] && ramif.rx_valid)? 1'b1 : 1'b0; // // tx_valid high only one cyle which is wrong
            if (ramif.tx_valid && (!ramif.din[9] || !ramif.din[8])) begin
                ramif.tx_valid <= 0;
            end
    end                                         
end

endmodule