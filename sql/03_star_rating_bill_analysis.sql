SELECT "Hospital overall rating", 
"Facility Name",
 "State",
 "Facility ID",
 -- Grab the weighted average of hospital charges and medicare payments by discharge, grab the markup ratio as total charges divided by total medicare payments
 ROUND(SUM(Avg_Submtd_Cvrd_Chrg * Tot_Dschrgs) / SUM(Tot_Dschrgs), 2),
 ROUND(SUM(Avg_Mdcr_Pymt_Amt * Tot_Dschrgs) / SUM(Tot_Dschrgs), 2),
 ROUND(SUM(Avg_Submtd_Cvrd_Chrg * Tot_Dschrgs) / SUM(Avg_Mdcr_Pymt_Amt * Tot_Dschrgs), 2)
 FROM hospital_info
 INNER JOIN inpatient_billing
 ON "Facility ID" = "Rndrng_Prvdr_CCN"
 WHERE "Hospital overall rating" != 'Not Available'
 -- One row per hospital and sort in DESC manner
 GROUP BY "Facility ID", "Facility Name", "State", "Hospital overall rating"
 ORDER BY "State", "Hospital overall rating" DESC;