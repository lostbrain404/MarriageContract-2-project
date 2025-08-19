# HelloWorld Marriage Smart Contract

This is a simple smart contract to register a marriage on the blockchain transparently and flexibly using Solidity on Ethereum.

## Features

- Register husband, wife, and dowry.
- Wife can confirm the marriage.
- Marriage can be ended by either husband or wife.
- All stages (marriage, confirmation, ending) are recorded with blockchain events.

## State Variables

| Variable           | Type    | Description                                      |
|-------------------|---------|-------------------------------------------------|
| `husband`         | address | Ethereum address of the husband.               |
| `wife`            | address | Ethereum address of the wife.                  |
| `dowry`           | uint    | Dowry amount paid when registering the marriage. |
| `husbandConfirmed`| bool    | True if the husband confirmed the marriage.    |
| `wifeConfirmed`   | bool    | True if the wife confirmed the marriage.       |
| `married`         | bool    | Current marriage status (true = married).      |

## Events

- `MarriageCelebrated(address husband, address wife, uint dowry)` – triggered when the marriage is registered.  
- `MarriageConfirmed(address indexed husband, address indexed wife)` – triggered when the wife confirms the marriage.  
- `MarriageEnded(address indexed husband, address indexed wife)` – triggered when the marriage is ended.

## Functions

### `registerMarriage(address _wife) payable`

Registers the marriage and pays the dowry.  
- **Input:** Wife’s Ethereum address.  
- **Requirements:** `msg.value` must be greater than 0 (dowry).  
- **Effects:**  
  - Stores husband, wife, and dowry.  
  - Marks the husband as confirmed.  
  - Sets `married` to true.  
  - Emits `MarriageCelebrated` event.

### `confirmMarriage()`

Allows the wife to confirm the marriage.  
- **Input:** None.  
- **Restrictions:** Only callable by the wife (`msg.sender == wife`).  
- **Effects:**  
  - Marks the wife as confirmed.  
  - If both husband and wife have confirmed, `married` is officially true.  
  - Emits `MarriageConfirmed` event.

### `endMarriage()`

Ends the marriage.  
- **Input:** None.  
- **Restrictions:** Only callable by the husband or wife.  
- **Effects:**  
  - Sets `married` to false.  
  - Emits `MarriageEnded` event.

### `getDetails()`

Returns the current marriage details.  
- **Returns:** `(husband, wife, dowry, married)`

## Example Usage

```javascript
// Register the marriage
await contract.registerMarriage("0xWifeAddress", { value: ethers.utils.parseEther("1.0") });

// Wife confirms the marriage
await contract.confirmMarriage();

// End the marriage
await contract.endMarriage();

// Get marriage details
const details = await contract.getDetails();
console.log(details);
