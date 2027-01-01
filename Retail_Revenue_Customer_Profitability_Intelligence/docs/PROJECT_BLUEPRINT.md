# Retail Revenue, Customer & Profitability Intelligence

## Business case
Management wants to understand revenue growth, margin leakage, customer value,
retention, product profitability and operational performance.

## Data model
Customers (1) -> Orders (many) -> Order_Items (many)
Products (1) -> Order_Items (many)

## Power BI pages
### 1. Executive Command Center
KPIs: Revenue, Profit, Margin, Orders, Customers, AOV, MoM Growth, Return Rate.
Charts: monthly revenue/profit, category profitability, region performance,
segment performance. Slicers: date, region, category, segment, channel.

### 2. Customer Intelligence
RFM segment distribution, customer profitability, top customers, at-risk customers,
repeat purchase rate, cohort retention heatmap.

### 3. Product & Pricing Intelligence
Revenue-vs-profit scatter, product/category ranking, Pareto cumulative contribution,
discount-band margin, return rate by category.

### 4. Operations & Management
Region/channel matrix, shipping-time distribution, shipping vs return relationship,
channel profitability, payment mix, management recommendations.

## Tableau story
Build 5 story points:
1. Revenue growth
2. Profitability
3. Customer value and retention
4. Product/pricing decisions
5. Operational recommendations

## Business questions
1. Is revenue growth translating into profit growth?
2. Which categories/products drive profit?
3. Which products are revenue traps?
4. How does discounting affect margin?
5. Who are our highest-value customers?
6. How large is the at-risk customer pool?
7. What does cohort retention look like?
8. Which regions/channels have weak economics?
9. Does shipping time relate to returns?
10. What actions should management prioritize?

## Deliverable standard
Every dashboard should answer a business question. Avoid decorative charts.
Use consistent KPI definitions and document assumptions.