
WITH joindata AS (
    SELECT
        cust.c_custkey,
        cust.c_mktsegment,
        ordr.o_orderdate,
        ordr.o_orderkey,
        ordr.o_orderstatus,
        ordr.o_totalprice
    FROM {{ ref('src_customers') }} AS cust
    INNER JOIN {{ ref('src_orders') }} AS ordr
        ON cust.c_custkey = ordr.o_custkey
)

SELECT
    c_mktsegment,
    SUM(o_totalprice) AS total_revenue
FROM joindata
GROUP BY c_mktsegment
ORDER BY total_revenue DESC
LIMIT 1