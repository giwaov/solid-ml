// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import "../src/interfaces/OGPreprocessing.sol";

contract DataPreprocessing {
    // Min
    function getMin(TensorLib.Number[] calldata data) external returns (TensorLib.Number memory) {
        return OG_PREPROCESSING_CONTRACT.min(data);
    }

    // Max
    function getMax(TensorLib.Number[] calldata data) external returns (TensorLib.Number memory) {
        return OG_PREPROCESSING_CONTRACT.max(data);
    }

    // Mean
    function getMean(TensorLib.Number[] calldata data) external returns (TensorLib.Number memory) {
        return OG_PREPROCESSING_CONTRACT.mean(data);
    }

    // Standard Deviation
    function getStdDev(TensorLib.Number[] calldata data) external returns (TensorLib.Number memory) {
        return OG_PREPROCESSING_CONTRACT.stdDev(data);
    }

    // Variance
    function getVariance(TensorLib.Number[] calldata data) external returns (TensorLib.Number memory) {
        return OG_PREPROCESSING_CONTRACT.variance(data);
    }

    // Median
    function getMedian(TensorLib.Number[] calldata data) external returns (TensorLib.Number memory) {
        return OG_PREPROCESSING_CONTRACT.median(data);
    }

    // Standardize
    function standardizeData(TensorLib.Number[] calldata data) external returns (TensorLib.Number[] memory) {
        return OG_PREPROCESSING_CONTRACT.standardize(data);
    }

    // Normalize
    function normalizeData(TensorLib.Number[] calldata data) external returns (TensorLib.Number[] memory) {
        return OG_PREPROCESSING_CONTRACT.normalize(data);
    }

    // Correlation
    function getCorrelation(TensorLib.Number[] calldata dataX, TensorLib.Number[] calldata dataY) external returns (TensorLib.Number memory) {
        return OG_PREPROCESSING_CONTRACT.correlation(dataX, dataY);
    }
} 