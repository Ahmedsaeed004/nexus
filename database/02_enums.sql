-- =====================================================
-- Nexus Management System
-- Enums
-- =====================================================

-- User Roles
CREATE TYPE user_role AS ENUM (
    'owner',
    'admin',
    'employee'
);

-- Project Status
CREATE TYPE project_status AS ENUM (
    'planning',
    'active',
    'on_hold',
    'completed',
    'cancelled'
);

-- Task Status
CREATE TYPE task_status AS ENUM (
    'todo',
    'in_progress',
    'in_review',
    'done',
    'blocked'
);

-- Priority
CREATE TYPE priority AS ENUM (
    'low',
    'medium',
    'high',
    'urgent'
);

-- Invoice Status
CREATE TYPE invoice_status AS ENUM (
    'draft',
    'sent',
    'partially_paid',
    'paid',
    'overdue',
    'void'
);

-- Payment Methods
CREATE TYPE payment_method AS ENUM (
    'cash',
    'bank_transfer',
    'card',
    'wallet',
    'other'
);

-- Pricing Type
CREATE TYPE pricing_type AS ENUM (
    'manual',
    'dynamic'
);

-- Expense Categories
CREATE TYPE expense_category AS ENUM (
    'salary',
    'software',
    'marketing',
    'rent',
    'utilities',
    'equipment',
    'travel',
    'tax',
    'other'
);

-- Notification Types
CREATE TYPE notification_type AS ENUM (
    'task_assigned',
    'task_updated',
    'invoice_paid',
    'invoice_overdue',
    'system'
);