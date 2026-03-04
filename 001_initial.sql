-- HotelPOS Nepal - Initial Database Schema
-- Run this in Supabase SQL Editor

-- Enable necessary extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Properties table
CREATE TABLE properties (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name VARCHAR(255) NOT NULL,cd "D:\offline pos\hotelpos-nepal"
    address TEXT,
    pan_number VARCHAR(20),
    vat_number VARCHAR(20),
    plan_tier VARCHAR(50) DEFAULT 'basic',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Staff table
CREATE TABLE staff (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    property_id UUID NOT NULL REFERENCES properties(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('owner', 'cashier', 'waiter', 'chef')),
    pin_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Floor zones table
CREATE TABLE floor_zones (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    property_id UUID NOT NULL REFERENCES properties(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tables table
CREATE TABLE tables (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    property_id UUID NOT NULL REFERENCES properties(id) ON DELETE CASCADE,
    zone_id UUID NOT NULL REFERENCES floor_zones(id) ON DELETE CASCADE,
    table_number VARCHAR(20) NOT NULL,
    capacity INTEGER DEFAULT 4,
    status VARCHAR(20) NOT NULL DEFAULT 'available' CHECK (status IN ('available', 'occupied', 'dirty', 'reserved')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(property_id, table_number)
);

-- Menu categories table
CREATE TABLE menu_categories (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    property_id UUID NOT NULL REFERENCES properties(id) ON DELETE CASCADE,
    name_en VARCHAR(255) NOT NULL,
    name_ne VARCHAR(255),
    sort_order INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Menu items table
CREATE TABLE menu_items (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    property_id UUID NOT NULL REFERENCES properties(id) ON DELETE CASCADE,
    category_id UUID NOT NULL REFERENCES menu_categories(id) ON DELETE CASCADE,
    name_en VARCHAR(255) NOT NULL,
    name_ne VARCHAR(255),
    price DECIMAL(10,2) NOT NULL,
    cost_price DECIMAL(10,2),
    prep_time_minutes INTEGER DEFAULT 0,
    is_available BOOLEAN DEFAULT true,
    station VARCHAR(20) NOT NULL CHECK (station IN ('kitchen', 'bar', 'tandoor', 'cold')),
    allergens JSONB DEFAULT '[]',
    image_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Orders table
CREATE TABLE orders (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    property_id UUID NOT NULL REFERENCES properties(id) ON DELETE CASCADE,
    table_id UUID NOT NULL REFERENCES tables(id) ON DELETE CASCADE,
    waiter_id UUID NOT NULL REFERENCES staff(id) ON DELETE CASCADE,
    status VARCHAR(20) NOT NULL DEFAULT 'open' CHECK (status IN ('open', 'sent_to_kitchen', 'partially_served', 'completed', 'voided')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    special_notes TEXT
);

-- Order items table
CREATE TABLE order_items (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    order_id UUID NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    menu_item_id UUID NOT NULL REFERENCES menu_items(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price DECIMAL(10,2) NOT NULL,
    modifiers JSONB DEFAULT '[]',
    status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'preparing', 'ready', 'served')),
    notes_en TEXT,
    notes_ne TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Payments table
CREATE TABLE payments (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    order_id UUID NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    property_id UUID NOT NULL REFERENCES properties(id) ON DELETE CASCADE,
    method VARCHAR(20) NOT NULL CHECK (method IN ('cash', 'fonepay', 'esewa', 'khalti', 'room_charge', 'card')),
    amount DECIMAL(10,2) NOT NULL,
    reference_id VARCHAR(255),
    status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'verified', 'failed')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Inventory items table
CREATE TABLE inventory_items (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    property_id UUID NOT NULL REFERENCES properties(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    unit VARCHAR(50) NOT NULL,
    current_stock DECIMAL(10,2) DEFAULT 0,
    par_level DECIMAL(10,2) DEFAULT 0,
    cost_per_unit DECIMAL(10,2) DEFAULT 0,
    supplier_name VARCHAR(255),
    supplier_phone VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Daily reports table
CREATE TABLE daily_reports (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    property_id UUID NOT NULL REFERENCES properties(id) ON DELETE CASCADE,
    report_date DATE NOT NULL,
    total_revenue DECIMAL(12,2) DEFAULT 0,
    total_orders INTEGER DEFAULT 0,
    top_items JSONB DEFAULT '[]',
    payment_breakdown JSONB DEFAULT '[]',
    pdf_url TEXT,
    sent_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(property_id, report_date)
);

-- Indexes for performance
CREATE INDEX idx_staff_property_id ON staff(property_id);
CREATE INDEX idx_staff_role ON staff(role);
CREATE INDEX idx_tables_property_id ON tables(property_id);
CREATE INDEX idx_tables_zone_id ON tables(zone_id);
CREATE INDEX idx_tables_status ON tables(status);
CREATE INDEX idx_menu_categories_property_id ON menu_categories(property_id);
CREATE INDEX idx_menu_items_property_id ON menu_items(property_id);
CREATE INDEX idx_menu_items_category_id ON menu_items(category_id);
CREATE INDEX idx_orders_property_id ON orders(property_id);
CREATE INDEX idx_orders_table_id ON orders(table_id);
CREATE INDEX idx_orders_waiter_id ON orders(waiter_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orders_created_at ON orders(created_at);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_menu_item_id ON order_items(menu_item_id);
CREATE INDEX idx_order_items_status ON order_items(status);
CREATE INDEX idx_payments_order_id ON payments(order_id);
CREATE INDEX idx_payments_property_id ON payments(property_id);
CREATE INDEX idx_payments_status ON payments(status);
CREATE INDEX idx_inventory_items_property_id ON inventory_items(property_id);
CREATE INDEX idx_daily_reports_property_id ON daily_reports(property_id);
CREATE INDEX idx_daily_reports_date ON daily_reports(report_date);

-- Row Level Security (RLS)
ALTER TABLE properties ENABLE ROW LEVEL SECURITY;
ALTER TABLE staff ENABLE ROW LEVEL SECURITY;
ALTER TABLE floor_zones ENABLE ROW LEVEL SECURITY;
ALTER TABLE tables ENABLE ROW LEVEL SECURITY;
ALTER TABLE menu_categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE menu_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE payments ENABLE ROW LEVEL SECURITY;
ALTER TABLE inventory_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE daily_reports ENABLE ROW LEVEL SECURITY;

-- RLS Policies
-- Properties: Only accessible by authenticated users with matching property_id claim
CREATE POLICY "Users can view own properties" ON properties
    FOR SELECT USING (auth.jwt() ->> 'property_id' = id::text);

-- Staff: Only owners can manage staff, all staff can view staff from their property
CREATE POLICY "Owners can manage staff" ON staff
    FOR ALL USING (
        auth.jwt() ->> 'property_id' = property_id::text AND 
        auth.jwt() ->> 'role' = 'owner'
    );

CREATE POLICY "Staff can view property staff" ON staff
    FOR SELECT USING (auth.jwt() ->> 'property_id' = property_id::text);

-- Floor zones: Accessible by all staff from the property
CREATE POLICY "Staff can view floor zones" ON floor_zones
    FOR ALL USING (auth.jwt() ->> 'property_id' = property_id::text);

-- Tables: Accessible by all staff from the property
CREATE POLICY "Staff can view tables" ON tables
    FOR ALL USING (auth.jwt() ->> 'property_id' = property_id::text);

-- Menu categories: Accessible by all staff from the property
CREATE POLICY "Staff can view menu categories" ON menu_categories
    FOR SELECT USING (auth.jwt() ->> 'property_id' = property_id::text);

CREATE POLICY "Owners can manage menu categories" ON menu_categories
    FOR INSERT WITH CHECK (auth.jwt() ->> 'property_id' = property_id::text);

CREATE POLICY "Owners can update menu categories" ON menu_categories
    FOR UPDATE USING (auth.jwt() ->> 'property_id' = property_id::text);

CREATE POLICY "Owners can delete menu categories" ON menu_categories
    FOR DELETE USING (auth.jwt() ->> 'property_id' = property_id::text);

-- Menu items: Accessible by all staff from the property
CREATE POLICY "Staff can view menu items" ON menu_items
    FOR SELECT USING (auth.jwt() ->> 'property_id' = property_id::text);

CREATE POLICY "Owners can manage menu items" ON menu_items
    FOR INSERT WITH CHECK (auth.jwt() ->> 'property_id' = property_id::text);

CREATE POLICY "Owners can update menu items" ON menu_items
    FOR UPDATE USING (auth.jwt() ->> 'property_id' = property_id::text);

CREATE POLICY "Owners can delete menu items" ON menu_items
    FOR DELETE USING (auth.jwt() ->> 'property_id' = property_id::text);

-- Orders: Accessible by all staff from the property
CREATE POLICY "Staff can view orders" ON orders
    FOR SELECT USING (auth.jwt() ->> 'property_id' = property_id::text);

CREATE POLICY "Staff can manage orders" ON orders
    FOR INSERT WITH CHECK (auth.jwt() ->> 'property_id' = property_id::text);

CREATE POLICY "Staff can update orders" ON orders
    FOR UPDATE USING (auth.jwt() ->> 'property_id' = property_id::text);

-- Order items: Accessible by all staff from the property
CREATE POLICY "Staff can view order items" ON order_items
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM orders 
            WHERE orders.id = order_items.order_id 
            AND auth.jwt() ->> 'property_id' = orders.property_id::text
        )
    );

CREATE POLICY "Staff can manage order items" ON order_items
    FOR INSERT WITH CHECK (
        EXISTS (
            SELECT 1 FROM orders 
            WHERE orders.id = order_items.order_id 
            AND auth.jwt() ->> 'property_id' = orders.property_id::text
        )
    );

CREATE POLICY "Staff can update order items" ON order_items
    FOR UPDATE USING (
        EXISTS (
            SELECT 1 FROM orders 
            WHERE orders.id = order_items.order_id 
            AND auth.jwt() ->> 'property_id' = orders.property_id::text
        )
    );

-- Payments: Accessible by all staff from the property
CREATE POLICY "Staff can view payments" ON payments
    FOR SELECT USING (auth.jwt() ->> 'property_id' = property_id::text);

CREATE POLICY "Staff can manage payments" ON payments
    FOR ALL USING (auth.jwt() ->> 'property_id' = property_id::text);

-- Inventory items: Accessible by all staff from the property
CREATE POLICY "Staff can view inventory items" ON inventory_items
    FOR SELECT USING (auth.jwt() ->> 'property_id' = property_id::text);

CREATE POLICY "Staff can manage inventory items" ON inventory_items
    FOR ALL USING (auth.jwt() ->> 'property_id' = property_id::text);

-- Daily reports: Only owners can access
CREATE POLICY "Only owners can view daily reports" ON daily_reports
    FOR SELECT USING (
        auth.jwt() ->> 'property_id' = property_id::text AND 
        auth.jwt() ->> 'role' = 'owner'
    );

CREATE POLICY "Only owners can manage daily reports" ON daily_reports
    FOR ALL USING (
        auth.jwt() ->> 'property_id' = property_id::text AND 
        auth.jwt() ->> 'role' = 'owner'
    );

-- Functions for automatic timestamps
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Triggers for automatic timestamps
CREATE TRIGGER update_orders_updated_at BEFORE UPDATE ON orders
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_menu_items_updated_at BEFORE UPDATE ON menu_items
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_inventory_items_updated_at BEFORE UPDATE ON inventory_items
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
