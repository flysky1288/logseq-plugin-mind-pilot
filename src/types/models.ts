export interface AIModel {
  id: string
  name: string
  provider: 'gemini' | 'openai' | 'openrouter'
  description: string
  maxTokens: number
  contextWindow: number
}

export const AI_MODELS: AIModel[] = [
  // Gemini Models
  {
    id: 'gemini-2.5-flash',
    name: 'Gemini 2.5 Flash',
    provider: 'gemini',
    description: '最新的 Gemini Flash 模型，速度快且经济实惠',
    maxTokens: 8192,
    contextWindow: 1000000
  },
  {
    id: 'gemini-2.5-pro',
    name: 'Gemini 2.5 Pro',
    provider: 'gemini',
    description: '最强大的 Gemini 模型，适合复杂任务',
    maxTokens: 8192,
    contextWindow: 2000000
  },
  
  // OpenAI Models
  {
    id: 'gpt-4.1',
    name: 'GPT-4.1',
    provider: 'openai',
    description: 'OpenAI 最新的 GPT-4.1 模型',
    maxTokens: 16384,
    contextWindow: 128000
  },
  {
    id: 'gpt-4o',
    name: 'GPT-4o',
    provider: 'openai',
    description: 'OpenAI 多模态模型',
    maxTokens: 16384,
    contextWindow: 128000
  },
  {
    id: 'gpt-4-turbo',
    name: 'GPT-4 Turbo',
    provider: 'openai',
    description: '更快的 GPT-4 版本',
    maxTokens: 4096,
    contextWindow: 128000
  }
]

export interface ChatMessage {
  role: 'user' | 'assistant' | 'system'
  content: string
  timestamp: number
}

export interface ChatSettings {
  model: string
  temperature: number
  maxTokens: number
  systemPrompt: string
}
