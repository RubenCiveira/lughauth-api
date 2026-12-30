-- liquibase formatted sql

-- changeset auto.generated:1825492372-0
-- 20261230110236 left the column nullable: no row may stay NULL before NOT NULL comes back
UPDATE _oauth_webauthn_challenge SET verified = 0 WHERE verified IS NULL;

-- changeset auto.generated:1825492372-1
ALTER TABLE _oauth_webauthn_challenge MODIFY verified BIT(1) NOT NULL;

-- changeset auto.generated:1825492372-2
ALTER TABLE _oauth_webauthn_challenge ALTER verified SET DEFAULT 0;

