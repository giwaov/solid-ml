// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import "../src/interfaces/OGInference.sol";

contract RunInference {
    event InferenceResult(ModelOutput output);
    event LLMCompletionResult(LLMCompletionResponse response);
    event LLMChatResult(LLMChatResponse response);

    function runLLMCompletion(LLMCompletionRequest memory request) public returns (LLMCompletionResponse memory) {
        LLMCompletionResponse memory response = OG_INFERENCE_CONTRACT.runLLMCompletion(request);

        emit LLMCompletionResult(response);
        return response;
    }

    function runLLMChat(LLMChatRequest memory request) public returns (LLMChatResponse memory) {
        LLMChatResponse memory response = OG_INFERENCE_CONTRACT.runLLMChat(request);

        emit LLMChatResult(response);
        return response;
    }

    function runModelInference(
        string memory modelId, 
        ModelInferenceMode inferenceMode, 
        ModelInput memory modelInput) public returns (ModelOutput memory) {
        ModelOutput memory output = OG_INFERENCE_CONTRACT.runModelInference(
            ModelInferenceRequest(
            inferenceMode, modelId, modelInput));

        emit InferenceResult(output);
        return output;
    }
}