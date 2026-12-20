INSERT INTO users (email, password_hash, full_name) VALUES
    ('priya@acme.test',   'placeholder', 'Priya Sharma'),
    ('raj@acme.test',     'placeholder', 'Raj Patel'),
    ('amit@acme.test',    'placeholder', 'Amit Shah'),
    ('meera@globex.test', 'placeholder', 'Meera Iyer'),
    ('karan@nowhere.test','placeholder', 'Karan Mehta');

INSERT INTO workspaces (name, slug) VALUES
    ('Acme Corp', 'acme'),
    ('Globex',    'globex'),
    ('Initech',   'initech');

INSERT INTO memberships (workspace_id, user_id, role)
SELECT w.id, u.id, v.role
FROM (VALUES
    ('acme',    'priya@acme.test',   'owner'),
    ('acme',    'raj@acme.test',     'member'),
    ('acme',    'amit@acme.test',    'admin'),
    ('globex',  'meera@globex.test', 'owner'),
    ('initech', 'meera@globex.test', 'member')
) AS v(slug, email, role)
JOIN workspaces w ON w.slug = v.slug
JOIN users u ON u.email = v.email;

INSERT INTO documents
    (workspace_id, uploaded_by, title, filename, content_type, size_bytes, storage_key, status, tags)
SELECT w.id, u.id, v.title, v.filename, 'application/pdf', v.sz, v.skey, v.status, v.tags
FROM (VALUES
    ('acme',   'priya@acme.test',   'Leave Policy',         'leave_policy.pdf',     120000, 'acme/leave_policy.pdf',     'ready',      ARRAY['hr', 'policy']),
    ('acme',   'priya@acme.test',   'Incident Runbook',     'incident_runbook.pdf', 340000, 'acme/incident_runbook.pdf', 'ready',      ARRAY['engineering', 'runbook']),
    ('acme',   'raj@acme.test',     'Vendor Contract 2026', 'vendor_contract.pdf',   910000, 'acme/vendor_contract.pdf',  'processing', ARRAY['legal', 'contract']),
    ('acme',   'amit@acme.test',    'Expense Policy',       'expense_policy.pdf',    88000, 'acme/expense_policy.pdf',   'failed',     ARRAY['finance', 'policy']),
    ('globex', 'meera@globex.test', 'Onboarding Guide',     'onboarding.pdf',       150000, 'globex/onboarding.pdf',     'ready',      ARRAY['hr'])
) AS v(slug, email, title, filename, sz, skey, status, tags)
JOIN workspaces w ON w.slug = v.slug
JOIN users u ON u.email = v.email;