// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol"; 

contract MyToken is ERC20, Ownable {
    constructor(address initialOwner, uint256 initialSupply)
        ERC20("XENOVA", "XEN")
        Ownable(initialOwner) // 设置合约所有者
    {
        // 仅所有者可以铸造初始代币（因为构造函数执行时，owner已设置）
        _mint(initialOwner, initialSupply * 10 ** decimals());
    }

    // 创建一个只有所有者可以调用的铸币函数
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}