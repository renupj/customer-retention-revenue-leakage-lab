# Recommendations and measurement plan

These are hypotheses to test, not proven improvements.

## 1. Improve second-purchase conversion
**Hypothesis:** A timely, category-relevant reminder or service message may encourage a second purchase among first-time buyers.
- Define an eligible group: first completed purchase, consented contact, and no second purchase within the chosen category-specific window.
- Randomly assign eligible customers to treatment and control.
- Primary metric: second completed purchase within 30 days.
- Guardrails: discount cost per incremental repeat order, opt-outs/complaints, contribution margin.
- Do not assume correlation in this synthetic dataset proves the intervention will work.

## 2. Investigate refund and cancellation drivers
**Hypothesis:** Specific categories, channels, or locations may have higher refund/cancellation rates.
- Validate reason codes in a real business system before acting.
- Review product descriptions, stock accuracy, delivery promises, and payment failures where relevant.
- Track refund/cancellation rate per 100 orders and net revenue retained.
- Compare before/after with a control group where possible.

## 3. Review discount effectiveness
**Hypothesis:** Some discount levels may reduce revenue without creating incremental repeat purchases.
- Compare customer groups with similar purchase history and margin.
- Run a randomized discount/no-discount test when commercially and legally appropriate.
- Primary metric: incremental contribution margin, not gross sales.
- Guardrails: repeat purchase rate, average order value, customer complaints.

## 4. Set up a retention-risk review
- Use 60+ days since last completed purchase only as an initial illustrative flag.
- Set category-specific inactivity windows based on real repurchase cycles.
- Prioritize outreach only after validating contact permissions and customer preferences.

## Minimum data needed for a real deployment
Order line items, customer join/first-order date, completed order history, cancellation/refund reason codes, product margin/COGS, campaign exposure, consent status, and a sufficiently long observation window.
