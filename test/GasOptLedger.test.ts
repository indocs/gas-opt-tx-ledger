import { expect } from 'chai';
import { ethers } from 'hardhat';
import { Contract } from 'ethers';

describe('GasOptLedger batching', function () {
  let ledger: Contract;
  let owner: string;
  let addr1: string;
  let addr2: string;

  beforeEach(async function () {
    [owner, addr1, addr2] = await ethers.getSigners().then((s) => s.map((x) => x.address));
    const Ledger = await ethers.getContractFactory('GasOptLedger');
    ledger = await Ledger.deploy();
    await ledger.deployed();
  });

  it('initializes with zero balances and nonce 0', async function () {
    const bal1 = await ledger.balanceOf(addr1);
    expect(bal1).to.equal(0);
    const nonce = await ledger.nonces(owner);
    expect(nonce).to.equal(0);
  });

  it('performs batchMint with matching arrays and nonce', async function () {
    const batch = [addr1, addr2];
    const amounts = [100, 200];
    const nonce = await ledger.nonces(owner);

    // use a signer for owner
    const signer = (await ethers.getSigners())[0];
    const tx = await ledger.connect(signer).batchMint(batch, amounts, nonce);
    await tx.wait();

    const bal1 = await ledger.balanceOf(addr1);
    const bal2 = await ledger.balanceOf(addr2);
    expect(bal1).to.equal(100);
    expect(bal2).to.equal(200);

    const nextNonce = await ledger.nonces(owner);
    expect(nextNonce).to.equal(nonce.add(1));
  });

  it('rejects batchMint with invalid nonce', async function () {
    const batch = [addr1];
    const amounts = [50];
    const invalidNonce = 9999;
    const signer = (await ethers.getSigners())[0];
    await expect(ledger.connect(signer).batchMint(batch, amounts, invalidNonce)).to.be.revertedWith(/invalid nonce/);
  });
});
