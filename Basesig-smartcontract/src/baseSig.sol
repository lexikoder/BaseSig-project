// SPDX-License-Identifier: GPL-2.0-or-later
pragma solidity 0.8.22;

import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
import "@openzeppelin/contracts/utils/cryptography/EIP712.sol";




contract  vault is Ownable,EIP712 {
    bytes32 private constant PERMIT_TYPEHASH = keccak256("Permit(address owner,string emailhash,string contractId,string docshash,uint256 deadline)");
    struct ContractDetails {
        string docshash;
        address[] signers;
    }
  
    mapping(string => address[]) public emailToAddresses;
    mapping(string => ContractDetails) public documenthashToContractDetails;
    error ERC2612ExpiredSignature(uint256 deadline);
    error ERC2612InvalidSigner(address signer, address owner);
    address public admin;
    mapping (uint8=>bool) sig_v;
    mapping (bytes32=>bool) sig_r;
    mapping (bytes32=>bool) sig_s;
    address public signer;
   
   constructor(address owner,string memory name)Ownable(owner)EIP712(name, "1"){
     
        admin = owner;  
    }

   function _registerEmailAndAddress(string memory _emailhash,address add) internal {
         emailToAddresses[_emailhash].push(add);  
    }

//    function registerEmailAndAddress(string memory _emailhash) public {
//          _registerEmailAndAddress(string memory _emailhash,msg.sender); 
//     }
   function checkEmailToAddresses(string memory _emailhash) public {
         emailToAddresses[_emailhash];  
    }


    function signOnchain(string memory _emailhash,string memory _contractId,string memory _docshash,uint256 deadline, uint8 v, bytes32 r, bytes32 s) public {
    
    _permit(_emailhash,_contractId,_docshash, deadline,v,r, s);
    _registerEmailAndAddress(_emailhash,msg.sender);
    ContractDetails storage details = documenthashToContractDetails[_contractId];
    details.docshash = _docshash;
    details.signers.push(msg.sender);  
    }
    
    function DOMAIN_SEPARATOR() external view virtual returns (bytes32) {
        return _domainSeparatorV4();
    }

    function _permit(
        string memory _emailhash,
        string memory _contractId,
        string memory _docshash,
        uint256 deadline,
        uint8 v,
        bytes32 r,
        bytes32 s
    ) internal {
       /// used to prevent signature replay to avoid signature been used more once
        require(sig_v[v]==false || sig_r[r] == false || sig_s[s]==false,"sig used");
        if (block.timestamp > deadline) {
            revert ERC2612ExpiredSignature(deadline);
        }
        bytes32 structHash = keccak256(abi.encode(PERMIT_TYPEHASH, admin,_emailhash, _contractId, _docshash, deadline)); 
        bytes32 hash = _hashTypedDataV4(structHash);

        address _signer = ECDSA.recover(hash, v, r, s);
        signer = _signer;
        // if (signer != admin) {
        //     revert ERC2612InvalidSigner(signer, admin);
        // }
        sig_v[v]=true;
        sig_r[r]=true;
        sig_s[s]=true;    
    }

    function getChainId() public view returns (uint256) {
        return block.chainid; // easy and preferred
    }

}

