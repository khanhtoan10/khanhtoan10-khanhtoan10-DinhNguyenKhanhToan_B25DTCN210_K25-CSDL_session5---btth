CREATE DATABASE IF NOT EXISTS btth;
USE btth;

CREATE TABLE IF NOT EXISTS Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NULL,
    total_amount DECIMAL(15, 2),
    status VARCHAR(50),
    note TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT 
    *, 
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM 
    Orders
WHERE 

    total_amount BETWEEN 2000000 AND 5000000
    
    AND status <> 'CANCELLED'
    AND (
        note LIKE '%gấp%' 
        OR user_id IS NULL
    )

ORDER BY 
    total_amount DESC
LIMIT 20 
OFFSET 40;

