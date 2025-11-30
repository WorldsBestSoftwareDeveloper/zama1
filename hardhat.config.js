require("@nomicfoundation/hardhat-toolbox");
require("@fhevm/hardhat-plugin");   // ← this enables Zama FHE

/** @type import('hardhat/config').HardhatUserConfig */
module.exports = {
  solidity: "0.8.24",
  networks: {
    sepolia: {
      url: "https://eth-sepolia.g.alchemy.com/v2/iuZxS4jmPdcyMHP6oV_cZ",   
      accounts: ["0x30b06bd9b4132c538820e7a7ab1b222b727438c3e89ebdd510dbd434b7995123"]                      
    }
  },
  fhevm: {
    enabled: true
  }
};