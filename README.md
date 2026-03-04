# HotelPOS Nepal

A production-grade, offline-first SaaS POS system for hotels and restaurants in Nepal.

## Features

- **Offline-First**: Full functionality without internet connection
- **Multi-Role**: Owner, Cashier, Waiter, Chef dashboards
- **Bilingual**: English and Nepali (Devanagari) support
- **PWA**: Installable on mobile devices
- **Real-time**: Live kitchen display system (KDS)
- **Payments**: Fonepay, eSewa, Khalti integration
- **Analytics**: Revenue reports and inventory management

## Tech Stack

### Frontend
- React 18 + TypeScript
- Vite 5 + PWA (Workbox)
- Tailwind CSS + shadcn/ui
- Zustand + React Query
- Dexie.js (IndexedDB)
- react-i18next

### Backend
- Node.js 20 + Fastify 4
- Supabase (PostgreSQL + Auth + Realtime)
- BullMQ + Redis
- TypeScript

## Getting Started

### Prerequisites
- Node.js 20+
- pnpm 8+

### Installation

```bash
# Clone the repository
git clone <repository-url>
cd hotelpos-nepal

# Install dependencies
pnpm install

# Copy environment variables
cp .env.example .env

# Start development servers
pnpm dev
```

### Development

- Web app: http://localhost:3000
- API: http://localhost:3001

## Project Structure

```
hotelpos-nepal/
├── apps/
│   ├── web/          # React PWA frontend
│   └── api/          # Fastify backend
├── packages/
│   └── shared/       # Shared types and utilities
├── pnpm-workspace.yaml
└── README.md
```

## Scripts

- `pnpm dev` - Start all development servers
- `pnpm build` - Build all packages
- `pnpm lint` - Lint all packages
- `pnpm type-check` - Type check all packages

## License

MIT
