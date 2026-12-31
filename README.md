# Customer Shopping Behavior Analysis
![Customer Shopping Behaviour dashboard](Images/dashboard.png)

**Tools:** Power BI, Power Query, DAX

## Business Problem
Which customers and products drive sales, and where could a retailer improve loyalty and offers?

## Data Source
`Dataset/shopping_behavior.csv`: the file supplied for this project (ihttps://www.kaggle.com/datasets/wardabilal/customer-shopping-behaviour-analysis). 3,900 rows, 3,900 customers, one purchase record each.

**Limits:** there are no order dates, costs or order history rows, so trends, growth and profit cannot be measured.

## Data Cleaning
- Checked for duplicates and missing values: none found.
- Set data types and renamed Purchase Amount.
- Merged Fortnightly into Bi-Weekly, and Every 3 Months into Quarterly.
- Added Age Group and Customer Segment (the segment cut-offs are our choice).

## Data Model
Star schema with single-direction, one-to-many relationships:
- DimCustomer[Customer ID] to FactPurchases[Customer ID] (one row per customer here)
- DimProduct[Item Purchased] to FactPurchases[Item Purchased]
- DimLocation[Location] to FactPurchases[Location]

## DAX
Sales, purchases, average purchase, sales share, rating, previous purchases, subscription rate, discount rate and loyal customer share. See `DAX Measures/measures.dax`.

## Dashboard
One page: KPI cards, sales breakdowns, customer segments and three insights. See `PBIX File/BUILD_GUIDE.md`.

## Insights
Totals: $233,081 sales, $59.76 average purchase, 3.75 average rating.

| What happened | Why | What to do next |
|---|---|---|
| Clothing is 44.7% of sales and Accessories 31.8%. | Volume: they have far more purchases (1,737 and 1,240). Average amounts are similar across categories (about $57 to $60). | Keep these well stocked; test cross-selling Outerwear (7.9%). |
| Male customers give 67.7% of sales. | There are more of them (2,652 of 3,900). Women average slightly more per purchase ($60.25 vs $59.54). | Find out whether women are under-reached or under-sampled. |
| No female customer has a discount or subscription. | The data does not say why. It may be an eligibility rule or a data collection fault. | Verify this before any campaign decision. |
| Subscribers (27% of customers) average $59.49 per purchase, non-subscribers $59.87. | No meaningful spending gap is visible. Every subscriber also has a discount, so the two effects cannot be separated. | Test subscription benefits with a control group. |
| Discounted purchases average $59.28, others $60.13. | The data shows no basket lift; it cannot show whether discounts created extra purchases. | Test discounts and track frequency and margin. |
| 49.6% of customers have 26 or more previous purchases. | Not explained by this data. | Offer loyalty rewards, and nudge the 784 newer customers (1 to 10). |
| Fall sales are highest ($60,018), Summer lowest ($55,777). | Fall has the highest average purchase ($61.56). This is not a time trend. | Test a Summer promotion. |

## Business Impact
The dashboard helps managers choose products to prioritise, spot gaps in the loyalty programme and design tests. No business impact has been measured yet.
