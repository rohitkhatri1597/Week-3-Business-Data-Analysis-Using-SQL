# Business Insights — Week 3 SQL Analysis

Analysis of **15 customers** and **30 sales transactions** across 2026 totaling **₹492,360.55** in net revenue (82 total units sold).

## Key Business Findings

1. **Electronics and Office Drive Over 90% of Revenue:**
   - **Electronics** leads with **₹244,513.25** (49.7% of total revenue) across 12 orders (average order value ₹20,376.10).
   - **Office** ranks second with **₹201,286.80** (40.9% of total revenue) across just 7 orders, showing the highest average order value at **₹28,755.26**.
   - Together, Electronics and Office generate **90.5%** of total business revenue.

2. **Corporate Accounts Are the Core Revenue Engine (`INNER JOIN` Insight):**
   - Joining `customers` and `sales` reveals that the **Corporate** segment (4 customers, 8 orders) accounts for **₹301,704.65** (**61.3%** of total revenue) with an average order value of **₹37,713.08**.
   - Focusing retention and bulk-pricing offers on Corporate and Small Business buyers will deliver the fastest revenue lift.

3. **Top 3 Metro Markets Dominate Regional Sales (`INNER JOIN` Insight):**
   - **Bengaluru** (₹126,472.85), **Delhi** (₹101,083.65), and **Mumbai** (₹84,302.45) lead city-level revenue, driven primarily by multi-unit Corporate and Small Business purchases of monitors, standing desks, and ergonomic chairs.

4. **Payment Preferences Split by Ticket Size:**
   - **UPI** handles the highest transaction count (**12 orders**, ₹68,944.20), making it the go-to channel for everyday consumer purchases.
   - **Credit Card** generates the largest revenue share (**₹249,657.00** across 9 orders), followed closely by Net Banking for bulk B2B orders.

5. **High-Value Orders Concentrate Revenue (`WHERE` Filter):**
   - Filtering for orders with `net_sales_inr >= 15,000` isolates **12 high-value orders** that account for the majority of total revenue.
