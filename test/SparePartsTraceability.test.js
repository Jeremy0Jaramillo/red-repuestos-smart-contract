const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("SparePartsTraceability", function () {
  async function fixture() {
    const [owner, maker, distributor, outsider] = await ethers.getSigners();
    const Factory = await ethers.getContractFactory("SparePartsTraceability");
    const contract = await Factory.deploy();
    await contract.waitForDeployment();
    return { contract, owner, maker, distributor, outsider };
  }

  it("autoriza a un fabricante y registra un repuesto", async function () {
    const { contract, maker } = await fixture();
    await contract.setParticipantAuthorization(maker.address, true);
    const id = ethers.keccak256(ethers.toUtf8Bytes("REP-EC-001"));
    const hash = ethers.keccak256(ethers.toUtf8Bytes("certificado-demo"));
    await expect(contract.connect(maker).registerPart(id, "REP-EC-001", "Módulo electrónico", hash))
      .to.emit(contract, "PartRegistered");
    expect((await contract.getPart(id)).serialNumber).to.equal("REP-EC-001");
    expect(await contract.getHistoryCount(id)).to.equal(1);
  });

  it("registra transferencias con hash de evidencia", async function () {
    const { contract, maker, distributor } = await fixture();
    await contract.setParticipantAuthorization(maker.address, true);
    await contract.setParticipantAuthorization(distributor.address, true);
    const id = ethers.keccak256(ethers.toUtf8Bytes("REP-EC-002"));
    const h1 = ethers.keccak256(ethers.toUtf8Bytes("certificado"));
    const h2 = ethers.keccak256(ethers.toUtf8Bytes("acta"));
    await contract.connect(maker).registerPart(id, "REP-EC-002", "Sensor", h1);
    await contract.connect(distributor).recordEvent(id, "TRANSFERENCIA", "Quito", h2);
    expect(await contract.getHistoryCount(id)).to.equal(2);
    expect((await contract.getHistoryEvent(id, 1)).evidenceHash).to.equal(h2);
  });

  it("rechaza operaciones de usuarios no autorizados", async function () {
    const { contract, outsider } = await fixture();
    const id = ethers.keccak256(ethers.toUtf8Bytes("REP-EC-003"));
    await expect(contract.connect(outsider).registerPart(id, "REP-EC-003", "Repuesto", ethers.ZeroHash))
      .to.be.revertedWith("Not authorized");
  });

  it("impide duplicar identificadores", async function () {
    const { contract } = await fixture();
    const id = ethers.keccak256(ethers.toUtf8Bytes("REP-EC-004"));
    await contract.registerPart(id, "REP-EC-004", "Repuesto", ethers.ZeroHash);
    await expect(contract.registerPart(id, "REP-EC-004", "Duplicado", ethers.ZeroHash))
      .to.be.revertedWith("Part already registered");
  });
});
