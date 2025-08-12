WITH RankedEmails AS (
    SELECT
        id,
        ROW_NUMBER() OVER(PARTITION BY email ORDER BY id) as rn
    FROM Person
)
DELETE FROM Person
WHERE id IN (
    SELECT id FROM RankedEmails WHERE rn > 1
);