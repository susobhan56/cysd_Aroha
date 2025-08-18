CREATE database cysd;
use cysd;
CREATE TABLE beneficiary_dim (
    ben_dim_id INT AUTO_INCREMENT PRIMARY KEY,
    ben_dim_name VARCHAR(255),
    ben_gender VARCHAR(50),
    ben_age INT,
    ben_house_hold_id VARCHAR(100),
    ben_street_name VARCHAR(255),
    ben_source_system_HHID VARCHAR(100),
    ben_caste VARCHAR(100),
    ben_sub_caste VARCHAR(100),
    ben_marital_status VARCHAR(50),
    ben_active_bank_account VARCHAR(100),
    ben_ekyc_completed VARCHAR(100),
    ben_occupation VARCHAR(100),
    ben_average_annual_income VARCHAR(100),
    ben_house_type VARCHAR(100),
    ben_aadhaar_no VARCHAR(20),
    ben_caste_certificate_flag VARCHAR(100),
    ben_pds_card VARCHAR(100),
    ben_mgnregs_card VARCHAR(100),
    ben_krushak_odisha_portal_entry VARCHAR(100),
    ben_e_shrama_portal_entry VARCHAR(100),
    ben_MAMATA_card VARCHAR(100),
    ben_sukany_amridhhi_yojana VARCHAR(100),
    ben_abha_card VARCHAR(100),
    ben_pmay_bpgy VARCHAR(100),
    ben_bocw_card VARCHAR(100),
    ben_bsky_card VARCHAR(100),
    ben_pmjjby_pmsby_card VARCHAR(100),
    ben_janani_surakshaya VARCHAR(100),
    ben_awc VARCHAR(100),
    ben_universal_vaccination_program VARCHAR(100),
    ben_mdm_scheme VARCHAR(100)
);  

CREATE TABLE location_dim (
    loc_dw_id INT AUTO_INCREMENT PRIMARY KEY,
    loc_village_name VARCHAR(255),
    loc_block VARCHAR(100),
    loc_revenue_village_name VARCHAR(255),
    loc_panchayat_name VARCHAR(255),
    loc_town_city_name VARCHAR(255),
    loc_district_name VARCHAR(255),
    loc_zip_code VARCHAR(20),
    loc_state_name VARCHAR(100)
);

-- Table for Programs and Projects
CREATE TABLE program_project_dim (
    prog_proj_dim_id INT AUTO_INCREMENT PRIMARY KEY,
    program_code VARCHAR(20),
    prog_project_start_date DATE,
    prog_project_end_date DATE,
    program_name VARCHAR(100),
    project_code VARCHAR(100),
    project_name VARCHAR(100),
    program_subcategory VARCHAR(100)
);

-- Fact table
CREATE TABLE survey_fact (
    survey_fact_id INT AUTO_INCREMENT PRIMARY KEY,

    -- Foreign keys to dimension tables
    ben_dim_id INT,
    loc_dw_id INT,
    prog_proj_dim_id INT,

    -- Define foreign key constraints
    CONSTRAINT fk_survey_ben 
        FOREIGN KEY (ben_dim_id) 
        REFERENCES beneficiary_dim(ben_dim_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    CONSTRAINT fk_survey_loc 
        FOREIGN KEY (loc_dw_id) 
        REFERENCES location_dim(loc_dw_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    CONSTRAINT fk_survey_prog 
        FOREIGN KEY (prog_proj_dim_id) 
        REFERENCES program_project_dim(prog_proj_dim_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

desc beneficiary_dim;
desc location_dim;
desc program_project_dim;
desc survey_fact;