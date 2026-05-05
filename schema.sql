-- ============================================================
--  Schema for PARTITION BY demo
--  Compatible with MariaDB 10.2+ and MySQL 8.0+
-- ============================================================

DROP DATABASE IF EXISTS partition_demo;
CREATE DATABASE partition_demo CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE partition_demo;

CREATE TABLE book (
    book_id INT          NOT NULL AUTO_INCREMENT,
    title   VARCHAR(255) NOT NULL,
    PRIMARY KEY (book_id)
) ENGINE=InnoDB;

CREATE TABLE book_version (
    version_id INT         NOT NULL AUTO_INCREMENT,
    book_id    INT         NOT NULL,
    slug       VARCHAR(10) NOT NULL,
    sales      INT         NOT NULL,
    PRIMARY KEY (version_id),
    FOREIGN KEY (book_id) REFERENCES book (book_id)
) ENGINE=InnoDB;
