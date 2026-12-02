USE F1_DW;
GO

-- Check sample fact keys and create times
SELECT TOP 10 ResultID_NK, accm_txn_create_time
FROM dbo.FactRaceResult
ORDER BY ResultID_NK;
GO

-- Check updated completion times and process hours
SELECT
    ResultID_NK,
    accm_txn_create_time,
    accm_txn_complete_time,
    txn_process_time_hours
FROM dbo.FactRaceResult
WHERE ResultID_NK BETWEEN 1 AND 10
ORDER BY ResultID_NK;
GO

-- Check calculated hours against expected hours
SELECT
    ResultID_NK,
    accm_txn_create_time,
    accm_txn_complete_time,
    txn_process_time_hours,
    DATEDIFF(HOUR, accm_txn_create_time, accm_txn_complete_time) AS ExpectedHours
FROM dbo.FactRaceResult
WHERE ResultID_NK BETWEEN 1 AND 10
ORDER BY ResultID_NK;
GO

-- Count rows updated with completion time
SELECT COUNT(*) AS CompletedTxnCount
FROM dbo.FactRaceResult
WHERE accm_txn_complete_time IS NOT NULL;
GO
