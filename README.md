# Blinkit Inventory Intelligence

A SQL-based business analytics project that analyzes Blinkit's grocery sales dataset to uncover insights about sales performance, outlet efficiency, customer ratings, product categories, and inventory distribution.

This project demonstrates practical SQL skills by solving real-world business problems through data analysis.

---

## Project Objectives

- Analyze overall sales performance
- Identify top-performing outlets and product categories
- Evaluate customer ratings across different outlet types
- Compare outlet sizes and locations
- Study inventory distribution
- Generate actionable business insights for decision-making

---

## Dataset

- Dataset: Blinkit Grocery Dataset
- Total Records: **8,523**
- Database: **MySQL**

The dataset contains information about:

- Product Categories
- Product Identifiers
- Outlet Information
- Sales
- Customer Ratings
- Item Visibility
- Outlet Size
- Outlet Type
- Outlet Location
- Establishment Year

---

## Tech Stack

- SQL
- MySQL
- Python (Data Import)
- Git
- GitHub

---

## Project Structure

```text
01_Blinkit_Inventory_Intelligence/
│
├── dataset/
│   ├── blinkit_grocery_dataset.csv
│   └── All Queries/
│       ├── query01_top_product_categories.csv
│       ├── ...
│       └── query30_best_overall_outlets.csv
│
├── schema.sql
├── import_data.py
├── solutions.sql
├── business_questions.md
├── insights.md
├── README.md
└── .gitignore
```

---

## Business Questions Covered

This project answers **30 business questions**, including:

- Highest selling product categories
- Best performing outlets
- Sales by outlet type
- Sales by location
- Sales by outlet size
- Customer rating analysis
- Product visibility analysis
- Outlet performance comparison
- Inventory distribution
- Sales contribution by outlet type
- Best overall performing outlets

---

## SQL Concepts Used

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- COUNT()
- SUM()
- AVG()
- ROUND()
- DISTINCT
- LIMIT

---

## Key Insights

- Identified top-performing outlets based on sales.
- Compared sales across outlet sizes and location tiers.
- Analyzed customer ratings across product categories and outlet types.
- Evaluated inventory distribution across outlets.
- Generated business recommendations for inventory optimization and outlet performance.

---

## How to Run

1. Clone the repository.
2. Create the database using `schema.sql`.
3. Import the Blinkit dataset.
4. Execute queries from `solutions.sql`.
5. Review exported CSV files and business insights.

---

## License

This project is intended for educational and portfolio purposes.