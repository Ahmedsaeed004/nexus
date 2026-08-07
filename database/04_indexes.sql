-- ============================================================
-- Nexus Management System
-- Database Indexes
-- ============================================================


-- ============================================================
-- Organizations
-- ============================================================

CREATE INDEX idx_organizations_name
ON app.organizations(name);


CREATE INDEX idx_organizations_active
ON app.organizations(is_active);



-- ============================================================
-- Profiles
-- ============================================================

CREATE INDEX idx_profiles_organization
ON app.profiles(organization_id);


CREATE INDEX idx_profiles_email
ON app.profiles(email);


CREATE INDEX idx_profiles_role
ON app.profiles(role);



-- ============================================================
-- Settings
-- ============================================================

CREATE INDEX idx_settings_organization
ON app.settings(organization_id);



-- ============================================================
-- Companies
-- ============================================================

CREATE INDEX idx_companies_organization
ON app.companies(organization_id);


CREATE INDEX idx_companies_name
ON app.companies(name);



-- ============================================================
-- Contacts
-- ============================================================

CREATE INDEX idx_contacts_company
ON app.contacts(company_id);


CREATE INDEX idx_contacts_email
ON app.contacts(email);



-- ============================================================
-- Clients
-- ============================================================

CREATE INDEX idx_clients_organization
ON app.clients(organization_id);


CREATE INDEX idx_clients_company
ON app.clients(company_id);


CREATE INDEX idx_clients_name
ON app.clients(display_name);


CREATE INDEX idx_clients_status
ON app.clients(status);



-- ============================================================
-- Studio Rooms
-- ============================================================

CREATE INDEX idx_rooms_organization
ON app.studio_rooms(organization_id);


CREATE INDEX idx_rooms_status
ON app.studio_rooms(status);



-- ============================================================
-- Equipment
-- ============================================================

CREATE INDEX idx_equipment_organization
ON app.equipment(organization_id);


CREATE INDEX idx_equipment_category
ON app.equipment(category_id);


CREATE INDEX idx_equipment_status
ON app.equipment(status);


CREATE INDEX idx_equipment_serial
ON app.equipment(serial_number);



-- ============================================================
-- Projects
-- ============================================================

CREATE INDEX idx_projects_organization
ON app.projects(organization_id);


CREATE INDEX idx_projects_client
ON app.projects(client_id);


CREATE INDEX idx_projects_status
ON app.projects(status);


CREATE INDEX idx_projects_dates
ON app.projects(start_date,end_date);



-- ============================================================
-- Project Members
-- ============================================================

CREATE INDEX idx_project_members_project
ON app.project_members(project_id);


CREATE INDEX idx_project_members_user
ON app.project_members(user_id);



-- ============================================================
-- Bookings
-- ============================================================

CREATE INDEX idx_bookings_organization
ON app.bookings(organization_id);


CREATE INDEX idx_bookings_client
ON app.bookings(client_id);


CREATE INDEX idx_bookings_project
ON app.bookings(project_id);


CREATE INDEX idx_bookings_room
ON app.bookings(room_id);


CREATE INDEX idx_bookings_time
ON app.bookings(start_time,end_time);


CREATE INDEX idx_bookings_status
ON app.bookings(status);



-- ============================================================
-- Booking Equipment
-- ============================================================

CREATE INDEX idx_booking_equipment_booking
ON app.booking_equipment(booking_id);


CREATE INDEX idx_booking_equipment_equipment
ON app.booking_equipment(equipment_id);



-- ============================================================
-- Invoices
-- ============================================================

CREATE INDEX idx_invoices_organization
ON app.invoices(organization_id);


CREATE INDEX idx_invoices_client
ON app.invoices(client_id);


CREATE INDEX idx_invoices_project
ON app.invoices(project_id);


CREATE INDEX idx_invoices_status
ON app.invoices(status);


CREATE INDEX idx_invoices_date
ON app.invoices(issue_date);



-- ============================================================
-- Invoice Items
-- ============================================================

CREATE INDEX idx_invoice_items_invoice
ON app.invoice_items(invoice_id);



-- ============================================================
-- Payments
-- ============================================================

CREATE INDEX idx_payments_organization
ON app.payments(organization_id);


CREATE INDEX idx_payments_invoice
ON app.payments(invoice_id);


CREATE INDEX idx_payments_client
ON app.payments(client_id);


CREATE INDEX idx_payments_date
ON app.payments(payment_date);



-- ============================================================
-- Expenses
-- ============================================================

CREATE INDEX idx_expenses_organization
ON app.expenses(organization_id);


CREATE INDEX idx_expenses_category
ON app.expenses(category);


CREATE INDEX idx_expenses_date
ON app.expenses(expense_date);


CREATE INDEX idx_expenses_creator
ON app.expenses(created_by);