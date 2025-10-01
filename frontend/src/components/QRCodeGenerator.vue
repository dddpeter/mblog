<template>
  <div class="qr-generator">
    <div class="qr-header">
      <h3><i class="fas fa-qrcode"></i> 个人信息二维码</h3>
    </div>
    
    <div class="qr-form">
      <div class="form-group">
        <label for="name">姓名 <span class="required">*</span></label>
        <input 
          type="text" 
          id="name"
          v-model="qrForm.name" 
          :class="{ 'error': errors.name }"
          placeholder="请输入真实姓名"
          @blur="validateName"
        />
        <span v-if="errors.name" class="error-message">{{ errors.name }}</span>
      </div>
      
      <div class="form-group">
        <label for="idCard">身份证号 <span class="required">*</span></label>
        <input 
          type="text" 
          id="idCard"
          v-model="qrForm.idCard" 
          :class="{ 'error': errors.idCard }"
          placeholder="请输入18位身份证号"
          @blur="validateIdCard"
          maxlength="18"
        />
        <span v-if="errors.idCard" class="error-message">{{ errors.idCard }}</span>
      </div>
      
      <div class="form-group">
        <label for="phone">手机号 <span class="required">*</span></label>
        <input 
          type="text" 
          id="phone"
          v-model="qrForm.phone" 
          :class="{ 'error': errors.phone }"
          placeholder="请输入11位手机号"
          @blur="validatePhone"
          maxlength="11"
        />
        <span v-if="errors.phone" class="error-message">{{ errors.phone }}</span>
      </div>
      
      <button 
        @click="generateQRCode" 
        class="generate-btn"
        :disabled="!isFormValid"
      >
        <i class="fas fa-magic"></i> 生成二维码
      </button>
    </div>
    
    <div class="qr-result">
      <h4>{{ qrCodeDataUrl ? '生成的二维码' : '二维码预览' }}</h4>
      <div class="qr-image-container">
        <div v-if="qrCodeDataUrl" class="qr-image-wrapper">
          <img :src="qrCodeDataUrl" alt="个人信息二维码" class="qr-image" />
          <div class="qr-actions">
            <button @click="downloadQRCode" class="download-btn">
              <i class="fas fa-download"></i> 下载
            </button>
            <button @click="clearQRCode" class="clear-btn">
              <i class="fas fa-trash"></i> 清除
            </button>
          </div>
        </div>
        <div v-else class="qr-placeholder">
          <div class="placeholder-icon">
            <i class="fas fa-qrcode"></i>
          </div>
          <p class="placeholder-text">填写信息并点击生成按钮</p>
          <p class="placeholder-subtext">生成您的个人信息二维码</p>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import QRCode from 'qrcode'

export default {
  name: 'QRCodeGenerator',
  data() {
    return {
      // 二维码表单数据
      qrForm: {
        name: '',
        idCard: '',
        phone: ''
      },
      
      // 表单验证错误
      errors: {
        name: '',
        idCard: '',
        phone: ''
      },
      
      // 二维码数据
      qrCodeDataUrl: ''
    }
  },
  computed: {
    // 检查表单是否有效
    isFormValid() {
      return this.qrForm.name.trim() && 
             this.qrForm.idCard.trim() && 
             this.qrForm.phone.trim() &&
             !this.errors.name &&
             !this.errors.idCard &&
             !this.errors.phone
    }
  },
  methods: {
    // 验证姓名
    validateName() {
      const name = this.qrForm.name.trim()
      if (!name) {
        this.errors.name = '请输入姓名'
        return false
      }
      if (name.length < 2) {
        this.errors.name = '姓名至少2个字符'
        return false
      }
      if (name.length > 10) {
        this.errors.name = '姓名不能超过10个字符'
        return false
      }
      if (!/^[\u4e00-\u9fa5a-zA-Z\s]+$/.test(name)) {
        this.errors.name = '姓名只能包含中文、英文和空格'
        return false
      }
      this.errors.name = ''
      return true
    },
    
    // 验证身份证号
    validateIdCard() {
      const idCard = this.qrForm.idCard.trim()
      if (!idCard) {
        this.errors.idCard = '请输入身份证号'
        return false
      }
      if (!/^\d{17}[\dXx]$/.test(idCard)) {
        this.errors.idCard = '请输入正确的18位身份证号'
        return false
      }
      // 简单的身份证校验码验证
      if (!this.validateIdCardChecksum(idCard)) {
        this.errors.idCard = '身份证号校验码错误'
        return false
      }
      this.errors.idCard = ''
      return true
    },
    
    // 验证手机号
    validatePhone() {
      const phone = this.qrForm.phone.trim()
      if (!phone) {
        this.errors.phone = '请输入手机号'
        return false
      }
      if (!/^1[3-9]\d{9}$/.test(phone)) {
        this.errors.phone = '请输入正确的11位手机号'
        return false
      }
      this.errors.phone = ''
      return true
    },
    
    // 身份证校验码验证
    validateIdCardChecksum(idCard) {
      const weights = [7, 9, 10, 5, 8, 4, 2, 1, 6, 3, 7, 9, 10, 5, 8, 4, 2]
      const checkCodes = ['1', '0', 'X', '9', '8', '7', '6', '5', '4', '3', '2']
      
      let sum = 0
      for (let i = 0; i < 17; i++) {
        sum += parseInt(idCard[i]) * weights[i]
      }
      
      const checkCode = checkCodes[sum % 11]
      return idCard[17].toUpperCase() === checkCode
    },
    
    // 生成二维码
    async generateQRCode() {
      if (!this.isFormValid) {
        return
      }
      
      try {
        // 构建个人信息数据
        const personalInfo = {
          name: this.qrForm.name.trim(),
          idCard: this.qrForm.idCard.trim(),
          phone: this.qrForm.phone.trim(),
          timestamp: new Date().toISOString()
        }
        
        // 生成二维码
        this.qrCodeDataUrl = await QRCode.toDataURL(JSON.stringify(personalInfo), {
          width: 256,
          margin: 2,
          color: {
            dark: '#000000',
            light: '#FFFFFF'
          }
        })
      } catch (error) {
        console.error('生成二维码失败:', error)
        alert('生成二维码失败，请重试')
      }
    },
    
    // 下载二维码
    downloadQRCode() {
      if (!this.qrCodeDataUrl) return
      
      const link = document.createElement('a')
      link.download = `个人信息二维码_${this.qrForm.name}_${new Date().toISOString().split('T')[0]}.png`
      link.href = this.qrCodeDataUrl
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
    },
    
    // 清除二维码
    clearQRCode() {
      this.qrCodeDataUrl = ''
    }
  }
}
</script>

<style scoped>
.qr-generator {
  background: transparent;
  padding: 1.5rem;
  height: 100%;
  display: flex;
  flex-direction: column;
  min-height: 600px;
}

.qr-header {
  margin-bottom: 1.5rem;
  text-align: center;
}

.qr-header h3 {
  margin: 0;
  background: var(--gradient-primary);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  font-size: 1.3rem;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.5rem;
  font-weight: 700;
}

.qr-header i {
  color: var(--color-accent-orange);
  filter: drop-shadow(0 0 8px rgba(255, 152, 0, 0.5));
  animation: iconBounce 2s ease-in-out infinite;
}

@keyframes iconBounce {
  0%, 100% { transform: scale(1); }
  50% { transform: scale(1.1); }
}

.qr-form {
  margin-bottom: 1.5rem;
  flex-shrink: 0;
}

.form-group {
  margin-bottom: 0.75rem;
}

.form-group label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 500;
  color: #e8e8e8;
  text-align: left;
}

.required {
  color: #0098ff;
}

.form-group input {
  width: 100%;
  padding: 0.75rem;
  border: 2px solid #5a5a5a;
  border-radius: 6px;
  font-size: 0.9rem;
  transition: border-color 0.3s ease;
  box-sizing: border-box;
  background: #2b2d30;
  color: #e8e8e8;
}

.form-group input:focus {
  outline: none;
  border-color: #0098ff;
}

.form-group input.error {
  border-color: #0098ff;
}

.error-message {
  display: block;
  color: #0098ff;
  font-size: 0.8rem;
  margin-top: 0.25rem;
}

.generate-btn {
  width: 100%;
  padding: 0.75rem;
  background: linear-gradient(135deg, #0098ff 0%, #4fc1ff 100%);
  color: #ffffff;
  border: none;
  border-radius: 6px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.5rem;
}

.generate-btn:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 122, 204, 0.6);
}

.generate-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
  transform: none;
}

.qr-result {
  text-align: center;
  padding-top: 1rem;
  border-top: 1px solid #5a5a5a;
  flex: 1;
  display: flex;
  flex-direction: column;
}

.qr-result h4 {
  margin: 0 0 1rem 0;
  color: #e8e8e8;
  font-size: 1.1rem;
}

.qr-image-container {
  flex: 1;
  display: flex;
  justify-content: center;
  align-items: center;
}

.qr-image-wrapper {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1rem;
}

.qr-image {
  max-width: 200px;
  height: auto;
  border: 2px solid #5a5a5a;
  border-radius: 8px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.3);
}

.qr-actions {
  display: flex;
  gap: 0.75rem;
  justify-content: center;
}

.qr-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 2rem;
  border: 2px dashed #5a5a5a;
  border-radius: 8px;
  background: #2b2d30;
  min-height: 200px;
}

.placeholder-icon {
  font-size: 3rem;
  color: #4fc1ff;
  margin-bottom: 1rem;
}

.placeholder-text {
  font-size: 1rem;
  color: #e8e8e8;
  margin: 0 0 0.5rem 0;
  font-weight: 500;
}

.placeholder-subtext {
  font-size: 0.9rem;
  color: #7cb3ff;
  margin: 0;
}

.download-btn, .clear-btn {
  padding: 0.5rem 1rem;
  border: none;
  border-radius: 4px;
  font-size: 0.9rem;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 0.4rem;
}

.download-btn {
  background: #88c057;
  color: #ffffff;
  font-weight: 600;
}

.download-btn:hover {
  background: #4fc1ff;
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(96, 139, 78, 0.3);
}

.clear-btn {
  background: #0098ff;
  color: #ffffff;
  font-weight: 600;
}

.clear-btn:hover {
  background: #4fc1ff;
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(0, 122, 204, 0.3);
}

/* 响应式设计 */
@media (max-width: 768px) {
  .qr-generator {
    padding: 1rem;
  }
  
  .qr-header h3 {
    font-size: 1.1rem;
  }
  
  .qr-actions {
    flex-direction: column;
  }
  
  .download-btn, .clear-btn {
    width: 100%;
    justify-content: center;
  }
}
</style>
