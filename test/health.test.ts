import { expect } from 'chai';
import { ethers } from 'hardhat';

describe('Healthcheck', function () {
  it('sanity check should always pass', async function () {
    // Minimal sanity test to ensure test suite wiring remains healthy
    expect(true).to.equal(true);
  });

  it('dummy block to ensure test runner stability', async function () {
    const [owner] = await ethers.getSigners();
    expect(owner.address).to.properAddress;
  });
});
