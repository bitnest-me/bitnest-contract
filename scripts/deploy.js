const { ethers } = require("hardhat");

async function main() {
  const currentTimestampInSeconds = Math.round(Date.now() / 1000);
  const unlockTime = currentTimestampInSeconds + 60; // 1 minute from now

  const lockedAmount = ethers.parseEther("0.001");

  console.log("Deploying Lock contract...");
  console.log(`Unlock time: ${new Date(unlockTime * 1000).toISOString()}`);
  console.log(`Locked amount: ${ethers.formatEther(lockedAmount)} ETH`);

  const Lock = await ethers.getContractFactory("Lock");
  const lock = await Lock.deploy(unlockTime, { value: lockedAmount });

  await lock.waitForDeployment();

  console.log(`\nLock contract deployed to: ${await lock.getAddress()}`);
  console.log(`Deployment transaction hash: ${lock.deploymentTransaction().hash}`);
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
