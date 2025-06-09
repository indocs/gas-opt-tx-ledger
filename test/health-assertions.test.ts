import { expect } from "chai";
import { ethers } from "hardhat";

describe("Health check placeholders", function() {
  it("should have a valid chainId", async function() {
    const [signer] = await ethers.getSigners();
    const { chainId } = await signer.provider!.getNetwork();
    expect(chainId).to.be.a("number");
    expect(chainId).to.be.greaterThan(0);
  });
});
