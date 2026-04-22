# ERC4626 Security Playground

### 1. Inflation Attack (First Depositor Attack)
- Manipulates share price in empty vaults
- Victim receives ~0 shares

### 2. Fee Accounting Mismatch
- `previewDeposit()` ≠ `deposit()`
- Breaks ERC4626 invariants
- Causes integration failures

### 3. Fee-on-Transfer Bug
- Vault assumes full token transfer
- Leads to undercollateralization

---

## Structure

```
src/
  vulnerable/
  fixed/
  mocks/

test/
  InflationAttack.t.sol
  FeeMismatch.t.sol
  FeeOnTransfer.t.sol
```

---

## 🧪 How to Run

```bash
forge test -vv
```

---

## Goal of This Repo

Most ERC4626 tutorials explain *how it works*.

This repo explains:
> how it **breaks in production** — and how to fix it.

---

## Disclaimer

This code is for **educational purposes only**.
Do NOT use vulnerable contracts in production.

---

# Author

Yaghoub Adelzadeh
Blockchain Engineer

GitHub
[https://github.com/dappteacher](https://github.com/dappteacher)

---