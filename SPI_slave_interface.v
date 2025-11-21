module SPI_slave_interface #(
    parameter IDLE = 3'b000,
    parameter CHK_CMD = 3'b001,
    parameter WRITE = 3'b010,
    parameter READ_ADD = 3'b011,
    parameter READ_DATA = 3'b100
) (
    input clk, rst_n, MOSI, SS_n, tx_valid,
    input [7:0]tx_data,
    output reg rx_valid, MISO,
    output reg [9:0]rx_data
);
reg is_read_address_received;
reg [3:0]counter;
reg [2:0]cs,ns;

//State Memory
always @(posedge clk) begin
    if (~rst_n)
        cs <= IDLE;
    else
        cs <= ns;
end

//Next State Logic always block
always @(*) begin
    case (cs)
        IDLE : begin
            if (~SS_n)
                ns = CHK_CMD;
            else
                ns = IDLE;
        end
        CHK_CMD : begin
            if (SS_n == 0 && MOSI == 0) 
                ns = WRITE;
            else if (SS_n == 0 && MOSI == 1 && is_read_address_received == 0)
                ns = READ_ADD;
            else if (SS_n == 0 && MOSI == 1 && is_read_address_received == 1)
                ns = READ_DATA;
            else if (SS_n)
                ns = IDLE;
            else
                ns = CHK_CMD;
        end
        WRITE : begin
            if (SS_n)
                ns = IDLE;
            else
                ns = WRITE;
        end
        READ_ADD : begin
            if (SS_n) 
                ns = IDLE;
            else
                ns = READ_ADD;
        end
        READ_DATA : begin
            if (SS_n) 
                ns = IDLE;
            else
                ns = READ_DATA;
        end
    endcase
end

// Output Logic always block
always @(posedge clk) begin
    if (~rst_n) begin
        rx_valid <= 1'b0;
        MISO <= 1'b0;
        rx_data <= 10'b0;
        is_read_address_received <= 1'b0;
    end
    else begin
        rx_valid <= 0;
        case (cs)
            IDLE: begin
                rx_data <= 10'b0;
            end
            CHK_CMD : begin
                counter <= 10;      
            end
            WRITE: begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                    
                else begin
                    rx_valid <= 1'b1;
                end
            end
            
            READ_ADD: begin
                if (counter > 0) begin
                    rx_data[counter-1] <= MOSI;
                    counter <= counter - 1;
                end
                    
                else begin
                    rx_valid <= 1'b1;
                    is_read_address_received <= 1'b1;
                end
            end
            
            READ_DATA: begin
                if (tx_valid) begin
                    rx_valid <= 0;
                    if (counter > 0) begin
                        MISO <= tx_data[counter-1];
                        counter <= counter - 1;
                    end
                    else begin
                        is_read_address_received <= 0;
                    end
                end
                else begin
                    if (counter > 0) begin
                        rx_data[counter-1] <= slaveif.MOSI;
                        counter <= counter - 1;
                    end
                    else begin
                        rx_valid <= 1;
                        counter <= 8;
                    end
                end
            end
        endcase
    end
end
endmodule