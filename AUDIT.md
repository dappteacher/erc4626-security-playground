
# ERC4626 Audit Notes

This document outlines three critical vulnerabilities commonly found in naive ERC4626 implementations.

---

## H-01: Inflation Attack (First Depositor Attack)

### Location
```
convertToShares()
convertToAssets()
```

### Description

When `totalSupply == 0`, share price initialization is manipulable:

```solidity
if (supply == 0) return assets;
```

This allows the first depositor to control vault pricing.

---

### Exploit Scenario

1. Attacker deposits 1 wei → gets 1 share
2. Attacker donates large amount directly to vault
3. Vault state:
```
totalAssets = huge
totalSupply = 1
```
4. Victim deposits funds → receives ~0 shares

---

### Impact

- Complete dilution of future depositors
- Attacker captures nearly all vault value

---

### Mitigation

Introduce virtual liquidity:

```solidity
uint256 private constant VIRTUAL_SHARES = 1e6;
uint256 private constant VIRTUAL_ASSETS = 1e6;
```

```solidity
(assets * (supply + VIRTUAL_SHARES)) /
(totalAssets + VIRTUAL_ASSETS)
```

---

## H-02: Fee Accounting Mismatch

### Location
```
deposit()
previewDeposit()
```

### Description

Fee is applied inconsistently between preview and execution.

This violates ERC4626 invariant:
```
previewX(...) == actual X(...)
```

---

### Impact

- Users receive incorrect shares
- Integrations break (Yearn, routers)
- Arbitrage opportunities

---

### Mitigation

Ensure consistency:

- Apply fees inside `convertToShares`, OR
- Ensure preview and execution logic match exactly

---

## H-03: Fee-on-Transfer Bug

### Location
```
asset.transferFrom(...)
```

### Description

Vault assumes full transfer amount is received.

For deflationary tokens:
```
sent = 100
received = 98
```

But shares are minted using 100.

---

### Impact

- Vault becomes undercollateralized
- Attackers can drain value

---

### Mitigation

Use balance delta accounting:

```solidity
uint256 before = asset.balanceOf(address(this));
asset.transferFrom(msg.sender, address(this), assets);
uint256 received = asset.balanceOf(address(this)) - before;
```

---

## Final Notes

These issues are not theoretical — they have appeared in real-world protocols.

Understanding them is essential for:
- Secure vault design
- Smart contract auditing
- DeFi protocol development

---
