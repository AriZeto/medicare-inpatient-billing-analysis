# Medicare Inpatient Billing & Hospital Quality Analysis

This project looks at CMS Medicare inpatient billing data alongside hospital ownership and star ratings. I wanted to see how much hospitals bill compared to what Medicare actually pays, and whether that gap changes by ownership type, rating, or state.

## Interactive Dashboard
**[View the U.S. Hospital Inpatient Billing & Quality Analysis on Tableau Public](https://public.tableau.com/views/UnitedStatesHospitalInpatientBillingQualityAnalysis/HospitalInpatientBillingQualityDashboard?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

![U.S. Hospital Inpatient Billing & Quality Analysis Dashboard](images/dashboard_visual.png)

## Data
* **Inpatient billing** (145,879 rows across 2,906 hospitals): [CMS Medicare Inpatient Hospitals - by Provider and Service](https://data.cms.gov/provider-summary-by-type-of-service/medicare-inpatient-hospitals/medicare-inpatient-hospitals-by-provider-and-service)
* **Hospital info** (5,435 hospitals, ownership type, CMS star rating, location): [CMS Hospital General Information](https://data.cms.gov/provider-data/dataset/xubh-q36u)

*(Note: Raw CSV files are excluded from this repository via `.gitignore`. To reproduce the analysis, download the files above and place them in `data/raw/`)*

## What I Did
1. **SQLite:** Loaded both datasets, joined them, and checked that the join matched properly without losing rows unexpectedly. Wrote queries to group the data by ownership type and star rating, then exported the summary CSVs.
2. **Excel (`hospital_bill_analysis.xlsx`):** Used those CSVs to make summary tables, a PivotTable, and charts comparing billed charges, Medicare payments, and markup ratios.
3. **Tableau Public:** Built an interactive 2x2 dashboard combining ownership billing disparities, markup ratios by ownership, billing across 1-5 star ratings, and a state-level markup ratio map.

## Findings

### Hospital Ownership (`02_ownership`)

| Hospital Ownership | Hospitals | Total Discharges | Avg Billed Charge | Avg Medicare Payment | Markup Ratio | Payment to Charge |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| Proprietary | 561 | 611,483 | $133,866 | $13,216 | 10.13 | 9.87% |
| Physician | 58 | 28,633 | $112,091 | $17,805 | 6.30 | 15.88% |
| Voluntary non-profit - Other | 229 | 352,613 | $106,786 | $17,079 | 6.25 | 15.99% |
| Government - Federal | 15 | 14,535 | $98,287 | $15,820 | 6.21 | 16.10% |
| Government - Hospital District or Authority | 196 | 314,251 | $89,277 | $15,163 | 5.89 | 16.98% |
| Voluntary non-profit - Private | 1,433 | 3,016,444 | $84,517 | $15,143 | 5.58 | 17.92% |
| Voluntary non-profit - Church | 194 | 372,647 | $77,057 | $14,588 | 5.28 | 18.93% |
| Government - State | 38 | 116,043 | $109,817 | $21,281 | 5.16 | 19.38% |
| Government - Local | 127 | 112,077 | $69,008 | $15,608 | 4.42 | 22.62% |
| Tribal | 3 | 406 | $19,126 | $13,876 | 1.38 | 72.55% |

* For-profit (proprietary) hospitals have the highest markup at 10.13. They bill $133,866 on average while Medicare pays $13,216.
* Private non-profits make up most of the volume (1,433 hospitals and over 3 million discharges) with a 5.58 markup.
* Tribal hospitals have the lowest markup (1.38), though there are only 3 hospitals in the data.

![Avg Billed Charge vs Avg Medicare Payment by Hospital Ownership](images/ownership_billing.jpg)

### Star Ratings (`03_Star_Summary`)

*2,632 hospitals total (excludes a total of 274 hospitals without a CMS star rating)*

| Star Rating | Hospitals | Avg Billed Charge | Avg Medicare Payment | Avg Markup Ratio |
| :--- | :---: | :---: | :---: | :---: |
| 1 | 168 | $77,452 | $14,423 | 5.62 |
| 2 | 565 | $79,234 | $13,362 | 6.00 |
| 3 | 839 | $68,189 | $13,008 | 5.42 |
| 4 | 772 | $70,957 | $13,048 | 5.40 |
| 5 | 288 | $76,711 | $14,217 | 5.39 |
| **Grand Total** | **2,632** | **$72,895** | **$13,318** | **5.55** |

* 5-star hospitals have the lowest average markup (5.39), while 2-star hospitals have the highest billed charge ($79,234) and markup (6.00).
* Medicare payments stay fairly flat across ratings ($13,008 to $14,423), even though billed charges vary by over $11,000.
* Most hospitals fall in the middle, with 3-star and 4-star making up about 61% of the sample.

![Avg Billed Charge vs Avg Medicare Payment by Star Rating](images/star_rating_billing.jpg)

### State Markup Ratios
* Depending on the state, hospitals bill anywhere from 1.21x to 10.39x what Medicare pays on average.
