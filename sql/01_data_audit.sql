-- Data audit: Connect two tables by their IDs and identify what percentage of hospitals in billing data show up in hospital data. Based on result, choose to skip unmatched rows using INNER JOIN.

-- 145,879 rows from inpatient_billing.
SELECT COUNT(*) FROM inpatient_billing;

-- How many unique hospitals in inpatient_billing are missing a profile in hospital_info (52 hospitals).
SELECT COUNT(DISTINCT Rndrng_Prvdr_CCN) FROM inpatient_billing
LEFT JOIN hospital_info ON Rndrng_Prvdr_CCN = "Facility ID"
WHERE "Facility ID" IS NULL;

-- How many billing records from inpatient_billing are missing from hospital_info (492 rows).
SELECT COUNT(*) FROM inpatient_billing
LEFT JOIN hospital_info ON Rndrng_Prvdr_CCN = "Facility ID"
WHERE "Facility ID" IS NULL;

-- Given that only 492 out of 145,879 rows is about 0.34%, skip those rows using INNER JOIN (145,387 matched rows).
SELECT COUNT(*) FROM inpatient_billing
INNER JOIN hospital_info ON Rndrng_Prvdr_CCN = "Facility ID";
