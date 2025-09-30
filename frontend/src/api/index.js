/**
 * API服务统一入口
 * 导出所有API服务模块
 */

import { authAPI } from './auth.js'
import { userAPI } from './user.js'
import { articleAPI } from './article.js'

/**
 * 统一的API服务对象
 */
export const api = {
  auth: authAPI,
  user: userAPI,
  article: articleAPI
}

// 单独导出各个API服务
export { authAPI, userAPI, articleAPI }

// 默认导出
export default api
