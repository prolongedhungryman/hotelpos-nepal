import { Routes, Route } from 'react-router-dom'
import { ProtectedRoute } from '@/components/ProtectedRoute'
import { LoginPage } from '@/pages/LoginPage'
import { OwnerDashboard } from '@/pages/owner/OwnerDashboard'
import { CashierDashboard } from '@/pages/cashier/CashierDashboard'
import { WaiterDashboard } from '@/pages/waiter/WaiterDashboard'
import { ChefKDS } from '@/pages/chef/ChefKDS'

function App() {
  return (
    <Routes>
      <Route path="/login" element={<LoginPage />} />
      <Route
        path="/owner/*"
        element={
          <ProtectedRoute requiredRole="owner">
            <OwnerDashboard />
          </ProtectedRoute>
        }
      />
      <Route
        path="/cashier/*"
        element={
          <ProtectedRoute requiredRole="cashier">
            <CashierDashboard />
          </ProtectedRoute>
        }
      />
      <Route
        path="/waiter/*"
        element={
          <ProtectedRoute requiredRole="waiter">
            <WaiterDashboard />
          </ProtectedRoute>
        }
      />
      <Route
        path="/chef/*"
        element={
          <ProtectedRoute requiredRole="chef">
            <ChefKDS />
          </ProtectedRoute>
        }
      />
      <Route path="*" element={<LoginPage />} />
    </Routes>
  )
}

export default App
