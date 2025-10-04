import { ChatMessage, AI_MODELS } from '../types/models'

export class APIClient {
  private geminiApiKey: string
  private openaiApiKey: string
  private openrouterApiKey: string

  constructor(
    geminiApiKey: string,
    openaiApiKey: string,
    openrouterApiKey: string
  ) {
    this.geminiApiKey = geminiApiKey
    this.openaiApiKey = openaiApiKey
    this.openrouterApiKey = openrouterApiKey
  }

  async chat(
    messages: ChatMessage[],
    modelId: string,
    temperature: number = 0.7,
    maxTokens: number = 2000
  ): Promise<string> {
    const model = AI_MODELS.find(m => m.id === modelId)
    if (!model) throw new Error(`Model ${modelId} not found`)

    switch (model.provider) {
      case 'gemini':
        return this.chatGemini(messages, modelId, temperature, maxTokens)
      case 'openai':
        return this.chatOpenAI(messages, modelId, temperature, maxTokens)
      case 'openrouter':
        return this.chatOpenRouter(messages, modelId, temperature, maxTokens)
      default:
        throw new Error(`Unknown provider: ${model.provider}`)
    }
  }

  private async chatGemini(
    messages: ChatMessage[],
    modelId: string,
    temperature: number,
    maxTokens: number
  ): Promise<string> {
    const url = `https://generativelanguage.googleapis.com/v1beta/models/${modelId}:generateContent?key=${this.geminiApiKey}`
    
    const contents = messages.map(msg => ({
      role: msg.role === 'assistant' ? 'model' : 'user',
      parts: [{ text: msg.content }]
    }))

    const response = await fetch(url, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        contents,
        generationConfig: {
          temperature,
          maxOutputTokens: maxTokens
        }
      })
    })

    if (!response.ok) {
      throw new Error(`Gemini API error: ${response.statusText}`)
    }

    const data = await response.json()
    return data.candidates[0].content.parts[0].text
  }

  private async chatOpenAI(
    messages: ChatMessage[],
    modelId: string,
    temperature: number,
    maxTokens: number
  ): Promise<string> {
    const response = await fetch('https://api.openai.com/v1/chat/completions', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${this.openaiApiKey}`
      },
      body: JSON.stringify({
        model: modelId,
        messages: messages.map(msg => ({
          role: msg.role,
          content: msg.content
        })),
        temperature,
        max_tokens: maxTokens
      })
    })

    if (!response.ok) {
      throw new Error(`OpenAI API error: ${response.statusText}`)
    }

    const data = await response.json()
    return data.choices[0].message.content
  }

  private async chatOpenRouter(
    messages: ChatMessage[],
    modelId: string,
    temperature: number,
    maxTokens: number
  ): Promise<string> {
    const response = await fetch('https://openrouter.ai/api/v1/chat/completions', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${this.openrouterApiKey}`,
        'HTTP-Referer': 'https://github.com/flysky1288/logseq-plugin-mind-pilot',
        'X-Title': 'Mind Pilot'
      },
      body: JSON.stringify({
        model: modelId,
        messages: messages.map(msg => ({
          role: msg.role,
          content: msg.content
        })),
        temperature,
        max_tokens: maxTokens
      })
    })

    if (!response.ok) {
      throw new Error(`OpenRouter API error: ${response.statusText}`)
    }

    const data = await response.json()
    return data.choices[0].message.content
  }
}
