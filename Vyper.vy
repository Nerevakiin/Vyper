# @version ^0.3.9

# --- Token Settings ---
name: public(String[64])
symbol: public(String[32])
decimals: public(uint256)
total_supply: public(uint256)

# --- Storage ---
balances: HashMap[address, uint256]
allowances: HashMap[address, HashMap[address, uint256]]

# --- Events ---
event Transfer:
    sender: indexed(address)
    receiver: indexed(address)
    value: uint256

event Approval:
    owner: indexed(address)
    spender: indexed(address)
    value: uint256

# --- Constructor ---
@external
def __init__():
    self.name = "MyToken"
    self.symbol = "MTK"
    self.decimals = 18
    self.total_supply = 1_000_000 * 10 ** self.decimals  # 1 million tokens
    self.balances[msg.sender] = self.total_supply
    log Transfer(ZERO_ADDRESS, msg.sender, self.total_supply)

# --- View Functions ---
@view
@external
def balanceOf(owner: address) -> uint256:
    return self.balances[owner]

@view
@external
def allowance(owner: address, spender: address) -> uint256:
    return self.allowances[owner][spender]

# --- Transfer Functions ---
@external
def transfer(receiver: address, amount: uint256) -> bool:
    assert self.balances[msg.sender] >= amount, "Insufficient balance"
    self.balances[msg.sender] -= amount
    self.balances[receiver] += amount
    log Transfer(msg.sender, receiver, amount)
    return True

@external
def approve(spender: address, amount: uint256) -> bool:
    self.allowances[msg.sender][spender] = amount
    log Approval(msg.sender, spender, amount)
    return True

@external
def transferFrom(sender: address, receiver: address, amount: uint256) -> bool:
    assert self.balances[sender] >= amount, "Insufficient balance"
    assert self.allowances[sender][msg.sender] >= amount, "Allowance exceeded"
    self.allowances[sender][msg.sender] -= amount
    self.balances[sender] -= amount
    self.balances[receiver] += amount
    log Transfer(sender, receiver, amount)
    return True
