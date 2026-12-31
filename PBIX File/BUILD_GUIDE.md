# Build the PBIX

1. Paste `Documentation/power_query.m` into a blank query named **Clean** and turn off its load.
2. Reference Clean to make:
   - **FactPurchases**: Customer ID, Item Purchased, Location, Amount, Size, Color, Season, Review Rating, Discount Applied, Payment Method, Previous Purchases
   - **DimCustomer**: Customer ID, Age, Age Group, Gender, Subscription Status, Frequency of Purchases, Customer Segment
   - **DimProduct**: Item Purchased, Category (remove duplicates)
   - **DimLocation**: Location (remove duplicates)
3. Create the three relationships listed in the README.
4. Add the measures from `DAX Measures/measures.dax`.
5. Build one page following `Images/Dashboard_Preview.png` and `Images/LAYOUT.md`. Add Location to the slicers and use a Top N filter of 5 on the state chart. Type the headline, takeaway titles and three actions as shown in the preview.
6. Save as `PBIX File/Shopping_Behavior.pbix` and put screenshots in `Images/`.
