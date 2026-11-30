WITH category_region_sales AS (
    SELECT
        customer_region,
        product_category,
        COUNT(*) AS order_count,
        SUM(total_order_value) AS category_revenue
    FROM ecommerce
    GROUP BY customer_region, product_category
),
ranked_categories AS (
    SELECT
        customer_region,
        product_category,
        order_count,
        category_revenue,
        SUM(category_revenue) OVER (
            PARTITION BY customer_region
        ) AS regional_revenue,
        RANK() OVER (
            PARTITION BY customer_region
            ORDER BY category_revenue DESC
        ) AS category_rank
    FROM category_region_sales
)
SELECT
    customer_region,
    product_category,
    order_count,
    category_revenue,
    ROUND(
        100.0 * category_revenue / NULLIF(regional_revenue, 0),
        2
    ) AS regional_revenue_percentage
FROM ranked_categories
WHERE category_rank = 1
ORDER BY customer_region;
