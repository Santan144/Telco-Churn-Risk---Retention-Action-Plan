# Telco Churn Risk & Retention Action Plan (Part 2)

**[View Interactive Dashboard on Tableau Public](https://public.tableau.com/views/Telco_Churn_Risk_Action_Plan/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

![Telco Churn Risk Dashboard](assets/dashboard_preview.png)

An end-to-end customer churn scoring and retention workflow built with **SQL**, **Tableau Public**, and an **executive slide deck** to identify high-risk active accounts and protect **$729,442.80** in annualized revenue.

## Series Context (Part 1 -> Part 2)
- **Part 1 — Diagnostic Analysis:** [Telco Customer Churn — Executive Case Study](https://github.com/Santan144/telco-customer-churn-analysis) audited **7,043** accounts (**1,869** churned / **~$2.86M** cumulative lost revenue; **5,174** retained) and surfaced the four core churn drivers.
- **Part 2 — Action Plan (This Repo):** Scores the **5,174** active accounts into risk tiers, sizes exposure, and packages the retention playbook.

## Executive Summary
- **Active Customer Base:** 5,174 retained accounts scored into Low, Medium, and High Risk tiers.
- **High-Risk Exposure:** 782 customers (**15.11%** of active base).
- **Revenue at Risk:** **$60,786.90/month** (**$729,442.80** annualized).
- **Primary Churn Drivers (among High-Risk accounts):**
  - Month-to-month contracts — **99.62%**
  - Electronic check payments — **88.36%**
  - Fiber optic service — **78.26%**
  - First-year tenure — **57.03%**

## Risk Tier Breakdown
| Risk Tier | Customers | Share | Monthly at Risk | Annualized Run-Rate |
| :--- | ---: | ---: | ---: | ---: |
| Low Risk | 3,096 | 59.84% | $174,406.85 | $2,092,882.20 |
| Medium Risk | 1,296 | 25.05% | $81,792.00 | $981,504.00 |
| High Risk | 782 | 15.11% | $60,786.90 | $729,442.80 |

## Methodology
1. **Flag Drivers:** Created binary flags for the four core churn signals from Part 1 (month-to-month contract, electronic check payment, fiber optic service, and first-year tenure).
2. **Sum Risk Score:** Totaled risk flags per active account (0–4 scale).
3. **Assign Tiers:** Grouped accounts into Low, Medium, and High Risk buckets.
4. **Prioritize Outreach:** Ranked the High-Risk segment by `MonthlyCharges` descending for retention outreach.

## Retention Playbook
1. **Contract Upgrades:** Prioritize moving month-to-month high-risk accounts onto 1-year contracts to lock in retention.
2. **Payment Migration:** Offer auto-pay credits to shift customers off electronic checks and reduce payment friction.
3. **High-Value Outreach:** Work through the prioritized call list starting with the highest `MonthlyCharges` accounts first.

## Project Deliverables
- **SQL (`sql/`):** Risk scoring queries and tiering logic.
- **Tableau Public Dashboard:** Live scoreboard and driver breakdown (`Telco_Churn_Risk_Action_Plan`).
- **Executive Slide Deck (`slides/`):** Chart-driven summary of revenue exposure, risk drivers, and the retention playbook.

## Repository Structure
```text
├── README.md
├── assets/
│   └── dashboard_preview.png
├── slides/
│   └── telco_churn_action_plan.pdf
└── sql/
    └── risk_scoring.sql
