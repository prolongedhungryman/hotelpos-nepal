import { Outlet } from 'react-router-dom'

export function OwnerDashboard() {
  return (
    <div className="min-h-screen bg-bg">
      <header className="bg-white shadow-sm border-b">
        <div className="px-4 py-4">
          <h1 className="text-2xl font-bold text-brand">Owner Dashboard</h1>
        </div>
      </header>
      <main>
        <Outlet />
      </main>
    </div>
  )
}
