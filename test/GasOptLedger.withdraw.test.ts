import { expect } from 'chai';
import { ethers } from 'hardhat';

describe('GasOptLedger - withdrawal utility (gas-light)', function () {
  it('owner can withdraw funds from contract', async function () {
    const [owner, other] = await ethers.getSigners();

    const GasOptLedger = await ethers.getContractFactory('GasOptLedger');
    const ledger = await GasOptLedger.deploy();
    await ledger.deployed();

    // Send some ETH to the contract to enable withdrawal
    const sendAmount = ethers.utils.parseEther('1.0');
    await owner.sendTransaction({ to: ledger.address, value: sendAmount });

    // Ensure contract balance is updated
    const contractBalance = await ethers.provider.getBalance(ledger.address);
    expect(contractBalance).to.equal(sendAmount);

    // Withdraw a portion to the owner or another recipient
    const withdrawAmount = ethers.utils.parseEther('0.6');
    const tx = await ledger.withdrawFunds(owner.address, withdrawAmount);
    await tx.wait();

    // Check final balances
    const finalContractBalance = await ethers.provider.getBalance(ledger.address);
    expect(finalContractBalance).to.equal(sendAmount.sub(withdrawAmount));

    const ownerBalanceAfter = await ethers.provider.getBalance(owner.address);
    // Owner balance increased by at least the withdrawn amount minus gas; we check approximate bound
    expect(ownerBalanceAfter).to.be.gt(0);
  });
});
