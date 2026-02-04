module pipeline_reg #(
    parameter int DATA_WIDTH = 32
) (
    input  logic                   clk,
    input  logic                   rst_n,

    // Input interface
    input  logic                   in_valid,
    output logic                   in_ready,
    input  logic [DATA_WIDTH-1:0]   in_data,

    // Output interface
    output logic                   out_valid,
    input  logic                   out_ready,
    output logic [DATA_WIDTH-1:0]   out_data
);

    logic [DATA_WIDTH-1:0] data_q;
    logic                  valid_q;

    // Handshake conditions
    logic accept;
    logic consume;

    assign accept  = in_valid  && in_ready;
    assign consume = out_valid && out_ready;

    // Ready when empty or when data will be consumed
    assign in_ready  = ~valid_q || consume;

    assign out_valid = valid_q;
    assign out_data  = data_q;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            valid_q <= 1'b0;
            data_q  <= '0;
        end else begin
            // Store new data when accepted
            if (accept) begin
                data_q <= in_data;
            end

            // Update valid flag
            case ({accept, consume})
                2'b10: valid_q <= 1'b1; // load only
                2'b01: valid_q <= 1'b0; // consume only
                2'b11: valid_q <= 1'b1; // pass-through
                default: valid_q <= valid_q; // hold
            endcase
        end
    end

endmodule
