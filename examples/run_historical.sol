// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import "../src/interfaces/OGHistorical.sol";
import "../lib/TensorLib.sol";

contract HistoricalInference {

    // Query Historical Candles
    function queryHistoricalCandles(
        string memory base,
        string memory quote,
        uint32 totalCandles,
        uint32 candleDurationInMins,
        CandleOrder order,
        CandleType[] memory candleTypes
    ) external returns (TensorLib.Number[] memory) {
        HistoricalInputQuery memory input = HistoricalInputQuery({
            base: base,
            quote: quote,
            total_candles: totalCandles,
            candle_duration_in_mins: candleDurationInMins,
            order: order,
            candle_types: candleTypes
        });

        return OG_HISTORICAL_CONTRACT.queryHistoricalCandles(input);
    }

    // Run Inference on Price Feed
    function runInferenceOnPriceFeed(
        string memory modelId,
        string memory inputName,
        string memory base,
        string memory quote,
        uint32 totalCandles,
        uint32 candleDurationInMins,
        CandleOrder order,
        CandleType[] memory candleTypes
    ) external returns (ModelOutput memory) {
        HistoricalInputQuery memory input = HistoricalInputQuery({
            base: base,
            quote: quote,
            total_candles: totalCandles,
            candle_duration_in_mins: candleDurationInMins,
            order: order,
            candle_types: candleTypes
        });

        return OG_HISTORICAL_CONTRACT.runInferenceOnPriceFeed(modelId, inputName, input);
    }
} 