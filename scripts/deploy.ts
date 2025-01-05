import { ethers } from 'hardhat';

async function main() {
  const [deployer] = await ethers.getSigners();
  console.log('Deploying GasOptLedger with', deployer.address);

  const GasOptLedger = await ethers.getContractFactory('GasOptLedger');
  const contract = await GasOptLedger.deploy();
  await contract.deployed();
  console.log('GasOptLedger deployed at:', contract.address);
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
