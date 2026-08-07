-- ============================================================
-- Nexus Management System
-- Database Views
-- ============================================================



-- ============================================================
-- Dashboard Revenue Summary
-- ============================================================

CREATE OR REPLACE VIEW app.v_revenue_summary AS

SELECT

    organization_id,

    COUNT(id) AS total_invoices,

    COALESCE(SUM(total_amount),0) AS total_revenue,

    COALESCE(SUM(
        CASE 
            WHEN status = 'paid'
            THEN total_amount
            ELSE 0
        END
    ),0) AS paid_revenue


FROM app.invoices

GROUP BY organization_id;



-- ============================================================
-- Payments Summary
-- ============================================================

CREATE OR REPLACE VIEW app.v_payment_summary AS

SELECT

    organization_id,

    COUNT(id) AS payments_count,

    COALESCE(SUM(amount),0) AS total_paid


FROM app.payments

GROUP BY organization_id;



-- ============================================================
-- Expenses Summary
-- ============================================================

CREATE OR REPLACE VIEW app.v_expenses_summary AS

SELECT

    organization_id,

    COUNT(id) AS expenses_count,

    COALESCE(SUM(amount),0) AS total_expenses


FROM app.expenses

GROUP BY organization_id;



-- ============================================================
-- Client Summary
-- ============================================================

CREATE OR REPLACE VIEW app.v_clients_summary AS

SELECT

    c.organization_id,

    COUNT(c.id) AS total_clients,


    COUNT(
        CASE 
            WHEN c.status = 'active'
            THEN 1
        END
    ) AS active_clients


FROM app.clients c

GROUP BY c.organization_id;



-- ============================================================
-- Project Summary
-- ============================================================

CREATE OR REPLACE VIEW app.v_projects_summary AS

SELECT

    p.organization_id,


    COUNT(p.id) AS total_projects,


    COUNT(
        CASE
            WHEN p.status = 'completed'
            THEN 1
        END
    ) AS completed_projects,


    COUNT(
        CASE
            WHEN p.status IN ('planning','active')
            THEN 1
        END
    ) AS running_projects


FROM app.projects p

GROUP BY p.organization_id;



-- ============================================================
-- Booking Summary
-- ============================================================

CREATE OR REPLACE VIEW app.v_booking_summary AS

SELECT

    b.organization_id,


    COUNT(b.id) AS total_bookings,


    COUNT(
        CASE
            WHEN b.status = 'scheduled'
            THEN 1
        END
    ) AS scheduled_bookings,


    COUNT(
        CASE
            WHEN b.status = 'completed'
            THEN 1
        END
    ) AS completed_bookings


FROM app.bookings b

GROUP BY b.organization_id;



-- ============================================================
-- Equipment Availability
-- ============================================================

CREATE OR REPLACE VIEW app.v_equipment_status AS

SELECT

    organization_id,


    status,


    COUNT(*) AS total_items


FROM app.equipment


GROUP BY

    organization_id,

    status;



-- ============================================================
-- Room Availability
-- ============================================================

CREATE OR REPLACE VIEW app.v_rooms_status AS

SELECT

    organization_id,


    status,


    COUNT(*) AS total_rooms


FROM app.studio_rooms


GROUP BY

    organization_id,

    status;