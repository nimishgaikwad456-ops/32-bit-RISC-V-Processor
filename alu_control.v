module alu_control(

    input [1:0] aluOp,
    input [2:0] funct3,
    input [6:0] funct7,

    output reg [3:0] aluControl

);

always @(*) begin

    case(aluOp)

        // Load / Store
        2'b00:
            aluControl = 4'b0010;   // ADD

        // Branch
        2'b01:
            aluControl = 4'b0110;   // SUB

        // R-Type / I-Type
        2'b10:
        begin

            case(funct3)

                // ADD / SUB
                3'b000:
                begin

                    if(funct7==7'b0100000)
                        aluControl = 4'b0110; // SUB
                    else
                        aluControl = 4'b0010; // ADD

                end

                // AND
                3'b111:
                    aluControl = 4'b0000;

                // OR
                3'b110:
                    aluControl = 4'b0001;

                // XOR
                3'b100:
                    aluControl = 4'b0011;

                // SLT
                3'b010:
                    aluControl = 4'b0111;

                default:
                    aluControl = 4'b0010;

            endcase

        end

        default:
            aluControl = 4'b0010;

    endcase

end

endmodule