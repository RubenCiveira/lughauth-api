-- liquibase formatted sql

-- changeset auto.generated:1825492372-2
ALTER TABLE template_theme ADD embedded_key VARCHAR(255) NULL;

-- changeset auto.generated:1825492372-3
ALTER TABLE template_theme_asset ADD package_hash VARCHAR(255) NULL;

