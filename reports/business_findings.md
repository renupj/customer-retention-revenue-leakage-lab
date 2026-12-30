# Business findings (simulated case study)

## Executive summary
This analysis uses 6,200 simulated transactions from 2025 across 869 synthetic customers. It is designed to demonstrate how an analyst could investigate repeat purchasing and revenue leakage proxies. These are not findings about a real retailer.

## Observed metrics in this generated dataset
- Gross order value: ₹13,989,654.02
- Net revenue retained after discounts and refunds (cancelled orders contribute zero): ₹11,748,458.06
- Discounts recorded: ₹1,245,118.37
- Refunds recorded: ₹531,542.64
- Gross value of cancelled orders: ₹509,824.20
- Repeat-customer share among customers with at least one completed order: 89.5%
- Customers flagged by the 60+ day inactivity proxy: 327

## Interpretation cautions
1. Discounts, refunds, and cancellations are separate diagnostic components; do not simply add them and call the result recoverable profit.
2. A customer inactive for 60+ days is only an at-risk proxy. The appropriate inactivity window depends on the retailer's normal repurchase cycle.
3. The dataset is synthetic and intentionally suitable for practicing SQL, Python and business reasoning. It does not prove that discounts or any channel caused retention or churn.
4. The data has no acquisition cost, margin/COGS, customer service contacts, cancellation reasons, or verified churn labels. Customer lifetime value and causal ROI cannot be established.

## Questions to investigate
- Which cohorts return for a second completed purchase?
- Which categories and channels have higher refund/cancellation rates?
- How concentrated are discounts and refunds across segments/categories?
- Which customers meet the inactivity-risk proxy?
- What targeted tests could reduce avoidable refunds/cancellations without harming profitable repeat purchasing?
