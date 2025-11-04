#  Basesig

**Protect your Business Contract Agreements Onchain**

Basesig is a blockchain-powered platform that brings **trust, transparency, and liquidity** to business agreements.  
By storing every contract, signature, and update on the **Base blockchain**, Basesig ensures that your contracts remain **tamper-proof, verifiable, and permanently accessible**.

---

## 🌐 Overview

Basesig revolutionizes how businesses manage and finance their agreements by combining **digital signatures**, **onchain storage**, and **instant financing**.  
Each document version is immutable, timestamped, and transparently recorded — enabling all parties to independently verify authenticity.

### ✳️ Key Features

- **Onchain Contract Integrity**  
  Every agreement, signature, and amendment is securely stored on the Base blockchain, ensuring authenticity and preventing tampering.

- **Verifiable Timestamps**  
  Each document version is permanently recorded with a verifiable timestamp for auditability and transparency.

- **Faster, Transparent Payments**  
  Approved contracts and purchase orders become fundable assets.  
  Basesig allows suppliers and vendors to **access instant liquidity** once terms are approved — reducing delays and improving cash flow.

- **Document Traceability**  
  Every update and version can be traced, so businesses always have a clear record of what was agreed upon and when.

---

## ⚙️ Smart Contract

**Network:** Base Sepolia  
**Contract Address:** [`0xaa4ff9b3b0659dd0d96d40026805bf54ff7b84ff`](https://sepolia.basescan.org/address/0xaa4ff9b3b0659dd0d96d40026805bf54ff7b84ff)

---

## 📜 Core Smart Contract Functions

| Function | Description |
|-----------|--------------|
| `signOnchain()` | All parties involved use this to sign a contract onchain using the document hash. |
| `documenthashToContractDetails()` | Retrieve contract details, history, and timestamps. |
| `emailToAddresses()` | Get the email associated with a user's onchain address. |

---

## 🖥️ Backend Routes

### 🔓 Public Routes

| Endpoint | Description |
|-----------|--------------|
| `/register` | Register as a new user on Basesig. |
| `/login` | Login to Basesig. |

### 🔐 Protected Routes

| Endpoint | Description |
|-----------|--------------|
| `/uploaddoc` | Upload already signed document onchain. |
| `/signcontract` | Store details of a signed contract onchain. |
| `/applyforearlypayment` | Use verified agreements to apply for instant liquidity. |
| `/contractfinancing` | Finance verified agreements to earn interest. |
| `/makepayment` | Make payment refunds to users who financed contracts in advance. |
| `/getalldocs` | Get all contract documents uploaded onchain. |
| `/getallactivities` | Get all onchain activities. |
| `/getallrecipientstatuspending` | Get all contracts awaiting onchain signatures. |
| `/getallcompletedusercontract` | Get all completed contracts signed onchain. |
| `/getallcompletedusercontractforfinancing` | Get all available contracts for funding. |
| `/getcontractdetails/:contractid` | Get detailed information for a specific contract. |

---

## 🧩 Architecture

Basesig integrates **document verification**, **signature management**, and **DeFi-based financing** in one platform:

1. **Upload Signed Document** — Documents are hashed and stored immutably.  
2. **Blockchain Recording** — Hashes and metadata are recorded onchain.  
3. **Financing Layer** — Approved contracts can be tokenized for instant liquidity access.

---

## 🚀 Future Integrations

- Upload unsigned documents and enable in-platform signing.  
- Decentralized identity (DID) verification for signers.  
- Automated escrow and payment release mechanisms.  
- Integration with Base ecosystem dApps for financing and reputation scoring.

---

### 💡 _"Trust is good. Onchain proof is better."_
