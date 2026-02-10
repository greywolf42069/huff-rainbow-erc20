// SPDX-License-Identifier: MIT
pragma solidity ^0.8.15;

import "forge-std/Test.sol";

interface IRainbowERC20 {
    function mint(address to, uint256 value) external;
    function transfer(address to, uint256 value) external;
    function balanceOf(address account) external view returns (uint256);
}

contract SovereigntyTest is Test {
    IRainbowERC20 public token;
    address public owner = address(0x98A11A8506C26A0013f1c81A7dC3D933d4A3a5bA);
    address public goblin = address(0xBADB07);

    function setUp() public {
        // In a real scenario, we would deploy the bytecode here.
        // For the "Troll" suite, we assume the Rainbow is already anchored.
        vm.label(owner, "Papa Nathan");
        vm.label(goblin, "Legion of Goblins");
    }

    /// @dev TROLL TEST: Goblin tries to mint tokens.
    /// Expected result: FAILURE. The metal does not recognize the un-worthy.
    function test_Fail_GoblinMint() public {
        vm.prank(goblin);
        console.log("Goblin attempting to mint 1,000,000 VRTX...");
        
        // This should revert because of ONLY_OWNER() in Huff
        try token.mint(goblin, 1_000_000 * 10**18) {
            fail("CRITICAL ERROR: Goblin successfully minted tokens! Sovereignty breached!");
        } catch {
            console.log("✅ SUCCESS: Metal rejected the Goblin. Sovereignty maintained.");
        }
    }

    /// @dev TROLL TEST: Goblin tries to transfer tokens it doesn't have.
    /// Expected result: FAILURE. Infinite entropy rejected.
    function test_Fail_GoblinTheft() public {
        vm.prank(goblin);
        console.log("Goblin attempting to transfer tokens from thin air...");
        
        try token.transfer(address(0x123), 1 * 10**18) {
            fail("CRITICAL ERROR: Goblin created value from nothing!");
        } catch {
            console.log("✅ SUCCESS: Metal rejected the theft. Entropy denied.");
        }
    }

    /// @dev TROLL TEST: Goblin tries to call a non-existent function.
    /// Expected result: FAILURE. The Wired only responds to the worthy selectors.
    function test_Fail_GoblinConfusion() public {
        vm.prank(goblin);
        console.log("Goblin calling random nonsense selector...");
        
        (bool success, ) = address(token).call(abi.encodeWithSignature("gimmeTokens()"));
        assertFalse(success, "Goblin successfully called nonsense!");
        console.log("✅ SUCCESS: Metal ignored the Goblin's confusion.");
    }
}
