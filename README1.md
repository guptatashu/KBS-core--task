<<<<<<< HEAD
#Simple Voting System (Smart Contract)

## Ownership logic
The 'admin' is set to be the deployer of the contract ('msg.sender') in the constructor.
Only admin can toggle the voting status.
=======
#Personal Savings Bank (Smart Contract)

## Ownership logic
-The owner is set in the constructor using 'msg.sender', which assigns ownership to the address that deployed it
-Only the owner can access sensitive function like getBalance() and withdraw().
Security is enforced using 'require()' statements.
>>>>>>> be6cca68f0ad2e855100dfa0cada1b40d08a76be
