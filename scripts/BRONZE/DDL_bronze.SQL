
/*
===============================================================================
Purpose:
    Create a Bronze Layer table for the FMCG Supply Optimization project.

    The table stores raw data imported from the FMCG dataset. All columns
    are initially defined as VARCHAR(MAX) to preserve the original source
    values and allow data validation and type conversion in the Silver Layer.

    If the table already exists, it is dropped and recreated.

===============================================================================
*/

-- Drop the existing table to allow a fresh raw data load.
IF OBJECT_ID('bronze.FMCG_data', 'U') IS NOT NULL
    DROP TABLE bronze.warehouse_info;

CREATE TABLE bronze.warehouse_info
(
    Ware_house_ID                    VARCHAR(MAX),
    WH_Manager_ID                    VARCHAR(MAX),
    Location_type                    VARCHAR(MAX),
    WH_capacity_size                 VARCHAR(MAX),
    zone                             VARCHAR(MAX),
    WH_regional_zone                 VARCHAR(MAX),
    num_refill_req_l3m               VARCHAR(MAX),
    transport_issue_l1y              VARCHAR(MAX),
    Competitor_in_mkt                VARCHAR(MAX),
    retail_shop_num                  VARCHAR(MAX),
    wh_owner_type                    VARCHAR(MAX),
    distributor_num                  VARCHAR(MAX),
    flood_impacted                   VARCHAR(MAX),
    flood_proof                      VARCHAR(MAX),
    electric_supply                  VARCHAR(MAX),
    dist_from_hub                    VARCHAR(MAX),
    workers_num                      VARCHAR(MAX),
    wh_est_year                      VARCHAR(MAX),
    storage_issue_reported_l3m       VARCHAR(MAX),
    temp_reg_mach                    VARCHAR(MAX),
    approved_wh_govt_certificate     VARCHAR(MAX),
    wh_breakdown_l3m                 VARCHAR(MAX),
    govt_check_l3m                   VARCHAR(MAX),
    product_wg_ton                   VARCHAR(MAX)
);
