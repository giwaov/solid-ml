// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import "../lib/TensorLib.sol";

/// @dev The OGInfernece contract's address.
address constant OG_INFERENCE_ADDRESS = 0x00000000000000000000000000000000000000F4;

/// @dev The OGInference contract's instance.
OGInference constant OG_INFERENCE_CONTRACT = OGInference(OG_INFERENCE_ADDRESS);

///////////
// LLM
///////////

enum LLMInferenceMode { VANILLA, TEE }

struct LLMCompletionRequest {
    LLMInferenceMode mode;
    string modelCID;
    string prompt;
    uint32 max_tokens;
    string[] stop_sequence;
    uint32 temperature; // 0-100
}

struct LLMCompletionResponse {
    string answer;
}

struct ToolDefinition {
    string description;
    string name;
    string parameters; // This must be a JSON 
}

struct LLMChatRequest {
    LLMInferenceMode mode;
    string modelCID;
    ChatMessage[] messages;
    ToolDefinition[] tools; 
    string tool_choice;
    uint32 max_tokens;
    string[] stop_sequence;
    uint32 temperature; // 0-100
}

struct LLMChatResponse {
    string finish_reason;
    ChatMessage message;
}

struct ChatMessage {
  string role;
  string content;
  string name;
  string tool_call_id; // only used for tool response
  ToolCall[] tool_calls;
}

struct ToolCall {
  string id;
  string name;
  string arguments; // formatted as json
}

///////////////
// ML Models
///////////////

enum ModelInferenceMode { VANILLA, ZK, TEE }

/**
 * Model inference request.
 */
struct ModelInferenceRequest {
    ModelInferenceMode mode;
    string modelCID;
    ModelInput input;
}

/**
 * Model input, made up of various tensors of either numbers or strings.
 */
struct ModelInput {
    TensorLib.MultiDimensionalNumberTensor[] numbers;
    TensorLib.StringTensor[] strings;
}

/**
 * Model output, made up of tensors of either numbers or strings, ordered
 * as defined by the model. 
 *
 * For example, if a model's output is: [number_tensor_1, string_tensor_1, number_tensor_2],
 * you could access them like this:
 * number_tensor_1 = output.numbers[0];
 * string_tensor_1 = output.strings[0];
 * number_tensor_2 = output.numbers[1];
 */
struct ModelOutput {
    TensorLib.MultiDimensionalNumberTensor[] numbers;
    TensorLib.StringTensor[] strings;
    TensorLib.JsonScalar[] jsons;
    bool is_simulation_result;
}

////////////////////////
// Inference Contract
////////////////////////

interface OGInference {
    event ModelInferenceEvent(string inferenceID, ModelInferenceRequest request, ModelOutput response);
    event LLMCompletionEvent(string inferenceID, LLMCompletionRequest request, LLMCompletionResponse response);
    event LLMChat(string inferenceID, LLMChatRequest request, LLMChatResponse response);

    function runModelInference(ModelInferenceRequest memory request) external returns (ModelOutput memory);
    function runLLMCompletion(LLMCompletionRequest memory request) external returns (LLMCompletionResponse memory);
    function runLLMChat(LLMChatRequest memory request) external returns (LLMChatResponse memory);
}
