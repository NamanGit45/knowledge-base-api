-- Q1: the two biggest ready documents
SELECT title, size_bytes
FROM documents
WHERE status = 'ready'
ORDER BY size_bytes DESC
LIMIT 2;

-- Q2: documents tagged 'policy'
SELECT title
FROM documents
WHERE 'policy' = ANY(tags)
ORDER BY title;

-- Q3: every membership with workspace name, person and role
SELECT w.name AS workspace, u.full_name, m.role
FROM memberships m
JOIN workspaces w ON w.id = m.workspace_id
JOIN users u ON u.id = m.user_id
ORDER BY w.name, u.full_name;

-- Q4: documents per workspace (INNER JOIN)
SELECT w.name, COUNT(d.id) AS doc_count
FROM workspaces w
JOIN documents d ON d.workspace_id = w.id
GROUP BY w.id, w.name
ORDER BY doc_count DESC;

-- Q5: documents per workspace (LEFT JOIN)
SELECT w.name, COUNT(d.id) AS doc_count
FROM workspaces w
LEFT JOIN documents d ON d.workspace_id = w.id
GROUP BY w.id, w.name
ORDER BY doc_count DESC, w.name;

-- Q6: workspaces with no documents
SELECT w.name
FROM workspaces w
LEFT JOIN documents d ON d.workspace_id = w.id
WHERE d.id IS NULL;

-- Q7: members per role
SELECT role, COUNT(*) AS members
FROM memberships
GROUP BY role
ORDER BY role;

-- Q8: workspaces with more than one member (HAVING)
SELECT w.name, COUNT(m.id) AS member_count
FROM workspaces w
JOIN memberships m ON m.workspace_id = w.id
GROUP BY w.id, w.name
HAVING COUNT(m.id) > 1;

-- Q9: users who belong to no workspace
SELECT u.full_name
FROM users u
LEFT JOIN memberships m ON m.user_id = u.id
WHERE m.id IS NULL;

-- Q10: which documents can Meera see?
SELECT d.title, w.name AS workspace
FROM documents d
JOIN workspaces w ON w.id = d.workspace_id
JOIN memberships m ON m.workspace_id = w.id
JOIN users u ON u.id = m.user_id
WHERE u.email = 'meera@globex.test';