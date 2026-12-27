SELECT "Hospital Ownership", COUNT(DISTINCT "Facility ID"), 
SUM(Tot_Dschrgs), 
-- grab the weighted averages of billed hospital charges and medicare payments
ROUND(SUM(Avg_Submtd_Cvrd_Chrg * Tot_Dschrgs) / SUM(Tot_Dschrgs), 2),
ROUND(SUM(Avg_Mdcr_Pymt_Amt * Tot_Dschrgs) / SUM(Tot_Dschrgs) , 2)
FROM hospital_info
INNER JOIN inpatient_billing
ON "Facility ID" = "Rndrng_Prvdr_CCN"
GROUP BY "Hospital Ownership";