-- liquibase formatted sql

-- changeset auto.generated:1825492372-1
ALTER TABLE _oauth_webauthn_challenge MODIFY verified BIT(1);

-- changeset auto.generated:1825492372-2
ALTER TABLE _oauth_webauthn_challenge ALTER verified SET DEFAULT (0);

-- changeset auto.generated:1825492372-3
ALTER TABLE identity_tenant_config ADD user_invitations_enabled BIT DEFAULT 0 NULL;

