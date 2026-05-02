pragma solidity 0.4.23;

/**
 * @title Multiownable
 * @dev Allows multiple owners to control the contract. Owners can add/remove other owners.
 */
contract Multiownable {
    mapping(address => bool) public isOwner;
    address[] public owners;

    event OwnerAdded(address indexed newOwner);
    event OwnerRemoved(address indexed removedOwner);

    modifier onlyManyOwners() {
        require(isOwner[msg.sender], "Caller is not an owner");
        _;
    }

    constructor() public {
        isOwner[msg.sender] = true;
        owners.push(msg.sender);
    }

    function addOwner(address _newOwner) external onlyManyOwners {
        require(_newOwner != address(0), "Invalid address");
        require(!isOwner[_newOwner], "Already an owner");
        isOwner[_newOwner] = true;
        owners.push(_newOwner);
        emit OwnerAdded(_newOwner);
    }

    function removeOwner(address _owner) external onlyManyOwners {
        require(_owner != address(0), "Invalid address");
        require(isOwner[_owner], "Not an owner");
        require(owners.length > 1, "At least one owner required");
        isOwner[_owner] = false;
        // Remove from owners array
        for (uint i = 0; i < owners.length; i++) {
            if (owners[i] == _owner) {
                owners[i] = owners[owners.length - 1];
                owners.length--;
                break;
            }
        }
        emit OwnerRemoved(_owner);
    }

    function getOwners() external view returns (address[]) {
        return owners;
    }
}
