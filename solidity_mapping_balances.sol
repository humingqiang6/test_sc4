// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BalanceManager {
    // Mapping para almacenar los balances de las direcciones
    mapping(address => uint256) public balances;

    // Función para agregar saldo a una dirección
    function addBalance(address _address, uint256 _amount) external {
        balances[_address] += _amount;
    }

    // Función para reducir saldo de una dirección
    function subtractBalance(address _address, uint256 _amount) external {
        require(balances[_address] >= _amount, "Saldo insuficiente");
        balances[_address] -= _amount;
    }

    // Función para consultar el saldo de una dirección
    function getBalance(address _address) external view returns (uint256) {
        return balances[_address];
    }
}
