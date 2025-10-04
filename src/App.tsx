import { useState, useEffect } from 'react'
import { ChatMessage, AI_MODELS } from './types/models'
import { APIClient } from './lib/apiClient'
import './App.css'

function App() {
  const [messages, setMessages] = useState<ChatMessage[]>([])
  const [input, setInput] = useState('')
  const [selectedModel, setSelectedModel] = useState('gemini-2.5-flash')
  const [loading, setLoading] = useState(false)
  const [apiClient, setApiClient] = useState<APIClient | null>(null)

  useEffect(() => {
    // 初始化 API 客户端
    const settings = logseq.settings
    const client = new APIClient(
      settings?.geminiApiKey || '',
      settings?.openaiApiKey || '',
      settings?.openrouterApiKey || ''
    )
    setApiClient(client)
    setSelectedModel(settings?.defaultModel || 'gemini-2.5-flash')
  }, [])

  const sendMessage = async () => {
    if (!input.trim() || !apiClient || loading) return

    const userMessage: ChatMessage = {
      role: 'user',
      content: input,
      timestamp: Date.now()
    }

    setMessages(prev => [...prev, userMessage])
    setInput('')
    setLoading(true)

    try {
      const response = await apiClient.chat(
        [...messages, userMessage],
        selectedModel,
        logseq.settings?.temperature || 0.7,
        logseq.settings?.maxTokens || 2000
      )

      const assistantMessage: ChatMessage = {
        role: 'assistant',
        content: response,
        timestamp: Date.now()
      }

      setMessages(prev => [...prev, assistantMessage])
    } catch (error) {
      console.error('Chat error:', error)
      logseq.UI.showMsg('发送失败，请检查 API Key 配置', 'error')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="mind-pilot-container">
      <div className="header">
        <h2>🚀 Mind Pilot</h2>
        <select
          value={selectedModel}
          onChange={(e) => setSelectedModel(e.target.value)}
          className="model-selector"
        >
          {AI_MODELS.map(model => (
            <option key={model.id} value={model.id}>
              {model.name}
            </option>
          ))}
        </select>
        <button
          onClick={() => logseq.hideMainUI()}
          className="close-btn"
        >
          ✕
        </button>
      </div>

      <div className="messages">
        {messages.map((msg, idx) => (
          <div key={idx} className={`message message-${msg.role}`}>
            <div className="message-content">{msg.content}</div>
          </div>
        ))}
        {loading && (
          <div className="message message-assistant">
            <div className="message-content">思考中...</div>
          </div>
        )}
      </div>

      <div className="input-area">
        <input
          type="text"
          value={input}
          onChange={(e) => setInput(e.target.value)}
          onKeyPress={(e) => e.key === 'Enter' && sendMessage()}
          placeholder="输入消息..."
          disabled={loading}
        />
        <button onClick={sendMessage} disabled={loading || !input.trim()}>
          发送
        </button>
      </div>
    </div>
  )
}

export default App
