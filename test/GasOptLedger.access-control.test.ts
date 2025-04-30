import { ethers } from "hardhat";
import { expect } from "chai";

describe("GasOptLedger access control", function () {
  it("only owner can withdraw", async function () {
    const [owner, nonOwner] = await ethers.getSigners();

    const GasOptLedger = await ethers.getContractFactory("GasOptLedger");
    const ledger = await GasOptLedger.deploy();
    await ledger.deployed();

    // Attempt to withdraw from a non-owner account should revert with access control error
    await expect(ledger.connect(nonOwner).withdraw()).to.be.revertedWith(
      /Ownable: caller is not the owner/
    );

    // Owner should be able to withdraw (sanity check)
    // Note: This assumes there is a withdraw function that the owner can call.
    // If withdraw requires funds or specific state, this test may need adjustment.
    // Here we simply ensure the owner call does not revert.
    await expect(ledger.connect(owner).withdraw()).to.not.be.reverted;
  });
});
