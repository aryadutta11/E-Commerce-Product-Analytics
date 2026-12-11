# E-commerce Product Analytics

### User Behaviour, Product Interaction & Performance Analysis Using Python, MySQL and Mixpanel

## Project Overview

This project analyses e-commerce behavioural event data to understand user engagement, product interactions, category performance, brand performance and purchase behaviour.

Using Python, MySQL and Mixpanel, the project follows an end-to-end Product Analytics workflow, from data exploration and cleaning to business analysis and actionable recommendations.

## Business Objectives

- Analyse user engagement and behavioural event distribution.
- Understand product views, cart additions, purchases and cart removals.
- Segment users based on recorded activity.
- Compare product category and brand performance.
- Analyse purchase-event activity and recorded product prices.
- Identify behavioural patterns and opportunities for product improvement.

## Dataset Overview

**Source:** Kaggle – E-commerce Behavioural Events Dataset

| Metric | Value |
|---|---:|
| Total Records | 20,000 |
| Unique Users | 18,097 |
| Unique Products | 18,126 |
| Unique Sessions | 20,000 |
| Event Types | 4 |
| Product Categories | 5 |
| Brands | 8 |

**Event Types:**
- `view`
- `cart`
- `purchase`
- `remove_from_cart`

## Tools & Technologies

- **Python:** Data exploration, cleaning, EDA and user segmentation.
- **Pandas & NumPy:** Data manipulation and analysis.
- **Matplotlib & Seaborn:** Data visualisation.
- **MySQL:** Database management and business analysis.
- **MySQL Workbench:** SQL execution and data validation.
- **Mixpanel:** Product analytics and behavioural reporting.

## Project Workflow

1. Data Exploration – Examined dataset structure, columns, event types and user activity.
2. Data Quality Assessment – Checked missing values, duplicates, data types and consistency.
3. Data Cleaning – Standardised and validated data using Python.
4. Exploratory Data Analysis – Analysed event distribution, users, sessions, categories, brands, prices and trends.
5. User Segmentation – Grouped users based on recorded event frequency.
6. SQL Analysis – Performed 15 numbered business analyses using MySQL.
7. Mixpanel Integration – Imported behavioural events through the Mixpanel API.
8. Product Analytics Reporting – Created seven Mixpanel reports.
9. Business Insights – Interpreted findings and developed recommendations.

## Key Findings

- Product views accounted for **70.01%** of all recorded events.
- **90.18%** of users generated only one recorded event.
- Notebooks recorded the highest number of product views.
- Headphones recorded the highest number of purchase events among categories.
- Samsung recorded the highest number of views among brands.
- Apple recorded the highest number of purchase events among brands.
- Sofas generated the highest category-level purchase-value proxy.
- Apple generated the highest brand-level purchase-value proxy.

## SQL Analysis

A total of 15 numbered analyses were performed, covering:

- Event distribution and unique users.
- Overall user engagement.
- User activity segmentation.
- Category and brand performance.
- Price distribution.
- Daily and monthly trends.
- Top viewed and purchased products.
- Purchase-event value analysis.
- User purchase behaviour.
- Category-wise and brand-wise purchase value.

SQL queries are available in:

`SQL/01_Event_Analysis.sql`

## Mixpanel Reports

Seven reports were created:

1. Event Distribution
2. Daily Active Users (DAU)
3. Event Trends Over Time
4. Product Interaction Funnel (Exploratory)
5. Category Performance
6. Brand Performance
7. Purchase Behaviour

Screenshots are available in:

`Mixpanel/Screenshots/`

## Data Limitations

- Each session contains exactly one recorded event.
- Most users have only one recorded event, limiting journey analysis.
- The dataset does not support reliable session-level conversion measurement.
- No order IDs, quantities or verified transaction values are available.
- Purchase-event price is a value proxy, not verified revenue or average order value.
- Genuine A/B testing is unsupported because experiment assignments are unavailable.
- Mixpanel timestamps were shifted forward by 364 days to meet data-retention requirements. Original timestamps were retained for Python and SQL analysis.

## Conclusion

This project demonstrates an end-to-end Product Analytics workflow using Python, MySQL and Mixpanel.

It applies data preparation, behavioural analysis, SQL querying, user segmentation and product analytics reporting to derive business insights and identify opportunities for improving e-commerce product experiences.

**Focus Areas:** Product Analytics | User Behaviour | Event Tracking | SQL | Python | Mixpanel | Business Insights
