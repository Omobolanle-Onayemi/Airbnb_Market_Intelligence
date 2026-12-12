# Airbnb Market Intelligence: Listing Distribution, Pricing and Review Activity Dashboard
Airbnb listing, pricing, host performance and review analysis using SQL Server and Power BI.
## 1. Project Overview

This project analyses Airbnb listing and review data from ten cities using SQL Server and Power BI. The aim is to understand listing distribution, property and room types, pricing patterns, host performance indicators and review activity.

The analysis was presented in a four-page interactive Power BI dashboard. It focuses on the information available in the datasets and does not measure bookings, occupancy or revenue.

## 2. Dataset Description

The project uses two datasets supplied by AnalystLab Africa:

- **Listings.csv:** 279,712 records and 33 columns.
- **Reviews.csv:** 5,373,143 records and 4 columns.

The datasets cover ten cities: Bangkok, Cape Town, Hong Kong, Istanbul, Mexico City, New York, Paris, Rio de Janeiro, Rome and Sydney.

The raw data files are not included in this repository.

## 3. Tools Used

- SQL Server and SQL Server Management Studio
- Power BI Desktop
- Power Query
- DAX
- Excel
- Microsoft Word

## 4. Data Preparation

I checked the datasets for missing values, duplicate records, inconsistent formats and unusual values. I also checked the data types and reviewed the listing and review identifiers.

The listing IDs were unique. There were 160 repeated review IDs, so I investigated them rather than deleting them. The combination of listing ID and review ID was unique.

Listings and Reviews were related on `listing_id` (one to many). All reviews matched a listing, and 86,156 listings have no reviews.

Host response and acceptance rates were converted from text to decimal values in Power Query. The 113 listings with a price of zero were excluded from pricing analysis but retained in the overall listing count.

The district field is recorded only for New York, so neighbourhood was used for location analysis across the cities. Median prices and percentiles were used to reduce the effect of unusually high prices.

## 5. Dashboard Pages

The Power BI dashboard contains four pages:

1. **Airbnb Market Overview:** Shows total listings, number of cities, listing distribution by city, room type and property type.
2. **Pricing & Property Analysis:** Examines listing prices, room types and accommodation capacity. Price comparisons are made within each city because the listings use local currencies.
3. **Host Performance Analysis:** Shows host counts, listings per host, response and acceptance indicators, and superhost information.
4. **Review Activity & Listing Scores:** Shows review activity over time, review distribution and available listing ratings.

**Using the Pricing page:** select one city in the City slicer. The room type and accommodates charts then show prices for the selected city only. With no city selected they combine prices from different currencies and are not meaningful.
## Dashboard Preview

### Airbnb Market Overview
![Airbnb Market Overview](https://github.com/Omobolanle-Onayemi/Airbnb_Market_Intelligence/blob/main/Dashboard%20Screenshot/Airbnb%20Market%20Overview%20Dashboard.png)

### Pricing & Property Analysis
![Pricing & Property Analysis](https://github.com/Omobolanle-Onayemi/Airbnb_Market_Intelligence/blob/main/Dashboard%20Screenshot/Pricing%20%26%20Property%20Analysis%20Dashboard.png)

### Host Performance Analysis
![Host Performance Analysis](https://github.com/Omobolanle-Onayemi/Airbnb_Market_Intelligence/blob/main/Dashboard%20Screenshot/Host%20Performance%20Analysis%20Dashboard.png)

### Review Activity & Listing Scores
![Review Activity & Listing Scores](https://github.com/Omobolanle-Onayemi/Airbnb_Market_Intelligence/blob/main/Dashboard%20Screenshot/Review%20Activity%20%26%20Listing%20Score%20Dashboard.png)

## 6. Key Findings

- Paris has the highest number of listings, with 64,690.
- Entire apartments are the most common property type, with 138,989 listings.
- Entire places account for 65.1% of listings, while private rooms account for 31.1%.
- Paris, New York and Sydney together account for 48.4% of all listings (135,332 out of 279,712). Hong Kong has the fewest listings, with 7,087.
- In every city, the median price of an entire place is higher than that of a private room, ranging from 1.2 to 2.6 times higher. In New York, the medians are 140 and 60 respectively.
- There are 182,024 hosts, with an average of 1.54 listings per host. About 82.5% of hosts have only one listing.

**Pricing note:** Prices are recorded in local currencies. Comparisons between cities using raw price values are therefore not appropriate.

## 7. Validation

Total listings (279,712), total reviews (5,373,143) and total hosts (182,024) were checked against SQL queries and matched the dashboard. Details are in the validation evidence document in the project Google Drive folder.

## 8. Limitations

- Prices are recorded in local currencies, and no currency conversion was available.
- The datasets do not contain booking, occupancy, revenue or profit information.
- Review comments are not included, so review sentiment could not be analysed.
- Host response rate is missing for about 46% of listings and acceptance rate for about 40%.
- Review scores are available for about two thirds of listings.
- The review data covers 16 November 2008 to 1 March 2021, and the final month is incomplete.

## 9. Project Files

The repository contains the SQL script, KPI definitions and dashboard screenshots.

The executive summary, data quality assessment, validation evidence and Power BI file (Airbnb.pbix) are in the project Google Drive folder: [Google Drive folder](https://drive.google.com/drive/folders/1g81LcuwVQszvjQakzfeKkqrENtd56ZTk?usp=sharing).

The Power BI file (Airbnb.pbix) is too large for GitHub and is available in the project Google Drive folder: [https://drive.google.com/drive/folders/1g81LcuwVQszvjQakzfeKkqrENtd56ZTk?usp=sharing]


## 10. Conclusion

This project helped me practise data cleaning, SQL analysis, data modelling and dashboard development. It also provided insights into Airbnb listing distribution, pricing patterns, host indicators and review activity across the ten cities.
