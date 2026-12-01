import 'package:flutter_getx_starter_template/domain/entitys/slm_model_entity.dart';

class ModelCatalog {
  ModelCatalog._();

  static const List<SlmModelEntity> models = [
    SlmModelEntity(
      id: 'smollm2-135m',
      name: 'SmolLM2 135M',
      family: 'SmolLM2',
      parameters: '135M',
      fileName: 'SmolLM2-135M-Instruct-Q4_K_M.gguf',
      url: 'https://huggingface.co/bartowski/SmolLM2-135M-Instruct-GGUF/resolve/main/SmolLM2-135M-Instruct-Q4_K_M.gguf',
      sizeBytes: 105454432,
      summary: 'The smallest model here. It loads almost instantly and runs on nearly any phone, which makes it ideal for quick tests, simple rewrites and short answers. Expect basic reasoning and the occasional slip on harder questions.',
    ),
    SlmModelEntity(
      id: 'smollm2-360m',
      name: 'SmolLM2 360M',
      family: 'SmolLM2',
      parameters: '360M',
      fileName: 'SmolLM2-360M-Instruct-Q4_K_M.gguf',
      url: 'https://huggingface.co/bartowski/SmolLM2-360M-Instruct-GGUF/resolve/main/SmolLM2-360M-Instruct-Q4_K_M.gguf',
      sizeBytes: 270590880,
      summary: 'A good everyday starter from Hugging Face\'s SmolLM2 family. It handles short summaries, simple Q&A and casual chat well while staying light on memory and battery.',
    ),
    SlmModelEntity(
      id: 'qwen3-0.6b',
      name: 'Qwen3 0.6B',
      family: 'Qwen3',
      parameters: '0.6B',
      fileName: 'Qwen3-0.6B-Q4_K_M.gguf',
      url: 'https://huggingface.co/unsloth/Qwen3-0.6B-GGUF/resolve/main/Qwen3-0.6B-Q4_K_M.gguf',
      sizeBytes: 396705472,
      summary: 'Alibaba\'s compact Qwen3 model. Despite its size it follows instructions closely, copes with several languages and is noticeably stronger at logic and simple code than other models of its size.',
    ),
    SlmModelEntity(
      id: 'gemma3-1b',
      name: 'Gemma 3 1B',
      family: 'Gemma 3',
      parameters: '1B',
      fileName: 'gemma-3-1b-it-Q4_K_M.gguf',
      url: 'https://huggingface.co/ggml-org/gemma-3-1b-it-GGUF/resolve/main/gemma-3-1b-it-Q4_K_M.gguf',
      sizeBytes: 806058240,
      summary: 'Google\'s lightweight Gemma 3. It writes fluent, well-structured text and is a strong pick for explanations, drafting and general conversation when you can spare about 1 GB.',
    ),
    SlmModelEntity(
      id: 'smollm2-1.7b',
      name: 'SmolLM2 1.7B',
      family: 'SmolLM2',
      parameters: '1.7B',
      fileName: 'SmolLM2-1.7B-Instruct-Q4_K_M.gguf',
      url: 'https://huggingface.co/bartowski/SmolLM2-1.7B-Instruct-GGUF/resolve/main/SmolLM2-1.7B-Instruct-Q4_K_M.gguf',
      sizeBytes: 1055609824,
      summary: 'The largest SmolLM2. It gives more detailed and accurate answers than its smaller siblings and handles longer, multi-step requests, at the cost of slower replies and more memory.',
    ),
    SlmModelEntity(
      id: 'qwen3-1.7b',
      name: 'Qwen3 1.7B',
      family: 'Qwen3',
      parameters: '1.7B',
      fileName: 'Qwen3-1.7B-Q4_K_M.gguf',
      url: 'https://huggingface.co/unsloth/Qwen3-1.7B-GGUF/resolve/main/Qwen3-1.7B-Q4_K_M.gguf',
      sizeBytes: 1107409472,
      summary: 'The most capable model in this app. It has the best reasoning, coding help and instruction following of the set, and suits harder questions on phones with plenty of free memory.',
    ),
  ];

  static SlmModelEntity? byId(String? id) {
    for (final model in models) {
      if (model.id == id) {
        return model;
      }
    }
    return null;
  }
}
