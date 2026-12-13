
/*
===============================================================================
Purpose:
    Create a Gold Layer view exposing cleaned warehouse information from
    the Silver Layer for analytical reporting and downstream consumption.

Source:      silver.warehouse_info
Destination: gold.warehouse_info

Transformations:
    - No additional transformations are performed.
    - All cleaned warehouse attributes are exposed from the Silver Layer.
===============================================================================
*/

CREATE VIEW gold.warehouse_info AS

SELECT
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
FROM silver.warehouse_info;
