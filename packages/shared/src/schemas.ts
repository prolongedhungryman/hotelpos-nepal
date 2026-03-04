import { z } from 'zod'

export const PropertySchema = z.object({
  id: z.string(),
  name: z.string(),
  address: z.string(),
  pan_number: z.string(),
  vat_number: z.string(),
  plan_tier: z.string(),
  created_at: z.string()
})

export const StaffSchema = z.object({
  id: z.string(),
  property_id: z.string(),
  name: z.string(),
  role: z.enum(['owner', 'cashier', 'waiter', 'chef']),
  pin_hash: z.string(),
  is_active: z.boolean(),
  created_at: z.string()
})

export const FloorZoneSchema = z.object({
  id: z.string(),
  property_id: z.string(),
  name: z.string(),
  description: z.string()
})

export const TableSchema = z.object({
  id: z.string(),
  property_id: z.string(),
  zone_id: z.string(),
  table_number: z.string(),
  capacity: z.number(),
  status: z.enum(['available', 'occupied', 'dirty', 'reserved'])
})

export const MenuCategorySchema = z.object({
  id: z.string(),
  property_id: z.string(),
  name_en: z.string(),
  name_ne: z.string(),
  sort_order: z.number(),
  is_active: z.boolean()
})

export const MenuItemSchema = z.object({
  id: z.string(),
  property_id: z.string(),
  category_id: z.string(),
  name_en: z.string(),
  name_ne: z.string(),
  price: z.number(),
  cost_price: z.number(),
  prep_time_minutes: z.number(),
  is_available: z.boolean(),
  station: z.enum(['kitchen', 'bar', 'tandoor', 'cold']),
  allergens: z.array(z.string()),
  image_url: z.string().optional()
})

export const OrderSchema = z.object({
  id: z.string(),
  property_id: z.string(),
  table_id: z.string(),
  waiter_id: z.string(),
  status: z.enum(['open', 'sent_to_kitchen', 'partially_served', 'completed', 'voided']),
  created_at: z.string(),
  updated_at: z.string(),
  special_notes: z.string().optional()
})

export const OrderItemSchema = z.object({
  id: z.string(),
  order_id: z.string(),
  menu_item_id: z.string(),
  quantity: z.number(),
  unit_price: z.number(),
  modifiers: z.array(z.string()),
  status: z.enum(['pending', 'preparing', 'ready', 'served']),
  notes_en: z.string().optional(),
  notes_ne: z.string().optional(),
  created_at: z.string()
})

export const PaymentSchema = z.object({
  id: z.string(),
  order_id: z.string(),
  property_id: z.string(),
  method: z.enum(['cash', 'fonepay', 'esewa', 'khalti', 'room_charge', 'card']),
  amount: z.number(),
  reference_id: z.string().optional(),
  status: z.enum(['pending', 'verified', 'failed']),
  created_at: z.string()
})

export const InventoryItemSchema = z.object({
  id: z.string(),
  property_id: z.string(),
  name: z.string(),
  unit: z.string(),
  current_stock: z.number(),
  par_level: z.number(),
  cost_per_unit: z.number(),
  supplier_name: z.string(),
  supplier_phone: z.string()
})

export const DailyReportSchema = z.object({
  id: z.string(),
  property_id: z.string(),
  report_date: z.string(),
  total_revenue: z.number(),
  total_orders: z.number(),
  top_items: z.array(z.any()),
  payment_breakdown: z.array(z.any()),
  pdf_url: z.string().optional(),
  sent_at: z.string().optional()
})

export const LoginRequestSchema = z.object({
  property_code: z.string(),
  pin: z.string().regex(/^\d{4,6}$/, 'PIN must be 4-6 digits')
})

export const LoginResponseSchema = z.object({
  user: StaffSchema,
  token: z.string()
})
