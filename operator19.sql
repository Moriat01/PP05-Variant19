SELECT login, full_name, role, failed_attempts,
CAST(blocked AS UNSIGNED) AS blocked
FROM users
WHERE login='operator19';
