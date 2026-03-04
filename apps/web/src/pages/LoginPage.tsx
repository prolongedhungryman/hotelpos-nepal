import { useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { useTranslation } from 'react-i18next'
import { Button } from '@/components/ui/button'
import { useAuthStore } from '@/store/auth'

export function LoginPage() {
  const [propertyCode, setPropertyCode] = useState('')
  const [pin, setPin] = useState('')
  const [isLoading, setIsLoading] = useState(false)
  const [error, setError] = useState('')
  
  const { t } = useTranslation()
  const navigate = useNavigate()
  const { login } = useAuthStore()

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setIsLoading(true)
    setError('')

    try {
      const response = await fetch('/api/auth/login', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ property_code: propertyCode, pin }),
      })

      if (!response.ok) {
        throw new Error('Invalid credentials')
      }

      const data = await response.json()
      login(data.user, data.token)
      
      switch (data.user.role) {
        case 'owner':
          navigate('/owner')
          break
        case 'cashier':
          navigate('/cashier')
          break
        case 'waiter':
          navigate('/waiter')
          break
        case 'chef':
          navigate('/chef')
          break
      }
    } catch (err) {
      setError(t('auth.invalidCredentials'))
    } finally {
      setIsLoading(false)
    }
  }

  return (
    <div className="min-h-screen flex items-center justify-center bg-bg">
      <div className="bg-white p-8 rounded-xl shadow-lg w-full max-w-md">
        <div className="text-center mb-8">
          <h1 className="text-3xl font-bold text-brand mb-2">HotelPOS Nepal</h1>
          <p className="text-gray-600">{t('auth.login')}</p>
        </div>

        <form onSubmit={handleSubmit} className="space-y-6">
          <div>
            <label htmlFor="propertyCode" className="block text-sm font-medium text-gray-700 mb-2">
              {t('auth.propertyCode')}
            </label>
            <input
              id="propertyCode"
              type="text"
              value={propertyCode}
              onChange={(e) => setPropertyCode(e.target.value)}
              className="input-field"
              required
            />
          </div>

          <div>
            <label htmlFor="pin" className="block text-sm font-medium text-gray-700 mb-2">
              {t('auth.pin')}
            </label>
            <input
              id="pin"
              type="password"
              value={pin}
              onChange={(e) => setPin(e.target.value.replace(/\D/g, '').slice(0, 6))}
              className="input-field"
              maxLength={6}
              pattern="[0-9]{4,6}"
              required
            />
          </div>

          {error && (
            <div className="text-danger text-sm text-center">
              {error}
            </div>
          )}

          <Button
            type="submit"
            className="w-full"
            disabled={isLoading}
          >
            {isLoading ? t('common.loading') : t('auth.loginButton')}
          </Button>
        </form>
      </div>
    </div>
  )
}
