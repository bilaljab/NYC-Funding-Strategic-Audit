CREATE DATABASE nyc_funding;
USE nyc_funding;

CREATE TABLE organizations (
id INT AUTO_INCREMENT PRIMARY KEY,
ein VARCHAR(20) UNIQUE,
legal_name VARCHAR(255) NOT NULL,
address VARCHAR(255),
address2 VARCHAR(255),
city VARCHAR(100),
state VARCHAR(50),
postcode VARCHAR(20)
);
ALTER TABLE organizations 
MODIFY COLUMN postcode VARCHAR(50);

CREATE TABLE agencies (
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE locations (
id INT AUTO_INCREMENT PRIMARY KEY,
borough VARCHAR(100),
latitude DECIMAL(10,8),
longitude DECIMAL(11,8),
community_board VARCHAR(50),
council_district INT,
census_tract VARCHAR(50),
bin VARCHAR(50),
bbl VARCHAR(50),
nta VARCHAR(100)
);

CREATE TABLE programs (
id INT AUTO_INCREMENT PRIMARY KEY,
program_name VARCHAR(500),
purpose TEXT
);

ALTER TABLE programs
MODIFY COLUMN program_name VARCHAR(1000);

CREATE TABLE funding_transactions (
id INT AUTO_INCREMENT PRIMARY KEY,
mosc_id VARCHAR(50) UNIQUE,
fiscal_year YEAR,
source VARCHAR(100),
amount DECIMAL(15,2),
status VARCHAR(100),
organization_id INT,
agency_id INT,
program_id INT,
location_id INT,

FOREIGN KEY (organization_id) REFERENCES organizations(id),
FOREIGN KEY (agency_id) REFERENCES agencies(id),
FOREIGN KEY (program_id) REFERENCES programs(id),
FOREIGN KEY (location_id) REFERENCES locations(id)
);