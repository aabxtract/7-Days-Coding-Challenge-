// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title BulkTransfer
 * @dev Gas-optimized contract for sending ETH/BASE to multiple addresses
 */
contract BulkTransfer {
    event BulkTransferCompleted(address indexed sender, uint256 totalAmount, uint256 recipientCount);
    event TransferFailed(address indexed recipient, uint256 amount);

    /**
     * @dev Sends equal amounts to multiple recipients
     * @param recipients Array of recipient addresses
     */
    function disperseEqual(address[] calldata recipients) external payable {
        uint256 len = recipients.length;
        require(len > 0, "No recipients");
        
        uint256 amountPerRecipient = msg.value / len;
        require(amountPerRecipient > 0, "Amount too small");

        for (uint256 i = 0; i < len;) {
            _transfer(recipients[i], amountPerRecipient);
            unchecked { ++i; }
        }

        emit BulkTransferCompleted(msg.sender, msg.value, len);
    }

    /**
     * @dev Sends different amounts to multiple recipients
     * @param recipients Array of recipient addresses
     * @param amounts Array of amounts (in wei) for each recipient
     */
    function disperseUnequal(address[] calldata recipients, uint256[] calldata amounts) external payable {
        uint256 len = recipients.length;
        require(len > 0 && len == amounts.length, "Invalid input");

        uint256 total = 0;
        for (uint256 i = 0; i < len;) {
            total += amounts[i];
            unchecked { ++i; }
        }
        require(msg.value >= total, "Insufficient funds");

        for (uint256 i = 0; i < len;) {
            _transfer(recipients[i], amounts[i]);
            unchecked { ++i; }
        }

        // Refund excess
        uint256 excess = msg.value - total;
        if (excess > 0) {
            _transfer(msg.sender, excess);
        }

        emit BulkTransferCompleted(msg.sender, total, len);
    }

    /**
     * @dev Internal transfer function with failure handling
     */
    function _transfer(address recipient, uint256 amount) private {
        (bool success, ) = recipient.call{value: amount}("");
        if (!success) {
            emit TransferFailed(recipient, amount);
        }
    }

    /**
     * @dev Allows contract owner to withdraw stuck funds (emergency)
     */
    function withdraw() external {
        payable(msg.sender).transfer(address(this).balance);
    }

    receive() external payable {}
}