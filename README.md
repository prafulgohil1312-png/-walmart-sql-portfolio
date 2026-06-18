# 🛒 Walmart Sales Data — SQL Portfolio Project

**Analyst:** Praful Gohil  
**Tool:** MySQL  
**Dataset:** [Walmart Sales Dataset — Kaggle](https://www.kaggle.com/)  
**Domain:** Retail Analytics  

---

## 📌 Project Overview

This project analyzes 5,000+ Walmart retail transactions to uncover actionable business insights across:
- 📊 Revenue Performance
- 👥 Customer Behavior & Segmentation
- 📦 Inventory & Stockout Management
- 💳 Payment Method Trends
- 🏆 Customer Loyalty Analysis

All analysis was performed using **MySQL** with advanced SQL techniques including **CTEs, Subqueries, Aggregations, and Window Functions.**

---

## 📊 Key Metrics at a Glance

| Metric | Value |
|--------|-------|
| 💰 Total Revenue | $15.26 Million |
| 🧾 Total Transactions | 5,000+ |
| 🏆 Top Product | TV — $2.04M |
| 👤 Top Customer | ID 9835 — $25,862 |
| 📅 Peak Sales Day | Thursday & Monday |
| 💳 Most Used Payment | Credit Card (1,281 transactions) |

---

## 🔍 Analysis Performed

### 1️⃣ Total Revenue
- Calculated overall revenue baseline = **$15.26 Million**

### 2️⃣ Revenue by Product
- TV generates highest revenue at **$2.04M**
- Laptop underperforms at **$1.70M** despite similar pricing

### 3️⃣ Category Contribution %
- Electronics contributes **52%** of total revenue
- Appliances contributes **48%** — balanced performance

### 4️⃣ Product Contribution %
- TV leads at **13.43%** contribution
- Laptop lags at **11.20%** — needs promotional support

### 5️⃣ Top 10 Customers by Revenue
- Customer 9835 is highest value at **$25,862**
- Top 10 customers identified for VIP retention strategy

### 6️⃣ Bottom 10 Customers by Revenue
- Lowest customer revenue = **$50.10**
- Feedback campaign recommended to improve engagement

### 7️⃣ Inventory & Stockout Analysis ⭐ KEY FINDING
- **Monday & Thursday** = Peak sales but stockouts occurring
- **Friday** = Surplus inventory but lowest sales
- **Recommendation:** Reallocate Friday inventory to Monday/Thursday

### 8️⃣ Customer Order Frequency vs Revenue
- High frequency ≠ High value
- Customer 9835 (4 orders) beats Customer 5067 (5 orders) in revenue
- Two separate retention strategies identified

### 9️⃣ Payment Method Analysis
- All 4 methods balanced — Credit Card leads marginally
- No single method dominates — support all equally

### 🔟 Customer Loyalty Level Analysis
- **Platinum** leads in count (1,299) and revenue ($4.01M)
- **Gold tier** double underperforms — lowest count AND lowest revenue
- **Recommendation:** Silver-to-Gold upgrade campaign needed

---

## 💡 Key Business Recommendations

| Finding | Recommendation |
|---------|----------------|
| TV drives highest revenue (13.43%) | Promote TV bundles and accessories |
| Laptop underperforms (11.20%) | Run targeted promotions on Laptop |
| Monday & Thursday stockouts | Increase inventory by 20-30% on peak days |
| Friday oversupply | Reduce Friday inventory, reallocate to Mon/Thu |
| Customer 9835 highest value | VIP treatment, exclusive offers |
| Gold loyalty tier underperforms | Silver-to-Gold upgrade campaign |
| All payment methods balanced | Maintain all 4 payment options equally |

---

## 🛠️ Tools & Skills Used

- **MySQL** — Data querying and analysis
- **CTEs** — Complex multi-step calculations
- **Subqueries** — Dynamic total calculations
- **Aggregations** — SUM, COUNT, GROUP BY
- **Power BI** — Dashboard visualization (separate project)

---

## 📁 Files in this Repository

| File | Description |
|------|-------------|
| `walmart_analysis.sql` | All SQL queries with business insights |
| `README.md` | Project overview and findings |

---

*Dataset Source: Kaggle | Analyst: Praful Gohil | Tool: MySQL*
