# Legacy Bridge: Integrating Rainbow Huff20

> **How to bridge Bare-Metal Purity into the Old World.**

---

Legacy DEXs like Uniswap V2/V3 and Sushi expect certain "Solidity-flavored" behaviors. While the Rainbow Huff20 is a pure EVM masterpiece, we've designed it to be 100% compatible with the legacy substrate.

## 1. Selector Purity
The Rainbow Huff20 uses standard ERC-20 method selectors. However, our internal logic uses a **0xe0 SHR** extraction pattern (224-bit shift) to isolate selectors. This ensures that even "dirty" calldata from legacy routers is processed with zero-latency precision.

## 2. Uniswap V2/V3 Integration
To create a liquidity pool for a Rainbow Token:

1. **Deployment**: Deploy the pre-compiled `RainbowERC20.bin`.
2. **Factory Interaction**: Call `createPair(tokenA, RainbowToken)` as usual.
3. **The "Based" Note**: Because our `transfer` and `transferFrom` functions are so optimized, the gas cost for a swap will be significantly lower than standard tokens, giving your LP a competitive edge in "JIT" environments.

## 3. Metadata Support
Standard Huff implementations often skip `name()`, `symbol()`, and `decimals()` to save gas. Rainbow Huff20 includes these as **Hardcoded Runtime Constant Returns**, meaning they are returned in a single opcode without ever touching storage. 

- **Decimals**: Always 18 (The Standard of Purity).
- **Name/Symbol**: Injected at the compile-time metadata slot.

## 4. Why "Fuck Them, Figure It Out"?
If a legacy UI doesn't recognize the token, it's likely because they are trying to read state via a "SafeERC20" wrapper that expects redundant `REVERT` strings. Rainbow Huff20 uses **Bare-Metal Reverts** (0x00) for maximum gas efficiency. If your UI breaks, update your ABI—the metal doesn't lie.

---

**Rainbow Huff20** - Bridging the Wired to the Real. 🌈✨🏹🩸
