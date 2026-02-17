import { ethers } from "hardhat";

async function main() {
  const [deployer] = await ethers.getSigners();

  console.log("Deploying with account:", deployer.address);

  const PuzzleAchievement = await ethers.getContractFactory(
    "PuzzleAchievement"
  );

  const contract = await PuzzleAchievement.deploy(deployer.address);

  await contract.waitForDeployment();

  console.log(
    "PuzzleAchievement deployed to:",
    await contract.getAddress()
  );
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
