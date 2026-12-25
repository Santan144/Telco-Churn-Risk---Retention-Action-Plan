# Telco Churn Risk & Retention Action Plan (Part 2)

An end-to-end customer churn scoring and retention workflow built with **SQL**, **Tableau Public**, and an **executive slide deck** to identify high-risk active accounts and protect **$729,442.80** in annualized revenue.

## How This Connects to Part 1
In **Part 1 (Diagnostic Churn Analysis)**, an analysis of **7,043** telco accounts identified **1,869 churned customers** (representing **~$2.86M** in cumulative lost revenue) and **5,174 retained customers**. That study pinpointed four primary churn drivers: month-to-month contracts, fiber optic internet, electronic check payments, and first-year tenure.

**Part 2 (this project)** operationalizes those findings by taking the **5,174 retained (active) accounts** and turning them into a forward-looking **risk-scoring pipeline, live Tableau dashboard, and prioritized outreach call list**.

## Executive Summary
* **Active Customer Base:** 5,174 retained customers scored into Low, Medium, and High Risk tiers
* **High-Risk Exposure:** 782 customers (15.11% of base)
* **Revenue at Risk:** $60,786.90/month ($729,442.80 annualized)
* **Primary Churn Drivers (among High-Risk accounts):**
  * Month-to-month contracts — **99.62%**
  * Electronic check payments — **88.36%**
  * Fiber optic service — **78.26%**
  * First-year tenure — **57.03%**

## Risk Tier Breakdown
| Risk Tier | Customers | Share | Monthly at Risk | Annualized Run-Rate |
| :--- | ---: | ---: | ---: | ---: |
| Low Risk | 3,096 | 59.84% | $174,406.85 | $2,092,882.20 |
| Medium Risk | 1,296 | 25.05% | $81,792.00 | $981,504.00 |
| High Risk | 782 | 15.11% | $60,786.90 | $729,442.80 |

## Methodology
1. **Flag Drivers:** Created binary flags for the four core churn signals identified in Part 1 (month-to-month contract, electronic check payment, fiber optic service, and first-year tenure).
2. **Sum Risk Score:** Totaled risk flags per active account (0–4 scale).
3. **Assign Tiers:** Grouped accounts into Low, Medium, and High Risk buckets.
4. **Prioritize Outreach:** Exported the High-Risk segment ranked by `MonthlyCharges` descending for immediate retention calls.

## Retention Playbook
1. **Contract Upgrades:** Prioritize moving month-to-month high-risk accounts onto 1-year contracts to lock in retention.
2. **Payment Migration:** Offer auto-pay credits to shift customers off electronic checks and reduce payment friction.
3. **High-Value Outreach:** Work through the exported call-list CSV starting with the highest `MonthlyCharges` accounts first.

## Project Deliverables
* **SQL (`sql/`):** Risk scoring pipeline and aggregated summary exports.
* **Tableau Public Dashboard:** [View Live Dashboard](https://public.tableau.com/views/Telco_Churn_Risk_Action_Plan/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)
* **Executive Slide Deck (`slides/`):** Chart-driven summary of revenue exposure, risk drivers, and the retention playbook.

## Repository Structure
```text
telco-churn-retention/
├── README.md
├── sql/
│   └── risk_scoring.sql
├── data/
│   ├── agg.csv
│   └── high_risk_customer_breakdown_pct.csv
└── slides/
    └── telco_churn_action_plan.pdf
