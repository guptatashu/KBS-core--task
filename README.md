#Personal Savings Bank (Smart Contract)

## Ownership logic
-The owner is set in the constructor using 'msg.sender', which assigns ownership to the address that deployed it
-Only the owner can access sensitive function like getBalance() and withdraw().
Security is enforced using 'require()' statements.