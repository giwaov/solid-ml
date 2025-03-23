// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import "../src/interfaces/OGHistorical.sol";
import "../lib/TensorLib.sol";

contract HistoricalInference {
    function queryCandlesPrice(string memory _base, string memory _quote, uint32 _total_candles) public{
            CandleType[] memory candles = new CandleType[](4);
            candles[0]=CandleType.Open;
            candles[1]=CandleType.High;
            candles[2]=CandleType.Close;
            candles[3]=CandleType.Low;

            HistoricalInputQuery memory input = HistoricalInputQuery({
                base: _base,
                quote: _quote,
                total_candles: _total_candles,
                order: CandleOrder.Ascending, // Choose Ascending or descending timestamps for candles
                candle_types: candles
            });

            TensorLib.Number[] memory temp_results = OG_HISTORICAL_CONTRACT.queryHistoricalCandles(input);
            delete results;

            for(uint256 i =0 ; i < temp_results.length; i++){
                results.push(temp_results[i]);
            }
        }

        function getPrediction(string memory _base, string memory _quote, uint32 _total_candles) public{
            CandleType[] memory candles = new CandleType[](4);
            candles[0]=CandleType.Open;
            candles[1]=CandleType.High;
            candles[2]=CandleType.Close;
            candles[3]=CandleType.Low;

            HistoricalInputQuery memory input = HistoricalInputQuery({
                base: _base,
                quote: _quote,
                total_candles: _total_candles,
                order: CandleOrder.Ascending, // Choose Ascending or descending timestamps for candles
                candle_types: candles
            });

            // execute inference
            ModelOutput memory output = OG_HISTORICAL_CONTRACT.runHistoricalInference(
                "QmcLzTJ6yWF5wgW2CAkhNyJ5Tj2sb7YxkeXVVxo3WNW315",
                "open_high_low_close",
                input_query);

            // handle result
            if (output.is_simulation_result == false) {
                resultNumber = output.numbers[0].values[0];
            } else {
                resultNumber = TensorLib.Number(0, 0);
            }
        }
} 