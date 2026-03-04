import Dexie, { Table } from 'dexie'

export interface Property {
  id: string
  name: string
  address: string
  pan_number: string
  vat_number: string
  plan_tier: string
  created_at: string
}

export interface Staff {
  id: string
  property_id: string
  name: string
  role: 'owner' | 'cashier' | 'waiter' | 'chef'
  pin_hash: string
  is_active: boolean
  created_at: string
}

export interface FloorZone {
  id: string
  property_id: string
  name: string
  description: string
}

export interface Table {
  id: string
  property_id: string
  zone_id: string
  table_number: string
  capacity: number
  status: 'available' | 'occupied' | 'dirty' | 'reserved'
}

export interface MenuCategory {
  id: string
  property_id: string
  name_en: string
  name_ne: string
  sort_order: number
  is_active: boolean
}

export interface MenuItem {
  id: string
  property_id: string
  category_id: string
  name_en: string
  name_ne: string
  price: number
  cost_price: number
  prep_time_minutes: number
  is_available: boolean
  station: 'kitchen' | 'bar' | 'tandoor' | 'cold'
  allergens: string[]
  image_url?: string
}

export interface Order {
  id: string
  property_id: string
  table_id: string
  waiter_id: string
  status: 'open' | 'sent_to_kitchen' | 'partially_served' | 'completed' | 'voided'
  created_at: string
  updated_at: string
  special_notes?: string
}

export interface OrderItem {
  id: string
  order_id: string
  menu_item_id: string
  quantity: number
  unit_price: number
  modifiers: string[]
  status: 'pending' | 'preparing' | 'ready' | 'served'
  notes_en?: string
  notes_ne?: string
  created_at: string
}

export interface Payment {
  id: string
  order_id: string
  property_id: string
  method: 'cash' | 'fonepay' | 'esewa' | 'khalti' | 'room_charge' | 'card'
  amount: number
  reference_id?: string
  status: 'pending' | 'verified' | 'failed'
  created_at: string
}

export interface InventoryItem {
  id: string
  property_id: string
  name: string
  unit: string
  current_stock: number
  par_level: number
  cost_per_unit: number
  supplier_name: string
  supplier_phone: string
}

export interface DailyReport {
  id: string
  property_id: string
  report_date: string
  total_revenue: number
  total_orders: number
  top_items: any[]
  payment_breakdown: any[]
  pdf_url?: string
  sent_at?: string
}

export interface QueuedMutation {
  id: string
  url: string
  method: string
  body: any
  headers: Record<string, string>
  timestamp: number
  retry_count: number
}

class HotelPOSDB extends Dexie {
  properties!: Table<Property>
  staff!: Table<Staff>
  floorZones!: Table<FloorZone>
  tables!: Table<Table>
  menuCategories!: Table<MenuCategory>
  menuItems!: Table<MenuItem>
  orders!: Table<Order>
  orderItems!: Table<OrderItem>
  payments!: Table<Payment>
  inventoryItems!: Table<InventoryItem>
  dailyReports!: Table<DailyReport>
  queuedMutations!: Table<QueuedMutation>

  constructor() {
    super('HotelPOSDB')
    
    this.version(1).stores({
      properties: 'id, name, created_at',
      staff: 'id, property_id, role, is_active, created_at',
      floorZones: 'id, property_id, name',
      tables: 'id, property_id, zone_id, table_number, status',
      menuCategories: 'id, property_id, sort_order, is_active',
      menuItems: 'id, property_id, category_id, name_en, is_available, station',
      orders: 'id, property_id, table_id, waiter_id, status, created_at, updated_at',
      orderItems: 'id, order_id, menu_item_id, status, created_at',
      payments: 'id, order_id, property_id, method, status, created_at',
      inventoryItems: 'id, property_id, name, current_stock, par_level',
      dailyReports: 'id, property_id, report_date, created_at',
      queuedMutations: 'id, url, method, timestamp, retry_count'
    })
  }
}

export const db = new HotelPOSDB()
