// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract PuzzleAchievement is ERC721URIStorage, Ownable {
    uint256 public tokenCounter;

    constructor(address initialOwner)
        ERC721("OnePuzzleADay", "OPAD")
        Ownable(initialOwner)
    {
        tokenCounter = 0;
    }

    function mintAchievement(
        address to,
        string memory tokenURI
    )
        public
        onlyOwner
        returns (uint256)
    {
        uint256 tokenId = tokenCounter;

        _safeMint(to, tokenId);
        _setTokenURI(tokenId, tokenURI);

        tokenCounter++;
        return tokenId;
    }
}
