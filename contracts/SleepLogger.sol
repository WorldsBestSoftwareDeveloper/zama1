// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import { FHE, euint8, externalEuint8 } from "@fhevm/solidity/lib/FHE.sol";

contract SleepLogger {
    mapping(address => euint8) public encryptedHours;
    mapping(address => euint8) public encryptedQuality;

    event SleepLogged(address indexed user, string recommendation);

    function logSleep(
        externalEuint8 calldata encHours,
        externalEuint8 calldata encQuality,
        bytes calldata inputProof
    ) external {
        euint8 hours = FHE.fromExternal(encHours, inputProof);
        euint8 quality = FHE.fromExternal(encQuality, inputProof);

        encryptedHours[msg.sender] = hours;
        encryptedQuality[msg.sender] = quality;

        // Simple encrypted AI logic
        euint8 minHours = FHE.asEuint8(14);   // 7.0 × 2
        euint8 minQuality = FHE.asEuint8(60); // 6 × 10

        bool needMoreSleep = FHE.lt(hours, minHours);
        bool needBetterQuality = FHE.lt(quality, minQuality);

        string memory recommendation = "Perfect sleep! Keep it up";
        if (needMoreSleep && needBetterQuality) {
            recommendation = "Sleep 7+ hours & no caffeine after 2 PM";
        } else if (needMoreSleep) {
            recommendation = "Aim for 7+ hours tonight";
        } else if (needBetterQuality) {
            recommendation = "Avoid caffeine after 2 PM tomorrow";
        }

        emit SleepLogged(msg.sender, recommendation);
    }
}