# 06 — Case Study: Member Retention Analysis

## Business Question

Which member segments are most likely to disenroll, and how has retention trended month over month?

## Approach

1. Compute overall retention rate by plan type
2. Break down retention by age group and plan type
3. Track monthly termination trends with month-over-month change
4. Flag counties with below-average retention for outreach prioritization

## Techniques Used

- CTEs for multi-step logic
- Window functions (`LAG`) for month-over-month comparisons
- `FILTER (WHERE ...)` for conditional aggregation
- `CASE` expressions for segment bucketing
- `CROSS JOIN` to compare each county against the overall average
