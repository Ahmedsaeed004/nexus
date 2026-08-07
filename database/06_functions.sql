-- ============================================================
-- Nexus Management System
-- Database Functions & Triggers
-- ============================================================



-- ============================================================
-- Auto Update updated_at
-- ============================================================

CREATE OR REPLACE FUNCTION app.update_updated_at()

RETURNS TRIGGER

LANGUAGE plpgsql

AS $$

BEGIN

    NEW.updated_at = NOW();

    RETURN NEW;

END;

$$;



-- ============================================================
-- Apply updated_at Trigger
-- ============================================================

CREATE TRIGGER trg_organizations_updated

BEFORE UPDATE ON app.organizations

FOR EACH ROW

EXECUTE FUNCTION app.update_updated_at();



CREATE TRIGGER trg_profiles_updated

BEFORE UPDATE ON app.profiles

FOR EACH ROW

EXECUTE FUNCTION app.update_updated_at();



CREATE TRIGGER trg_settings_updated

BEFORE UPDATE ON app.settings

FOR EACH ROW

EXECUTE FUNCTION app.update_updated_at();



CREATE TRIGGER trg_companies_updated

BEFORE UPDATE ON app.companies

FOR EACH ROW

EXECUTE FUNCTION app.update_updated_at();



CREATE TRIGGER trg_clients_updated

BEFORE UPDATE ON app.clients

FOR EACH ROW

EXECUTE FUNCTION app.update_updated_at();



CREATE TRIGGER trg_rooms_updated

BEFORE UPDATE ON app.studio_rooms

FOR EACH ROW

EXECUTE FUNCTION app.update_updated_at();



CREATE TRIGGER trg_equipment_updated

BEFORE UPDATE ON app.equipment

FOR EACH ROW

EXECUTE FUNCTION app.update_updated_at();



CREATE TRIGGER trg_projects_updated

BEFORE UPDATE ON app.projects

FOR EACH ROW

EXECUTE FUNCTION app.update_updated_at();



CREATE TRIGGER trg_bookings_updated

BEFORE UPDATE ON app.bookings

FOR EACH ROW

EXECUTE FUNCTION app.update_updated_at();



CREATE TRIGGER trg_invoices_updated

BEFORE UPDATE ON app.invoices

FOR EACH ROW

EXECUTE FUNCTION app.update_updated_at();



CREATE TRIGGER trg_expenses_updated

BEFORE UPDATE ON app.expenses

FOR EACH ROW

EXECUTE FUNCTION app.update_updated_at();





-- ============================================================
-- Calculate Invoice Total
-- ============================================================

CREATE OR REPLACE FUNCTION app.calculate_invoice_total()

RETURNS TRIGGER

LANGUAGE plpgsql

AS $$

BEGIN


UPDATE app.invoices


SET total_amount =

(
    SELECT COALESCE(SUM(total_price),0)

    FROM app.invoice_items

    WHERE invoice_id = NEW.invoice_id
)


WHERE id = NEW.invoice_id;



RETURN NEW;


END;

$$;



CREATE TRIGGER trg_invoice_total

AFTER INSERT OR UPDATE OR DELETE

ON app.invoice_items

FOR EACH ROW

EXECUTE FUNCTION app.calculate_invoice_total();





-- ============================================================
-- Prevent Room Double Booking
-- ============================================================

CREATE OR REPLACE FUNCTION app.check_room_booking()

RETURNS TRIGGER

LANGUAGE plpgsql

AS $$

BEGIN


IF EXISTS (

    SELECT 1

    FROM app.bookings


    WHERE room_id = NEW.room_id


    AND id <> NEW.id


    AND NEW.start_time < end_time


    AND NEW.end_time > start_time

)

THEN


RAISE EXCEPTION

'Room already booked during this time';


END IF;



RETURN NEW;


END;

$$;



CREATE TRIGGER trg_check_room_booking

BEFORE INSERT OR UPDATE

ON app.bookings

FOR EACH ROW

EXECUTE FUNCTION app.check_room_booking();