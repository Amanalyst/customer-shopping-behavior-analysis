# Customer Shopping Behavior Analysis

## Project Overview

This is an end-to-end Data Analytics project where I analyzed customer shopping behavior using Python, MySQL, SQL, and Power BI.

The goal of this project was to understand customer purchasing patterns, identify revenue trends, analyze customer segments, and build an interactive dashboard for business insights.

---

## Tools Used

* Python (Pandas)
* MySQL
* Power BI

---

## Project Workflow

1. Imported and explored the dataset using Python.
2. Cleaned and prepared the data using Pandas.
3. Loaded the cleaned data into MySQL.
4. Performed business analysis using SQL queries.
5. Built an interactive dashboard in Power BI.
6. Generated business insights from the dashboard.

---

## Dashboard Preview

![Dashboard](dashboard.png)

---

## Key Analysis Performed

### Python Data Cleaning & Preparation

The dataset was processed and prepared for analysis using Python (Pandas).

#### Data Loading

* Imported the dataset using Pandas.
* Loaded the CSV file into a DataFrame for analysis.

#### Initial Data Exploration

* Used `df.info()` to understand data types and dataset structure.
* Used `df.describe()` to generate summary statistics.

#### Missing Data Handling

* Checked for missing values across all columns.
* Imputed missing values in the `review_rating` column using the median rating of each product category.

#### Column Standardization

* Renamed column names to `snake_case` format for better readability and consistency.

#### Feature Engineering

* Created an `age_group` column by grouping customers into age categories.
* Created a `purchase_frequency_days` column for customer purchase frequency analysis.

#### Data Consistency Check

* Verified whether `discount_applied` and `promo_code_used` contained duplicate information.
* Removed the `promo_code_used` column after confirming redundancy.

#### Database Integration

* Connected Python to MySQL using SQLAlchemy.
* Loaded the cleaned DataFrame into MySQL for SQL-based business analysis and reporting.

---

### SQL

The following business questions were analyzed:

1. Revenue by Gender

  <img width="292" height="53" alt="image" src="https://github.com/user-attachments/assets/9a0a14a9-66f3-474f-85bd-a27818f43c2a" />


2. High-Spending Discount Customers

  <img width="701" height="225" alt="image" src="https://github.com/user-attachments/assets/fbd4e592-60cd-4d8f-9ee3-30ee5492cdf5" />


3. Highest Rated High-Sales Products

  <img width="288" height="193" alt="image" src="https://github.com/user-attachments/assets/d89e0233-1f0a-4799-8379-dd077b0b5a53" />


4. Shipping Type vs Spending

  <img width="316" height="124" alt="image" src="https://github.com/user-attachments/assets/14e18cbc-c481-4204-a3f1-216e296cc412" />


5. Subscriber vs Non-Subscriber Revenue

  <img width="347" height="54" alt="image" src="https://github.com/user-attachments/assets/c2a4e633-7d16-4635-a68f-5a9ebed090b3" />


6. Products Most Frequently Purchased with Discounts

  <img width="190" height="107" alt="image" src="https://github.com/user-attachments/assets/b3b81423-ec76-4a9f-baf9-a85fb040d417" />


7. Customer Segmentation (New/Returning/Loyal)

  <img width="326" height="71" alt="image" src="https://github.com/user-attachments/assets/a16e6f9f-06e6-4c6e-8392-83e56658f6f8" />


8. Repeat Buyers vs Subscription Status

  <img width="198" height="52" alt="image" src="https://github.com/user-attachments/assets/30129c00-5c67-43f3-8544-91cf83146a31" />


9. Highest Revenue Categories

  <img width="239" height="88" alt="image" src="https://github.com/user-attachments/assets/42841f38-4c78-42d5-8809-892acce8eeb1" />


10. Seasonal Revenue Analysis

  <img width="303" height="85" alt="image" src="https://github.com/user-attachments/assets/573a60e1-ebeb-4863-8467-e76c34096c97" />


11. Review Rating vs Purchase Amount
  <img width="223" height="241" alt="image" src="https://github.com/user-attachments/assets/65aadbc3-0ba5-49fd-86bb-6d5e184b10e8" />


---

## Key Insights

* Clothing generated the highest revenue.
* Non-subscribers contributed most of the revenue.
* Loyal customers generated the highest revenue.
* Revenue remained fairly consistent across seasons.
* Male customers contributed more revenue compared to female customers.

---

## Business Recommendations

### Increase Subscriber Conversion

Introduce exclusive offers, loyalty rewards, and member-only benefits to encourage high-value non-subscribers to become subscribers.

### Strengthen Customer Retention

Since loyal customers generate the majority of revenue, focus on retention programs, personalized promotions, and customer engagement strategies.

### Invest More in High-Performing Categories

Allocate more marketing budget and inventory resources to the Clothing category, which generated the highest revenue.

### Target High-Value Customer Segments

Use customer segmentation to identify and target loyal and high-spending customers with personalized campaigns.

### Optimize Discount Strategy

Products such as Pants, Sweaters, and Coats showed strong performance when discounts were applied. Targeted promotions can improve sales while maintaining profitability.

### Improve Product Ratings and Customer Experience

Higher-rated products generally achieved stronger sales performance. Encouraging customer reviews and improving product quality can help increase revenue.

---

## Author

Aman Khokher

Aspiring Data Analyst
