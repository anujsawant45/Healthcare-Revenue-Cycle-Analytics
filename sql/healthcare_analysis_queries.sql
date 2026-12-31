-- 1. Claim Status Summary
SELECT
    Claim_Status,
    COUNT(*) AS Total_Claims,
    SUM(Billed_Amount) AS Total_Billed,
    SUM(Paid_Amount) AS Total_Collected,
    SUM(Outstanding_Amount) AS Total_Outstanding
FROM dbo.HealthcareClaims
GROUP BY Claim_Status;

-- 2. Insurance Provider Analysis
SELECT
    Insurance,
    COUNT(*) AS Total_Claims,
    SUM(Billed_Amount) AS Total_Billed,
    SUM(Paid_Amount) AS Total_Collected,
    SUM(Outstanding_Amount) AS Total_Outstanding
FROM dbo.HealthcareClaims
GROUP BY Insurance
ORDER BY Total_Outstanding DESC;
-- 3. Accounts Receivable Aging Analysis
SELECT
    AR_Aging,
    COUNT(*) AS Total_Claims,
    SUM(Outstanding_Amount) AS Total_Outstanding
FROM dbo.HealthcareClaims
GROUP BY AR_Aging
ORDER BY
    CASE
        WHEN AR_Aging = '0-30 Days' THEN 1
        WHEN AR_Aging = '31-60 Days' THEN 2
        WHEN AR_Aging = '61-90 Days' THEN 3
        WHEN AR_Aging = '90+ Days' THEN 4
    END;

	-- 4. Denial Reasons Analysis
SELECT
    Denial_Reason,
    COUNT(*) AS Denied_Claims,
    SUM(Billed_Amount) AS Total_Denied_Amount
FROM dbo.HealthcareClaims
WHERE Claim_Status = 'Denied'
GROUP BY Denial_Reason
ORDER BY Denied_Claims DESC;

-- 5. Hospital and Department Analysis
SELECT
    Hospital,
    Department,
    COUNT(*) AS Total_Claims,
    SUM(Billed_Amount) AS Total_Billed,
    SUM(Paid_Amount) AS Total_Collected,
    SUM(Outstanding_Amount) AS Total_Outstanding
FROM dbo.HealthcareClaims
GROUP BY Hospital, Department
ORDER BY Total_Billed DESC;

-- 6. Executive Summary
SELECT
    COUNT(*) AS Total_Claims,
    SUM(Billed_Amount) AS Total_Billed,
    SUM(Paid_Amount) AS Total_Collected,
    SUM(Outstanding_Amount) AS Total_Outstanding,
    CAST(
        SUM(Paid_Amount) * 100.0 / NULLIF(SUM(Billed_Amount), 0)
        AS DECIMAL(10,2)
    ) AS Collection_Rate_Percentage
FROM dbo.HealthcareClaims;