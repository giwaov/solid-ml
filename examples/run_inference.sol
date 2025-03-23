// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import "../src/interfaces/OGInference.sol";

contract RunInference {
    event LLMCompletion(string answer);
    event LLMChat(string answer);

    string public resultString;
    TensorLib.Number public resultNumber;

    function runZK() public {
        string memory modelId = "QmbbzDwqSxZSgkz1EbsNHp2mb67rYeUYHYWJ4wECE24S7A";

        ModelInput memory modelInput = ModelInput(
            new TensorLib.MultiDimensionalNumberTensor[](1),
            new TensorLib.StringTensor[](0));

        TensorLib.Number[] memory numbers = new TensorLib.Number[](2);
        numbers[0] = TensorLib.Number(7286679744720459, 17); // 0.07286679744720459
        numbers[1] = TensorLib.Number(4486280083656311, 16); // 0.4486280083656311
        modelInput.numbers[0] = TensorLib.numberTensor1D("input", numbers);

        ModelOutput memory output = OG_INFERENCE_CONTRACT.runModelInference(
            ModelInferenceRequest(ModelInferenceMode.ZK, modelId, modelInput));

        if (output.is_simulation_result == false) {
            resultNumber = output.numbers[0].values[0];
        } else {
            resultNumber = TensorLib.Number(0, 0);
        }
    }

    function runVanilla() public {
        ModelInput memory modelInput = ModelInput(
            new TensorLib.MultiDimensionalNumberTensor[](1),
            new TensorLib.StringTensor[](0));

        TensorLib.Number[] memory numbers = new TensorLib.Number[](2);
        numbers[0] = TensorLib.Number(7286679744720459, 17); // 0.07286679744720459
        numbers[1] = TensorLib.Number(4486280083656311, 16); // 0.4486280083656311

        modelInput.numbers[0] = TensorLib.numberTensor1D("input", numbers);

        ModelOutput memory output = OG_INFERENCE_CONTRACT.runModelInference(
            ModelInferenceRequest(
                ModelInferenceMode.VANILLA,
                "QmbbzDwqSxZSgkz1EbsNHp2mb67rYeUYHYWJ4wECE24S7A",
                modelInput
        ));

        if (output.is_simulation_result == false) {
            resultNumber = output.numbers[0].values[0];
        } else {
            resultNumber = TensorLib.Number(0, 0);
        }
    }

    function runLlm() public {
        string[] memory stopSequence = new string[](1);
        stopSequence[0] = "<end>";

        LLMCompletionResponse memory llmResult = OG_INFERENCE_CONTRACT.runLLMCompletion(
            LLMCompletionRequest(
                LLMInferenceMode.VANILLA,
                "meta-llama/Meta-Llama-3-8B-Instruct",
                "Hello ser, who are you?\n<start>",
                1000,
                stopSequence,
                0
        ));

        resultString = llmResult.answer;
    }

    function run() public {
        string[] memory stopSequence = new string[](1);
        stopSequence[0] = "<end>";

        ChatMessage[] memory messages = new ChatMessage[](1);
        messages[0] = ChatMessage("user", "who are you?", "", "", new ToolCall[](0));

        ToolDefinition[] memory tools = new ToolDefinition[](0); 

        LLMChatResponse memory response = OG_INFERENCE_CONTRACT.runLLMChat(
            LLMChatRequest(
                LLMInferenceMode.VANILLA,
                "mistralai/Mistral-7B-Instruct-v0.3",
                messages,
                tools,
                "auto",
                50,
                stopSequence,
                0
        ));

        emit LLMChat(response.message.content);
    }
}