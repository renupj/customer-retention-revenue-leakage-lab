# Data dictionary

**Source:** Fully simulated synthetic transaction data generated for this portfolio case study (seed 20261230). It is not company/customer data and contains no real personal information.

| Field | Meaning |
|---|---|
| order_id | Synthetic unique order identifier |
| customer_id | Synthetic customer identifier |
| order_date | Order date (2025) |
| city | Simulated operating city |
| customer_segment | Simulated customer segment |
| sales_channel | App, website, or store |
| product_category | Product category |
| gross_order_value | Order value before discount/refund |
| discount_amount | Discount applied to the order |
| refund_amount | Amount refunded; zero unless refunded |
| order_status | Completed, Refunded, or Cancelled |
| net_revenue | Revenue retained after discounts/refunds; cancelled orders contribute zero |

## Important definitions
- **Repeat customer:** customer with at least two completed orders during the analysis period.
- **At-risk customer (proxy):** customer whose last completed purchase is more than 60 days before the dataset end date. This is a portfolio rule, not a proven churn label.
- **Revenue leakage proxy:** discounts plus refunds plus cancelled order value. This is a diagnostic measure, not audited accounting leakage. Discount cost is not automatically avoidable loss.
- **Retention:** measured using repeat-purchase and cohort-return metrics. Without customer contact, acquisition cost, and longer history, true churn/LTV cannot be calculated.
