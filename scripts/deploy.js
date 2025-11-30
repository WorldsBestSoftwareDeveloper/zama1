async function main() {
  const SleepLogger = await ethers.getContractFactory("SleepLogger");
  const contract = await SleepLogger.deploy();
  await contract.waitForDeployment();
  console.log("Zama SleepLogger deployed to:");
  console.log(await contract.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});