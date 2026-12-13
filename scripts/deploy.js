const { ethers } = require("hardhat");
async function main() {
  const Factory = await ethers.getContractFactory("SparePartsTraceability");
  const contract = await Factory.deploy();
  await contract.waitForDeployment();
  console.log("SparePartsTraceability deployed at:", await contract.getAddress());
}
main().catch((e) => { console.error(e); process.exitCode = 1; });
