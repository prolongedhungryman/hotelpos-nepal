import { create } from 'zustand'
import { persist } from 'zustand/middleware'
import { Staff } from '@/db'

interface AuthState {
  user: Staff | null
  token: string | null
  isAuthenticated: boolean
  login: (user: Staff, token: string) => void
  logout: () => void
  updateUser: (user: Partial<Staff>) => void
}

export const useAuthStore = create<AuthState>()(
  persist(
    (set, get) => ({
      user: null,
      token: null,
      isAuthenticated: false,
      
      login: (user, token) => {
        set({ user, token, isAuthenticated: true })
      },
      
      logout: () => {
        set({ user: null, token: null, isAuthenticated: false })
      },
      
      updateUser: (userData) => {
        const currentUser = get().user
        if (currentUser) {
          set({ user: { ...currentUser, ...userData } })
        }
      }
    }),
    {
      name: 'auth-storage',
      partialize: (state) => ({
        user: state.user,
        token: state.token,
        isAuthenticated: state.isAuthenticated
      })
    }
  )
)
