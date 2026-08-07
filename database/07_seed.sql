-- ============================================================
-- Nexus Management System
-- Database Seed Data
-- ============================================================



-- ============================================================
-- Default Organization
-- ============================================================

INSERT INTO app.organizations (

    name,

    email,

    phone,

    address,

    currency,

    locale,

    timezone

)

VALUES (

    'Nexus',

    'info@nexus.local',

    '01000000000',

    'Cairo, Egypt',

    'EGP',

    'ar',

    'Africa/Cairo'

)

ON CONFLICT DO NOTHING;



-- ============================================================
-- Default Settings
-- ============================================================

INSERT INTO app.settings (

    organization_id

)

SELECT

    id

FROM app.organizations

WHERE name = 'Nexus'


ON CONFLICT DO NOTHING;



-- ============================================================
-- Default Equipment Categories
-- ============================================================

INSERT INTO app.equipment_categories (

    organization_id,

    name,

    description

)

SELECT

    id,

    'Camera',

    'Camera equipment'

FROM app.organizations

WHERE name = 'Nexus';



INSERT INTO app.equipment_categories (

    organization_id,

    name,

    description

)

SELECT

    id,

    'Lighting',

    'Lighting equipment'

FROM app.organizations

WHERE name = 'Nexus';



INSERT INTO app.equipment_categories (

    organization_id,

    name,

    description

)

SELECT

    id,

    'Audio',

    'Audio equipment'

FROM app.organizations

WHERE name = 'Nexus';



INSERT INTO app.equipment_categories (

    organization_id,

    name,

    description

)

SELECT

    id,

    'Accessories',

    'Production accessories'

FROM app.organizations

WHERE name = 'Nexus';



-- ============================================================
-- Default Studio Room
-- ============================================================

INSERT INTO app.studio_rooms (

    organization_id,

    name,

    room_type,

    description,

    capacity,

    hourly_rate

)

SELECT

    id,

    'Main Studio',

    'Studio',

    'Main production studio',

    10,

    1000

FROM app.organizations

WHERE name = 'Nexus';