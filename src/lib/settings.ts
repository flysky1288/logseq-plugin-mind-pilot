import { SettingSchemaDesc } from '@logseq/libs/dist/LSPlugin'

export const settingsSchema: SettingSchemaDesc[] = [
  {
    key: 'geminiApiKey',
    type: 'string',
    title: 'Gemini API Key',
    description: '从 Google AI Studio 获取 API Key',
    default: ''
  },
  {
    key: 'openaiApiKey',
    type: 'string',
    title: 'OpenAI API Key',
    description: '从 OpenAI 平台获取 API Key',
    default: ''
  },
  {
    key: 'openrouterApiKey',
    type: 'string',
    title: 'OpenRouter API Key',
    description: '从 OpenRouter 获取 API Key（可选）',
    default: ''
  },
  {
    key: 'defaultModel',
    type: 'enum',
    title: '默认模型',
    description: '选择默认使用的 AI 模型',
    enumChoices: [
      'gemini-2.5-flash',
      'gemini-2.5-pro',
      'gpt-4.1',
      'gpt-4o',
      'gpt-4-turbo'
    ],
    default: 'gemini-2.5-flash'
  },
  {
    key: 'temperature',
    type: 'number',
    title: '温度（Temperature）',
    description: '控制回复的随机性，0-1之间',
    default: 0.7
  },
  {
    key: 'maxTokens',
    type: 'number',
    title: '最大 Token 数',
    description: '单次回复的最大长度',
    default: 2000
  },
  {
    key: 'language',
    type: 'enum',
    title: '界面语言',
    description: '选择界面显示语言',
    enumChoices: ['中文', 'English'],
    default: '中文'
  }
]
