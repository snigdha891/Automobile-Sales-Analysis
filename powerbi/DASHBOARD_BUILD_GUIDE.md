# Power BI Dashboard Build Guide

1. Open Power BI Desktop.
2. Select Get Data > Text/CSV.
3. Load `outputs/car_sales_clean.csv` after running the Python scripts.
4. Confirm `saledate` is Date and `sellingprice`/`mmr` are Decimal Number.
5. Create measures from `DAX_measures.txt`.
6. Suggested single-page layout:
   - Top row: Total Revenue, Cars Sold, Average Selling Price, Total Brands.
   - Middle left: Line chart, Axis = saledate (Month), Values = Total Revenue.
   - Middle right: Bar chart, Axis = make, Values = Total Revenue.
   - Bottom left: Bar chart, Axis = state, Values = Cars Sold.
   - Bottom middle: Donut chart, Legend = body, Values = Cars Sold.
   - Bottom right: Bar chart, Axis = model, Values = Total Revenue (Top N = 10).
7. Add slicers for sale_year, make, state, body, transmission.
8. Format currency measures as currency; add clear titles and data labels.
9. Save as `Automobile_Sales_Dashboard.pbix` in this folder.

Note: A Power BI `.pbix` file must be created and saved in Power BI Desktop; this package includes the data, measures, and build instructions, not a fabricated PBIX file.
