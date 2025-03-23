// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import "./OGInference.sol";
import "../lib/TensorLib.sol";

/// @dev The OGHistorical contract's address.
address constant OG_HISTORICAL_ADDRESS = 0x00000000000000000000000000000000000000F5;

/// @dev The OGInference contract's instance.
OGHistorical constant OG_HISTORICAL_CONTRACT = OGHistorical(OG_HISTORICAL_ADDRESS);

enum CandleOrder {
    Ascending,
    Descending
}

enum CandleType {
    High,
    Low,
    Open,
    Close,
    Volume
}

struct HistoricalInputQuery {
    string base;
    string quote;
    uint32 total_candles;
    uint32 candle_duration_in_mins; // in minutes, 1 is 1 minute, 60 is 1 hour
    CandleOrder order;
    CandleType[] candle_types;
}

////////////////////////
// Historical Contract
////////////////////////

interface OGHistorical {
    event HistoricalInferenceEvent(string inferenceID ,string modelID,string base, string quote);
    function queryHistoricalCandles(HistoricalInputQuery memory input) external returns (TensorLib.Number[] memory);
    function runInferenceOnPriceFeed(string memory model_id, string memory input_name, HistoricalInputQuery memory input) external returns (ModelOutput memory);
}