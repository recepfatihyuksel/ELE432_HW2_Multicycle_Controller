module controller(
    input  logic       clk,
    input  logic       reset,
    input  logic [6:0] op,
    input  logic [2:0] funct3,
    input  logic       funct7b5,
    input  logic       zero,
    output logic [1:0] immsrc,
    output logic [1:0] alusrca,
    output logic [1:0] alusrcb,
    output logic [1:0] resultsrc,
    output logic       adrsrc,
    output logic [2:0] alucontrol,
    output logic       irwrite,
    output logic       pcwrite,
    output logic       regwrite,
    output logic       memwrite
);

    logic       branch;
    logic       pcupdate;
    logic [1:0] aluop;

    maindec md(
        .clk(clk),
        .reset(reset),
        .op(op),
        .alusrca(alusrca),
        .alusrcb(alusrcb),
        .resultsrc(resultsrc),
        .adrsrc(adrsrc),
        .irwrite(irwrite),
        .pcupdate(pcupdate),
        .regwrite(regwrite),
        .memwrite(memwrite),
        .branch(branch),
        .aluop(aluop)
    );

    aludec ad(
        .opb5(op[5]),
        .funct3(funct3),
        .funct7b5(funct7b5),
        .aluop(aluop),
        .alucontrol(alucontrol)
    );

    instrdec id(
        .op(op),
        .immsrc(immsrc)
    );

    assign pcwrite = pcupdate | (branch & zero);

endmodule