// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import "../lib/TensorLib.sol";

// @dev The OGPreprocessing contract's address.
address constant OG_PREPROCESSING_ADDRESS = 0x00000000000000000000000000000000000000f6;

// Instance of the Data Preprocessing Precompile contract
OGPreprocessing constant OG_PREPROCESSING_CONTRACT = OGPreprocessing(OG_PREPROCESSING_ADDRESS);

interface OGPreprocessing {
    function min(TensorLib.Number[] calldata data) external returns (TensorLib.Number memory);
    function max(TensorLib.Number[] calldata data) external returns (TensorLib.Number memory);
    
    function mean(TensorLib.Number[] calldata data) external returns (TensorLib.Number memory);
    function stdDev(TensorLib.Number[] calldata data) external returns (TensorLib.Number memory);
    function variance(TensorLib.Number[] calldata data) external returns (TensorLib.Number memory);
    function median(TensorLib.Number[] calldata data) external returns (TensorLib.Number memory);

    function standardize(TensorLib.Number[] calldata data) external returns (TensorLib.Number[] memory);
    function normalize(TensorLib.Number[] calldata data) external returns (TensorLib.Number[] memory);
    function correlation(
        TensorLib.Number[] calldata dataX,
        TensorLib.Number[] calldata dataY
    ) external returns (TensorLib.Number memory);
}
