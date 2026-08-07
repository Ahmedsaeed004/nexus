-- ============================================================
-- Nexus Management System
-- Database Tables
-- ============================================================


-- ============================================================
-- Schema
-- ============================================================

CREATE SCHEMA IF NOT EXISTS app;



-- ============================================================
-- Extensions
-- ============================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;



-- ============================================================
-- Enums
-- ============================================================

DO $$

BEGIN

    IF NOT EXISTS (
        SELECT 1 FROM pg_type WHERE typname = 'user_role'
    ) THEN

        CREATE TYPE user_role AS ENUM (

            'owner',

            'admin',

            'manager',

            'employee'

        );

    END IF;

END $$;



-- ============================================================
-- Organizations
-- ============================================================

CREATE TABLE app.organizations (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    name TEXT NOT NULL,

    logo_url TEXT,

    email TEXT,

    phone TEXT,

    address TEXT,

    website TEXT,

    tax_number VARCHAR(100),

    commercial_register VARCHAR(100),

    currency VARCHAR(10) NOT NULL DEFAULT 'EGP',

    locale VARCHAR(10) NOT NULL DEFAULT 'ar',

    timezone VARCHAR(100) NOT NULL DEFAULT 'Africa/Cairo',

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()

);



-- ============================================================
-- Profiles
-- ============================================================
-- ============================================================
-- Profiles
-- ============================================================

CREATE TABLE app.profiles (

    id UUID PRIMARY KEY,


    organization_id UUID NOT NULL,


    full_name TEXT NOT NULL,


    email TEXT,


    phone TEXT,


    role user_role NOT NULL DEFAULT 'employee',


    job_title TEXT,


    avatar_url TEXT,


    is_active BOOLEAN NOT NULL DEFAULT TRUE,


    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),



    CONSTRAINT fk_profile_auth_user

        FOREIGN KEY (id)

        REFERENCES auth.users(id)

        ON DELETE CASCADE,



    CONSTRAINT fk_profile_organization

        FOREIGN KEY (organization_id)

        REFERENCES app.organizations(id)

        ON DELETE RESTRICT

);

-- ============================================================
-- Settings
-- ============================================================

CREATE TABLE app.settings (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    organization_id UUID NOT NULL UNIQUE,


    -- Appearance

    dark_mode BOOLEAN NOT NULL DEFAULT TRUE,

    primary_color VARCHAR(20) DEFAULT '#111827',

    sidebar_collapsed BOOLEAN DEFAULT FALSE,


    -- Localization

    default_language VARCHAR(5) NOT NULL DEFAULT 'ar',

    currency VARCHAR(10) NOT NULL DEFAULT 'EGP',

    date_format VARCHAR(20) DEFAULT 'DD/MM/YYYY',

    time_format VARCHAR(10) DEFAULT '24h',

    timezone VARCHAR(100) DEFAULT 'Africa/Cairo',


    -- Documents Numbering

    company_prefix VARCHAR(20) DEFAULT 'NXS',

    invoice_prefix VARCHAR(20) DEFAULT 'INV',

    booking_prefix VARCHAR(20) DEFAULT 'BK',


    -- Notifications

    email_notifications BOOLEAN DEFAULT TRUE,

    whatsapp_notifications BOOLEAN DEFAULT FALSE,


    -- Backup

    auto_backup BOOLEAN DEFAULT TRUE,

    backup_frequency VARCHAR(20) DEFAULT 'daily',


    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    CONSTRAINT fk_settings_organization

        FOREIGN KEY (organization_id)

        REFERENCES app.organizations(id)

        ON DELETE CASCADE

);



-- ============================================================
-- Settings Logs
-- ============================================================

CREATE TABLE app.settings_logs (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    organization_id UUID NOT NULL,

    user_id UUID,


    action VARCHAR(50) NOT NULL,


    old_values JSONB,

    new_values JSONB,


    created_at TIMESTAMPTZ DEFAULT NOW(),


    CONSTRAINT fk_settings_log_org

        FOREIGN KEY (organization_id)

        REFERENCES app.organizations(id)

        ON DELETE CASCADE,


    CONSTRAINT fk_settings_log_user

        FOREIGN KEY (user_id)

        REFERENCES app.profiles(id)

        ON DELETE SET NULL

);



-- ============================================================
-- Companies
-- ============================================================

CREATE TABLE app.companies (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    organization_id UUID NOT NULL,

    name TEXT NOT NULL,

    business_type TEXT,

    industry TEXT,

    website TEXT,

    email TEXT,

    phone TEXT,

    address TEXT,

    notes TEXT,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    CONSTRAINT fk_company_organization

        FOREIGN KEY (organization_id)

        REFERENCES app.organizations(id)

        ON DELETE RESTRICT

);



-- ============================================================
-- Contacts
-- ============================================================

CREATE TABLE app.contacts (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    company_id UUID NOT NULL,

    full_name TEXT NOT NULL,

    job_title TEXT,

    email TEXT,

    phone TEXT,

    whatsapp TEXT,

    is_primary BOOLEAN NOT NULL DEFAULT FALSE,

    notes TEXT,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    CONSTRAINT fk_contact_company

        FOREIGN KEY (company_id)

        REFERENCES app.companies(id)

        ON DELETE CASCADE

);



-- ============================================================
-- Clients
-- ============================================================

CREATE TABLE app.clients (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    organization_id UUID NOT NULL,

    company_id UUID,

    primary_contact_id UUID,


    display_name TEXT NOT NULL,

    email TEXT,

    phone TEXT,

    whatsapp TEXT,

    business_type TEXT,

    notes TEXT,


    status TEXT NOT NULL DEFAULT 'active',


    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    CONSTRAINT fk_client_organization

        FOREIGN KEY (organization_id)

        REFERENCES app.organizations(id)

        ON DELETE RESTRICT,


    CONSTRAINT fk_client_company

        FOREIGN KEY (company_id)

        REFERENCES app.companies(id)

        ON DELETE SET NULL,


    CONSTRAINT fk_client_contact

        FOREIGN KEY (primary_contact_id)

        REFERENCES app.contacts(id)

        ON DELETE SET NULL

);

-- ============================================================
-- Studio Rooms
-- ============================================================

CREATE TABLE app.studio_rooms (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),


    organization_id UUID NOT NULL,


    name TEXT NOT NULL,


    room_type VARCHAR(50),


    description TEXT,


    capacity INTEGER DEFAULT 1,


    hourly_rate NUMERIC(12,2) DEFAULT 0,


    status VARCHAR(30) NOT NULL DEFAULT 'available',


    is_active BOOLEAN NOT NULL DEFAULT TRUE,


    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),



    CONSTRAINT fk_room_organization

        FOREIGN KEY (organization_id)

        REFERENCES app.organizations(id)

        ON DELETE CASCADE

);

-- ============================================================
-- Equipment Categories
-- ============================================================

CREATE TABLE app.equipment_categories (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),


    organization_id UUID NOT NULL,


    name TEXT NOT NULL,


    description TEXT,


    is_active BOOLEAN NOT NULL DEFAULT TRUE,


    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),



    CONSTRAINT fk_equipment_category_organization

        FOREIGN KEY (organization_id)

        REFERENCES app.organizations(id)

        ON DELETE CASCADE

);

-- ============================================================
-- Equipment Inventory
-- ============================================================

CREATE TABLE app.equipment (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),


    organization_id UUID NOT NULL,


    category_id UUID,


    name TEXT NOT NULL,


    brand TEXT,


    model TEXT,


    serial_number TEXT,


    description TEXT,


    purchase_date DATE,


    purchase_price NUMERIC(12,2) DEFAULT 0,


    rental_price NUMERIC(12,2) DEFAULT 0,


    condition VARCHAR(30) DEFAULT 'good',


    status VARCHAR(30) DEFAULT 'available',


    location TEXT,


    is_active BOOLEAN NOT NULL DEFAULT TRUE,


    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),



    CONSTRAINT fk_equipment_organization

        FOREIGN KEY (organization_id)

        REFERENCES app.organizations(id)

        ON DELETE CASCADE,


    CONSTRAINT fk_equipment_category

        FOREIGN KEY (category_id)

        REFERENCES app.equipment_categories(id)

        ON DELETE SET NULL

);


-- ============================================================
-- Projects
-- ============================================================

CREATE TABLE app.projects (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),


    organization_id UUID NOT NULL,


    client_id UUID NOT NULL,


    name TEXT NOT NULL,


    description TEXT,


    project_code VARCHAR(50),


    status VARCHAR(30) NOT NULL DEFAULT 'planning',


    priority VARCHAR(20) DEFAULT 'normal',


    start_date DATE,


    end_date DATE,


    budget NUMERIC(12,2) DEFAULT 0,


    notes TEXT,


    created_by UUID,


    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),



    CONSTRAINT fk_project_organization

        FOREIGN KEY (organization_id)

        REFERENCES app.organizations(id)

        ON DELETE CASCADE,


    CONSTRAINT fk_project_client

        FOREIGN KEY (client_id)

        REFERENCES app.clients(id)

        ON DELETE RESTRICT,


    CONSTRAINT fk_project_creator

        FOREIGN KEY (created_by)

        REFERENCES app.profiles(id)

        ON DELETE SET NULL

);

-- ============================================================
-- Project Members
-- ============================================================

CREATE TABLE app.project_members (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),


    project_id UUID NOT NULL,


    user_id UUID NOT NULL,


    role VARCHAR(50),


    assigned_at TIMESTAMPTZ DEFAULT NOW(),



    CONSTRAINT fk_project_member_project

        FOREIGN KEY (project_id)

        REFERENCES app.projects(id)

        ON DELETE CASCADE,


    CONSTRAINT fk_project_member_user

        FOREIGN KEY (user_id)

        REFERENCES app.profiles(id)

        ON DELETE CASCADE

);

-- ============================================================
-- Bookings
-- ============================================================

CREATE TABLE app.bookings (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),


    organization_id UUID NOT NULL,


    client_id UUID NOT NULL,


    project_id UUID,


    room_id UUID NOT NULL,


    booking_code VARCHAR(50),


    title TEXT NOT NULL,


    description TEXT,


    start_time TIMESTAMPTZ NOT NULL,


    end_time TIMESTAMPTZ NOT NULL,


    status VARCHAR(30) NOT NULL DEFAULT 'scheduled',


    total_amount NUMERIC(12,2) DEFAULT 0,


    notes TEXT,


    created_by UUID,


    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),



    CONSTRAINT fk_booking_organization

        FOREIGN KEY (organization_id)

        REFERENCES app.organizations(id)

        ON DELETE CASCADE,


    CONSTRAINT fk_booking_client

        FOREIGN KEY (client_id)

        REFERENCES app.clients(id)

        ON DELETE RESTRICT,


    CONSTRAINT fk_booking_project

        FOREIGN KEY (project_id)

        REFERENCES app.projects(id)

        ON DELETE SET NULL,


    CONSTRAINT fk_booking_room

        FOREIGN KEY (room_id)

        REFERENCES app.studio_rooms(id)

        ON DELETE RESTRICT,


    CONSTRAINT fk_booking_creator

        FOREIGN KEY (created_by)

        REFERENCES app.profiles(id)

        ON DELETE SET NULL

);


-- ============================================================
-- Booking Equipment
-- ============================================================

CREATE TABLE app.booking_equipment (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),


    booking_id UUID NOT NULL,


    equipment_id UUID NOT NULL,


    quantity INTEGER NOT NULL DEFAULT 1,


    notes TEXT,


    created_at TIMESTAMPTZ DEFAULT NOW(),



    CONSTRAINT fk_booking_equipment_booking

        FOREIGN KEY (booking_id)

        REFERENCES app.bookings(id)

        ON DELETE CASCADE,


    CONSTRAINT fk_booking_equipment_equipment

        FOREIGN KEY (equipment_id)

        REFERENCES app.equipment(id)

        ON DELETE RESTRICT

);


-- ============================================================
-- Invoices
-- ============================================================

CREATE TABLE app.invoices (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),


    organization_id UUID NOT NULL,


    client_id UUID NOT NULL,


    project_id UUID,


    booking_id UUID,


    invoice_number VARCHAR(50) NOT NULL,


    status VARCHAR(30) NOT NULL DEFAULT 'draft',


    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,


    due_date DATE,


    subtotal NUMERIC(12,2) NOT NULL DEFAULT 0,


    tax_amount NUMERIC(12,2) NOT NULL DEFAULT 0,


    discount_amount NUMERIC(12,2) NOT NULL DEFAULT 0,


    total_amount NUMERIC(12,2) NOT NULL DEFAULT 0,


    notes TEXT,


    created_by UUID,


    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),



    CONSTRAINT fk_invoice_organization

        FOREIGN KEY (organization_id)

        REFERENCES app.organizations(id)

        ON DELETE CASCADE,



    CONSTRAINT fk_invoice_client

        FOREIGN KEY (client_id)

        REFERENCES app.clients(id)

        ON DELETE RESTRICT,



    CONSTRAINT fk_invoice_project

        FOREIGN KEY (project_id)

        REFERENCES app.projects(id)

        ON DELETE SET NULL,



    CONSTRAINT fk_invoice_booking

        FOREIGN KEY (booking_id)

        REFERENCES app.bookings(id)

        ON DELETE SET NULL,



    CONSTRAINT fk_invoice_creator

        FOREIGN KEY (created_by)

        REFERENCES app.profiles(id)

        ON DELETE SET NULL

);

-- ============================================================
-- Invoice Items
-- ============================================================

CREATE TABLE app.invoice_items (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),


    invoice_id UUID NOT NULL,


    description TEXT NOT NULL,


    quantity INTEGER NOT NULL DEFAULT 1,


    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0,


    total_price NUMERIC(12,2) NOT NULL DEFAULT 0,


    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),



    CONSTRAINT fk_invoice_item_invoice

        FOREIGN KEY (invoice_id)

        REFERENCES app.invoices(id)

        ON DELETE CASCADE

);

-- ============================================================
-- Payments
-- ============================================================

CREATE TABLE app.payments (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),


    organization_id UUID NOT NULL,


    invoice_id UUID NOT NULL,


    client_id UUID NOT NULL,


    amount NUMERIC(12,2) NOT NULL DEFAULT 0,


    payment_method VARCHAR(30) NOT NULL DEFAULT 'cash',


    payment_date DATE NOT NULL DEFAULT CURRENT_DATE,


    reference_number VARCHAR(100),


    notes TEXT,


    received_by UUID,


    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),



    CONSTRAINT fk_payment_organization

        FOREIGN KEY (organization_id)

        REFERENCES app.organizations(id)

        ON DELETE CASCADE,



    CONSTRAINT fk_payment_invoice

        FOREIGN KEY (invoice_id)

        REFERENCES app.invoices(id)

        ON DELETE CASCADE,



    CONSTRAINT fk_payment_client

        FOREIGN KEY (client_id)

        REFERENCES app.clients(id)

        ON DELETE RESTRICT,



    CONSTRAINT fk_payment_receiver

        FOREIGN KEY (received_by)

        REFERENCES app.profiles(id)

        ON DELETE SET NULL

);


-- ============================================================
-- Expenses
-- ============================================================

CREATE TABLE app.expenses (

    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),


    organization_id UUID NOT NULL,


    category VARCHAR(100) NOT NULL,


    title TEXT NOT NULL,


    description TEXT,


    amount NUMERIC(12,2) NOT NULL DEFAULT 0,


    expense_date DATE NOT NULL DEFAULT CURRENT_DATE,


    payment_method VARCHAR(30) DEFAULT 'cash',


    receipt_url TEXT,


    created_by UUID,


    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),


    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),



    CONSTRAINT fk_expense_organization

        FOREIGN KEY (organization_id)

        REFERENCES app.organizations(id)

        ON DELETE CASCADE,



    CONSTRAINT fk_expense_creator

        FOREIGN KEY (created_by)

        REFERENCES app.profiles(id)

        ON DELETE SET NULL

);


