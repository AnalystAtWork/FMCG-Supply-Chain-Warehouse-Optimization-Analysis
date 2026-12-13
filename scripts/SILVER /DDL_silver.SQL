
/*
===============================================================================
Purpose:
    Recreate the Silver Layer warehouse_info table.

    This table stores cleaned warehouse-related information, including
    warehouse ownership, capacity, location, infrastructure, operational
    performance, and government compliance details.

    The table is designed to support warehouse-level analysis in the Gold
    Layer and Power BI reporting.
===============================================================================
*/

-- Drop the existing table if it already exists
IF OBJECT_ID('silver.warehouse_info', 'U') IS NOT NULL
    DROP TABLE silver.warehouse_info;

-- Create the Silver Layer warehouse information table
CREATE TABLE silver.warehouse_info
(
    ware_house_id                NVARCHAR(50),
    wh_manager_id                NVARCHAR(50),
    wh_owner_type                NVARCHAR(50),
    wh_capacity_size             NVARCHAR(50),
    wh_est_year                  INT,
    wh_age_years                 INT,
    location_type                NVARCHAR(50),
    zone                         NVARCHAR(50),
    wh_regional_zone             NVARCHAR(50),
    flood_impacted               NVARCHAR(20),
    flood_proof                  NVARCHAR(20),
    electric_supply              NVARCHAR(20),
    temp_reg_mach                NVARCHAR(20),
    approved_wh_govt_certificate NVARCHAR(20),
    product_wg_ton               DECIMAL(10,2),
    num_refill_req_l3m           INT,
    dist_from_hub                DECIMAL(10,2),
    transport_issue_l1y          INT,
    competitor_in_mkt            INT,
    retail_shop_num              INT,
    distributor_num              INT,
    workers_num                  INT,
    wh_breakdown_l3m             INT,
    storage_issue_reported_l3m   INT,
    govt_check_l3m               INT
);
