WITH monthly_electronics AS (
    SELECT
        customer_region,
        DATE_TRUNC('month', order_date) AS order_month,
        COUNT(*) AS orders,
        SUM(total_order_value) AS monthly_revenue
    FROM ecommerce
    WHERE product_category = 'Electronics'
    GROUP BY customer_region, DATE_TRUNC('month', order_date)
),

monthly_growth AS (
    SELECT
        customer_region,
        order_month,
        orders,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            PARTITION BY customer_region
            ORDER BY order_month
        ) AS previous_month_revenue
    FROM monthly_electronics
)

SELECT
    customer_region,
    order_month,
    orders,
    monthly_revenue,
    previous_month_revenue,
    monthly_revenue - previous_month_revenue AS revenue_change,
    ROUND(
        100.0 * (monthly_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0),
        2
    ) AS growth_percentage
FROM monthly_growth
ORDER BY customer_region, order_month;
