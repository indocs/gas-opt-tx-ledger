import { ethers } from "hardhat";

async function main() {
  // Deploy the GasOptLedger contract and log its address
  const GasOptLedger = await ethers.getContractFactory("GasOptLedger");
  const ledger = await GasOptLedger.deploy();
  await ledger.deployed();
  console.log("GasOptLedger deployed to:", ledger.address);

  // Optional: verify deployment by fetching the owner if OwnablePause is present
  if ((ledger as any).owner) {
    try {
      const owner = await (ledger as any).owner();
      console.log("GasOptLedger owner:", owner);
    } catch (_) {
      // ignore if not available
    }
  }
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
