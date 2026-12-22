CREATE DATABASE IF NOT EXISTS bankSystem
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE bankSystem;

CREATE TABLE IF NOT EXISTS signup (
    formno VARCHAR(32) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    fname VARCHAR(100) NOT NULL,
    dob VARCHAR(32),
    gender VARCHAR(20),
    email VARCHAR(254),
    marital VARCHAR(32),
    address VARCHAR(255),
    city VARCHAR(100),
    pincode VARCHAR(32),
    state VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Signuptwo (
    formno VARCHAR(32) PRIMARY KEY,
    religion VARCHAR(64),
    category VARCHAR(64),
    income VARCHAR(64),
    education VARCHAR(100),
    occupation VARCHAR(100),
    pan VARCHAR(32),
    aadhaar VARCHAR(32),
    senior_citizen VARCHAR(8),
    existing_account VARCHAR(8)
);

CREATE TABLE IF NOT EXISTS signupthree (
    formno VARCHAR(32) PRIMARY KEY,
    account_type VARCHAR(100),
    card_number VARCHAR(32) NOT NULL UNIQUE,
    pin VARCHAR(16) NOT NULL,
    facility VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS login (
    formno VARCHAR(32) PRIMARY KEY,
    card_number VARCHAR(32) NOT NULL UNIQUE,
    pin VARCHAR(16) NOT NULL
);

CREATE TABLE IF NOT EXISTS bank (
    pin VARCHAR(16) NOT NULL,
    date VARCHAR(32) NOT NULL,
    type VARCHAR(32) NOT NULL,
    amount VARCHAR(32) NOT NULL,
    INDEX bank_pin_idx (pin)
);
