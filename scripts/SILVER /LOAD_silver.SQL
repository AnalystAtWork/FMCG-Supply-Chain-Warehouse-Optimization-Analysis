
/*
===============================================================================
Purpose:
    Load cleaned and transformed warehouse information from the Bronze Layer
    into the Silver Layer.

Transformations:
    - Truncate existing records before loading refreshed data.
    - Calculate warehouse age using the current year.
    - Convert binary indicators into readable True/False values.
    - Convert selected columns into INT using TRY_CONVERT().

Source:      bronze.warehouse_info
Destination: silver.warehouse_info
===============================================================================
*/

TRUNCATE TABLE silver.warehouse_info;

INSERT INTO silver.warehouse_info (
    ware_house_id,
    wh_manager_id,
    wh_owner_type,
    wh_capacity_size,
    wh_est_year,
    wh_age_years,
    location_type,
    zone,
    wh_regional_zone,
    flood_impacted,
    flood_proof,
    electric_supply,
    temp_reg_mach,
    approved_wh_govt_certificate,
    product_wg_ton,
    num_refill_req_l3m,
    dist_from_hub,
    transport_issue_l1y,
    competitor_in_mkt,
    retail_shop_num,
    distributor_num,
    workers_num,
    wh_breakdown_l3m,
    storage_issue_reported_l3m,
    govt_check_l3m
)
SELECT
    Ware_house_ID,
    WH_Manager_ID,
    wh_owner_type,
    WH_capacity_size,
    wh_est_year,
    YEAR(GETDATE()) - wh_est_year,
    Location_type,
    zone,
    WH_regional_zone,
    CASE WHEN flood_impacted = 1 THEN 'True' ELSE 'False' END,
    CASE WHEN flood_proof = 1 THEN 'True' ELSE 'False' END,
    CASE WHEN electric_supply = 1 THEN 'True' ELSE 'False' END,
    CASE WHEN temp_reg_mach = 1 THEN 'True' ELSE 'False' END,
    approved_wh_govt_certificate,
    TRY_CONVERT(INT, product_wg_ton),
    num_refill_req_l3m,
    TRY_CONVERT(INT, dist_from_hub),
    transport_issue_l1y,
    Competitor_in_mkt,
    retail_shop_num,
    distributor_num,
    workers_num,
    wh_breakdown_l3m,
    storage_issue_reported_l3m,
    govt_check_l3m
FROM bronze.warehouse_info;
