-- liquibase formatted sql

-- changeset auto.generated:1825492372-1
-- The model moved users and tenants to identity_user / identity_tenant: drop the foreign keys
-- that still point at access_user / access_tenant before they are re-created below.
ALTER TABLE access_dcr_initial_access_token DROP FOREIGN KEY FK_ACCESS_DCR_INITIAL_ACCESS_TOKEN_TENANT;
ALTER TABLE access_user_group_membership DROP FOREIGN KEY FK_ACCESS_USER_GROUP_MEMBERSHIP_USER;
ALTER TABLE access_user_invitation DROP FOREIGN KEY FK_ACCESS_USER_INVITATION_ACCEPTED_BY;
ALTER TABLE access_user_invitation DROP FOREIGN KEY FK_ACCESS_USER_INVITATION_INVITED_BY;
ALTER TABLE access_user_invitation DROP FOREIGN KEY FK_ACCESS_USER_INVITATION_TENANT;
ALTER TABLE access_user_mfa_recovery_code DROP FOREIGN KEY FK_ACCESS_USER_MFA_RECOVERY_CODE_USER;
ALTER TABLE access_user_personal_api_key DROP FOREIGN KEY FK_ACCESS_USER_PERSONAL_API_KEY_USER;
ALTER TABLE access_user_role_assignment DROP FOREIGN KEY FK_ACCESS_USER_ROLE_ASSIGNMENT_USER;
ALTER TABLE access_user_webauthn_credential DROP FOREIGN KEY FK_ACCESS_USER_WEBAUTHN_CREDENTIAL_USER;
ALTER TABLE notification_message DROP FOREIGN KEY FK_NOTIFICATION_MESSAGE_TENANT;
ALTER TABLE notification_smtp_outbound_config DROP FOREIGN KEY FK_NOTIFICATION_SMTP_OUTBOUND_CONFIG_TENANT;
CREATE TABLE access_oauth_client (uid VARCHAR(255) NOT NULL, version INT NOT NULL, allow_all_scopes BIT DEFAULT 0 NULL, authorization_details_types LONGTEXT NULL, authorization_signed_response_alg VARCHAR(255) NULL, backchannel_client_notification_endpoint VARCHAR(255) NULL, backchannel_logout_session_required BIT DEFAULT 0 NULL, backchannel_logout_uri VARCHAR(255) NULL, backchannel_token_delivery_mode VARCHAR(255) NULL, client_credentials_scopes LONGTEXT NULL, client_credentials_token_ttl_seconds INT NOT NULL, client_name VARCHAR(255) NULL, client_uri VARCHAR(255) NULL, code VARCHAR(255) NOT NULL, default_acr_values VARCHAR(255) NULL, default_max_age INT DEFAULT NULL NULL, dpop_bound_access_tokens BIT NOT NULL, dynamically_registered BIT DEFAULT 0 NULL, enabled BIT NOT NULL, frontchannel_logout_session_required BIT DEFAULT 0 NULL, frontchannel_logout_uri VARCHAR(255) NULL, grant_types_json LONGTEXT NULL, id_token_encrypted_response_alg VARCHAR(255) NULL, id_token_encrypted_response_enc VARCHAR(255) NULL, id_token_signed_response_alg VARCHAR(255) NULL, introspection_allowed BIT NOT NULL, jwks_json LONGTEXT NULL, jwks_uri LONGTEXT NULL, logo_uri VARCHAR(255) NULL, policy_uri VARCHAR(255) NULL, registered_at timestamp DEFAULT NULL NULL, registration_access_token VARCHAR(255) NULL, request_object_signing_alg VARCHAR(255) NULL, require_pkce BIT NOT NULL, require_pushed_authorization_requests BIT NOT NULL, response_types_json LONGTEXT NULL, secret_oauth VARCHAR(255) NULL, sector_identifier_uri VARCHAR(255) NULL, subject_type VARCHAR(255) NOT NULL, tls_client_auth_subject_dn VARCHAR(255) NULL, tls_client_certificate_bound_access_tokens BIT NOT NULL, token_endpoint_auth_method VARCHAR(255) NOT NULL, token_endpoint_auth_signing_alg VARCHAR(255) NULL, tos_uri VARCHAR(255) NULL, userinfo_encrypted_response_alg VARCHAR(255) NULL, userinfo_encrypted_response_enc VARCHAR(255) NULL, userinfo_signed_response_alg VARCHAR(255) NULL, tenant VARCHAR(255) NULL, CONSTRAINT PK_ACCESS_OAUTH_CLIENT PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-2
CREATE TABLE access_oauth_client_allowed_audience (uid VARCHAR(255) NOT NULL, version INT NOT NULL, audience VARCHAR(255) NOT NULL, client VARCHAR(255) NOT NULL, CONSTRAINT PK_ACCESS_OAUTH_CLIENT_ALLOWED_AUDIENCE PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-3
CREATE TABLE access_oauth_client_allowed_login_redirect (uid VARCHAR(255) NOT NULL, version INT NOT NULL, url VARCHAR(255) NOT NULL, client VARCHAR(255) NOT NULL, CONSTRAINT PK_ACCESS_OAUTH_CLIENT_ALLOWED_LOGIN_REDIRECT PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-4
CREATE TABLE access_oauth_client_allowed_logout_redirect (uid VARCHAR(255) NOT NULL, version INT NOT NULL, url VARCHAR(255) NOT NULL, client VARCHAR(255) NOT NULL, CONSTRAINT PK_ACCESS_OAUTH_CLIENT_ALLOWED_LOGOUT_REDIRECT PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-5
CREATE TABLE access_resource_server (uid VARCHAR(255) NOT NULL, version INT NOT NULL, api_key VARCHAR(255) NOT NULL, code VARCHAR(255) NOT NULL, enabled BIT DEFAULT 0 NULL, CONSTRAINT PK_ACCESS_RESOURCE_SERVER PRIMARY KEY (uid), UNIQUE (api_key), UNIQUE (code));

-- changeset auto.generated:1825492372-6
CREATE TABLE access_user_login_throttle (uid VARCHAR(255) NOT NULL, version INT NOT NULL, failed_login_attempts INT DEFAULT NULL NULL, last_failed_at timestamp DEFAULT NULL NULL, user VARCHAR(255) NOT NULL, CONSTRAINT PK_ACCESS_USER_LOGIN_THROTTLE PRIMARY KEY (uid), UNIQUE (user));

-- changeset auto.generated:1825492372-7
CREATE TABLE access_user_mfa_enrollment (uid VARCHAR(255) NOT NULL, version INT NOT NULL, expires_at timestamp DEFAULT NULL NULL, pending_seed VARCHAR(255) NULL, user VARCHAR(255) NOT NULL, CONSTRAINT PK_ACCESS_USER_MFA_ENROLLMENT PRIMARY KEY (uid), UNIQUE (user));

-- changeset auto.generated:1825492372-8
CREATE TABLE access_user_scope_consent (uid VARCHAR(255) NOT NULL, version INT NOT NULL, decision_at timestamp DEFAULT NULL NULL, granted BIT DEFAULT 0 NULL, ip_address VARCHAR(255) NULL, scope VARCHAR(255) NULL, user_agent VARCHAR(255) NULL, oauth_client VARCHAR(255) NOT NULL, user VARCHAR(255) NOT NULL, CONSTRAINT PK_ACCESS_USER_SCOPE_CONSENT PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-9
CREATE TABLE access_user_verification_code (uid VARCHAR(255) NOT NULL, version INT NOT NULL, code_hash VARCHAR(255) NULL, expires_at timestamp DEFAULT NULL NULL, purpose VARCHAR(255) NOT NULL, return_url LONGTEXT NULL, user VARCHAR(255) NOT NULL, CONSTRAINT PK_ACCESS_USER_VERIFICATION_CODE PRIMARY KEY (uid), UNIQUE (code_hash));

-- changeset auto.generated:1825492372-10
CREATE TABLE identity_consent_purpose (uid VARCHAR(255) NOT NULL, version INT NOT NULL, activation_date timestamp NOT NULL, `description` LONGTEXT NOT NULL, `key` VARCHAR(255) NOT NULL, required BIT NOT NULL, title VARCHAR(255) NOT NULL, tenant VARCHAR(255) NOT NULL, CONSTRAINT PK_IDENTITY_CONSENT_PURPOSE PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-11
CREATE TABLE identity_tenant (uid VARCHAR(255) NOT NULL, version INT NOT NULL, domain VARCHAR(255) NOT NULL, enabled BIT NOT NULL, mark_for_delete BIT NOT NULL, mark_for_delete_time timestamp DEFAULT NULL NULL, name VARCHAR(255) NOT NULL, root BIT DEFAULT 0 NULL, CONSTRAINT PK_IDENTITY_TENANT PRIMARY KEY (uid), UNIQUE (domain), UNIQUE (name));

-- changeset auto.generated:1825492372-12
CREATE TABLE identity_tenant_config (uid VARCHAR(255) NOT NULL, version INT NOT NULL, acr_values_supported LONGTEXT NULL, allow_password_grant BIT NOT NULL, auto_approve_registered_users BIT DEFAULT 0 NULL, dcr_allowed_auth_methods LONGTEXT NULL, dcr_allowed_grant_types LONGTEXT NULL, disabled_user_email_template LONGTEXT NULL, display_name VARCHAR(255) NULL, dynamic_registration_policy VARCHAR(255) NULL, enabled_user_email_template LONGTEXT NULL, force_mfa BIT NOT NULL, invitation_expiry_days INT NOT NULL, magic_link_enabled BIT DEFAULT 0 NULL, magic_link_expiry_minutes INT NOT NULL, password_recovery_enabled BIT DEFAULT 0 NULL, recover_pass_email_template LONGTEXT NULL, refresh_token_max_lifetime_seconds INT NOT NULL, refresh_token_ttl_seconds INT NOT NULL, registered_email_template LONGTEXT NULL, require_email_verification BIT NOT NULL, require_pushed_authorization_requests BIT NOT NULL, self_registration_enabled BIT DEFAULT 0 NULL, session_sso_ttl_seconds INT NOT NULL, webauthn_enabled BIT DEFAULT 0 NULL, webauthn_rp_id VARCHAR(255) NULL, webauthn_rp_name VARCHAR(255) NULL, welcome_email_template LONGTEXT NULL, tenant VARCHAR(255) NOT NULL, CONSTRAINT PK_IDENTITY_TENANT_CONFIG PRIMARY KEY (uid), UNIQUE (tenant));

-- changeset auto.generated:1825492372-13
CREATE TABLE identity_tenant_login_provider (uid VARCHAR(255) NOT NULL, version INT NOT NULL, account_link_policy VARCHAR(255) NOT NULL, certificate LONGTEXT NULL, direct_access BIT DEFAULT 0 NULL, enabled BIT DEFAULT 0 NULL, metadata VARCHAR(255) NULL, name VARCHAR(255) NOT NULL, oidc_claim_mapping LONGTEXT NULL, oidc_discovery_url VARCHAR(255) NULL, oidc_scopes VARCHAR(255) NULL, private_key VARCHAR(255) NULL, provider_type VARCHAR(255) NOT NULL, public_key VARCHAR(255) NULL, saml_idp_cert VARCHAR(255) NULL, saml_idp_entity_id VARCHAR(255) NULL, saml_idp_metadata_url VARCHAR(255) NULL, saml_idp_sso_url VARCHAR(255) NULL, users_enabled_by_default BIT NOT NULL, tenant VARCHAR(255) NOT NULL, CONSTRAINT PK_IDENTITY_TENANT_LOGIN_PROVIDER PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-14
CREATE TABLE identity_tenant_terms_of_use (uid VARCHAR(255) NOT NULL, version INT NOT NULL, activation_date timestamp DEFAULT NULL NULL, document VARCHAR(255) NULL, enabled BIT NOT NULL, text LONGTEXT NOT NULL, resource_server VARCHAR(255) NULL, tenant VARCHAR(255) NOT NULL, CONSTRAINT PK_IDENTITY_TENANT_TERMS_OF_USE PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-15
CREATE TABLE identity_user (uid VARCHAR(255) NOT NULL, version INT NOT NULL, approval_status VARCHAR(255) NULL, blocked_until timestamp DEFAULT NULL NULL, email VARCHAR(255) NULL, email_verified BIT DEFAULT 0 NULL, enabled BIT DEFAULT 0 NULL, federated_provider VARCHAR(255) NULL, name VARCHAR(255) NOT NULL, password VARCHAR(255) NOT NULL, second_factor_seed VARCHAR(255) NULL, temporal_password BIT DEFAULT 0 NULL, use_second_factors BIT DEFAULT 0 NULL, welcome_at timestamp DEFAULT NULL NULL, tenant VARCHAR(255) NOT NULL, CONSTRAINT PK_IDENTITY_USER PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-16
CREATE TABLE identity_user_accepted_terms_of_use (uid VARCHAR(255) NOT NULL, version INT NOT NULL, accept_date timestamp DEFAULT NULL NULL, ip_address VARCHAR(255) NULL, user_agent VARCHAR(255) NULL, terms_of_use VARCHAR(255) NOT NULL, user VARCHAR(255) NOT NULL, CONSTRAINT PK_IDENTITY_USER_ACCEPTED_TERMS_OF_USE PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-17
CREATE TABLE identity_user_federated_identity (uid VARCHAR(255) NOT NULL, version INT NOT NULL, created_at timestamp DEFAULT NULL NULL, subject VARCHAR(255) NOT NULL, login_provider VARCHAR(255) NOT NULL, user VARCHAR(255) NOT NULL, CONSTRAINT PK_IDENTITY_USER_FEDERATED_IDENTITY PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-18
CREATE TABLE identity_user_profile (uid VARCHAR(255) NOT NULL, version INT NOT NULL, address_json LONGTEXT NULL, birthdate VARCHAR(255) NULL, family_name VARCHAR(255) NULL, gender VARCHAR(255) NULL, given_name VARCHAR(255) NULL, locale VARCHAR(255) NULL, middle_name VARCHAR(255) NULL, nickname VARCHAR(255) NULL, phone_number VARCHAR(255) NULL, phone_number_verified BIT DEFAULT 0 NULL, picture_url VARCHAR(255) NULL, preferred_username VARCHAR(255) NULL, updated_at VARCHAR(255) NULL, website_url VARCHAR(255) NULL, zoneinfo VARCHAR(255) NULL, user VARCHAR(255) NOT NULL, CONSTRAINT PK_IDENTITY_USER_PROFILE PRIMARY KEY (uid), UNIQUE (user));

-- changeset auto.generated:1825492372-19
CREATE TABLE identity_user_purpose_consent (uid VARCHAR(255) NOT NULL, version INT NOT NULL, decision_at timestamp DEFAULT NULL NULL, granted BIT NOT NULL, ip_address VARCHAR(255) NULL, user_agent VARCHAR(255) NULL, consent_purpose VARCHAR(255) NOT NULL, user VARCHAR(255) NOT NULL, CONSTRAINT PK_IDENTITY_USER_PURPOSE_CONSENT PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-20
CREATE TABLE template_snippet (uid VARCHAR(255) NOT NULL, version INT NOT NULL, code VARCHAR(255) NOT NULL, enabled BIT DEFAULT 0 NULL, tenant VARCHAR(255) NULL, CONSTRAINT PK_TEMPLATE_SNIPPET PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-21
CREATE TABLE template_snippet_asset (uid VARCHAR(255) NOT NULL, version INT NOT NULL, code VARCHAR(255) NOT NULL, content VARCHAR(255) NOT NULL, enabled BIT DEFAULT 0 NULL, type VARCHAR(255) NOT NULL, snippet VARCHAR(255) NOT NULL, CONSTRAINT PK_TEMPLATE_SNIPPET_ASSET PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-22
CREATE TABLE template_snippet_version (uid VARCHAR(255) NOT NULL, version INT NOT NULL, content_html LONGTEXT NOT NULL, content_text LONGTEXT NULL, locale VARCHAR(255) NULL, subject VARCHAR(255) NULL, snippet VARCHAR(255) NOT NULL, CONSTRAINT PK_TEMPLATE_SNIPPET_VERSION PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-23
CREATE TABLE template_template (uid VARCHAR(255) NOT NULL, version INT NOT NULL, channel VARCHAR(255) NOT NULL, code VARCHAR(255) NOT NULL, enabled BIT DEFAULT 0 NULL, theme VARCHAR(255) NULL, tenant VARCHAR(255) NULL, CONSTRAINT PK_TEMPLATE_TEMPLATE PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-24
CREATE TABLE template_template_asset (uid VARCHAR(255) NOT NULL, version INT NOT NULL, code VARCHAR(255) NOT NULL, content VARCHAR(255) NOT NULL, enabled BIT DEFAULT 0 NULL, type VARCHAR(255) NOT NULL, template VARCHAR(255) NOT NULL, tenant VARCHAR(255) NULL, CONSTRAINT PK_TEMPLATE_TEMPLATE_ASSET PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-25
CREATE TABLE template_template_variable (uid VARCHAR(255) NOT NULL, version INT NOT NULL, code VARCHAR(255) NOT NULL, enabled BIT DEFAULT 0 NULL, type VARCHAR(255) NOT NULL, value VARCHAR(255) NULL, tenant VARCHAR(255) NOT NULL, CONSTRAINT PK_TEMPLATE_TEMPLATE_VARIABLE PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-26
CREATE TABLE template_template_version (uid VARCHAR(255) NOT NULL, version INT NOT NULL, content_html LONGTEXT NOT NULL, content_text LONGTEXT NULL, locale VARCHAR(255) NULL, subject VARCHAR(255) NULL, template VARCHAR(255) NOT NULL, CONSTRAINT PK_TEMPLATE_TEMPLATE_VERSION PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-27
CREATE TABLE template_theme (uid VARCHAR(255) NOT NULL, version INT NOT NULL, enabled BIT DEFAULT 0 NULL, is_default BIT DEFAULT 0 NULL, name VARCHAR(255) NOT NULL, tenant VARCHAR(255) NULL, CONSTRAINT PK_TEMPLATE_THEME PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-28
CREATE TABLE template_theme_asset (uid VARCHAR(255) NOT NULL, version INT NOT NULL, code VARCHAR(255) NOT NULL, content VARCHAR(255) NOT NULL, enabled BIT DEFAULT 0 NULL, type VARCHAR(255) NOT NULL, theme VARCHAR(255) NOT NULL, CONSTRAINT PK_TEMPLATE_THEME_ASSET PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-29
CREATE TABLE template_theme_version (uid VARCHAR(255) NOT NULL, version INT NOT NULL, channel VARCHAR(255) NOT NULL, content_html LONGTEXT NOT NULL, content_text LONGTEXT NULL, locale VARCHAR(255) NULL, theme VARCHAR(255) NOT NULL, CONSTRAINT PK_TEMPLATE_THEME_VERSION PRIMARY KEY (uid));

-- changeset auto.generated:1825492372-30
ALTER TABLE access_user_role_assignment ADD oauth_client VARCHAR(255) NULL;

-- changeset auto.generated:1825492372-31
ALTER TABLE access_user_group_membership ADD oauth_client VARCHAR(255) NULL;

-- changeset auto.generated:1825492372-32
ALTER TABLE access_role ADD resource_server VARCHAR(255) NULL;

-- changeset auto.generated:1825492372-33
ALTER TABLE access_user_role_assignment ADD resource_server VARCHAR(255) NULL;

-- changeset auto.generated:1825492372-34
ALTER TABLE access_user_group_membership ADD resource_server VARCHAR(255) NULL;

-- changeset auto.generated:1825492372-35
ALTER TABLE access_user_invitation ADD expires_at timestamp NOT NULL;

-- changeset auto.generated:1825492372-36
ALTER TABLE _oauth_webauthn_challenge ADD options_json TEXT NULL;

-- changeset auto.generated:1825492372-37
ALTER TABLE _oauth_webauthn_challenge ADD verified BIT(1) DEFAULT 0 NOT NULL;

-- changeset auto.generated:1825492372-38
ALTER TABLE _oauth_webauthn_challenge ADD verified_at datetime DEFAULT null NULL;

-- changeset auto.generated:1825492372-39
ALTER TABLE _oauth_webauthn_challenge ADD verified_user_uid VARCHAR(36) NULL;

-- changeset auto.generated:1825492372-40
ALTER TABLE _oauth_webauthn_challenge ADD verified_username VARCHAR(255) NULL;

-- changeset auto.generated:1825492372-41
CREATE INDEX FL_CONSENT_PURPOSE_TENANT ON identity_consent_purpose(tenant);

-- changeset auto.generated:1825492372-42
CREATE INDEX FL_CONSENT_PURPOSE_TITLE ON identity_consent_purpose(title);

-- changeset auto.generated:1825492372-43
CREATE INDEX FL_OAUTH_CLIENT_ALLOWED_AUDIENCE_AUDIENCE ON access_oauth_client_allowed_audience(audience);

-- changeset auto.generated:1825492372-44
CREATE INDEX FL_OAUTH_CLIENT_ALLOWED_AUDIENCE_CLIENT ON access_oauth_client_allowed_audience(client);

-- changeset auto.generated:1825492372-45
CREATE INDEX FL_OAUTH_CLIENT_ALLOWED_LOGIN_REDIRECT_CLIENTS ON access_oauth_client_allowed_login_redirect(client);

-- changeset auto.generated:1825492372-46
CREATE INDEX FL_OAUTH_CLIENT_ALLOWED_LOGOUT_REDIRECT_CLIENTS ON access_oauth_client_allowed_logout_redirect(client);

-- changeset auto.generated:1825492372-47
CREATE INDEX FL_OAUTH_CLIENT_TENANT ON access_oauth_client(tenant);

-- changeset auto.generated:1825492372-48
CREATE INDEX FL_OAUTH_CLIENT_WITH_BACKCHANNEL_LOGOUT_URL ON access_oauth_client(backchannel_logout_uri);

-- changeset auto.generated:1825492372-49
CREATE INDEX FL_OAUTH_CLIENT_WITH_FRONTCHANNEL_LOGOUT_URL ON access_oauth_client(frontchannel_logout_uri);

-- changeset auto.generated:1825492372-50
CREATE INDEX FL_ROLE_RESOURCE_SERVERS ON access_role(resource_server);

-- changeset auto.generated:1825492372-51
CREATE INDEX FL_SNIPPET_ASSET_SNIPPETS ON template_snippet_asset(snippet);

-- changeset auto.generated:1825492372-52
CREATE INDEX FL_SNIPPET_TENANT ON template_snippet(tenant);

-- changeset auto.generated:1825492372-53
CREATE INDEX FL_SNIPPET_VERSION_SNIPPET ON template_snippet_version(snippet);

-- changeset auto.generated:1825492372-54
CREATE INDEX FL_TEMPLATE_ASSET_CODE ON template_template_asset(code);

-- changeset auto.generated:1825492372-55
CREATE INDEX FL_TEMPLATE_ASSET_TEMPLATES ON template_template_asset(template);

-- changeset auto.generated:1825492372-56
CREATE INDEX FL_TEMPLATE_ASSET_TENANT ON template_template_asset(tenant);

-- changeset auto.generated:1825492372-57
CREATE INDEX FL_TEMPLATE_CODE ON template_template(code);

-- changeset auto.generated:1825492372-58
CREATE INDEX FL_TEMPLATE_TENANT ON template_template(tenant);

-- changeset auto.generated:1825492372-59
CREATE INDEX FL_TEMPLATE_VARIABLE_TENANT ON template_template_variable(tenant);

-- changeset auto.generated:1825492372-60
CREATE INDEX FL_TEMPLATE_VERSION_TEMPLATES ON template_template_version(template);

-- changeset auto.generated:1825492372-61
CREATE INDEX FL_TENANT_LOGIN_PROVIDER_NAME ON identity_tenant_login_provider(name);

-- changeset auto.generated:1825492372-62
CREATE INDEX FL_TENANT_LOGIN_PROVIDER_TENANT ON identity_tenant_login_provider(tenant);

-- changeset auto.generated:1825492372-63
CREATE INDEX FL_TENANT_TERMS_OF_USE_RESOURCE_SERVERS ON identity_tenant_terms_of_use(resource_server);

-- changeset auto.generated:1825492372-64
CREATE INDEX FL_TENANT_TERMS_OF_USE_TENANT ON identity_tenant_terms_of_use(tenant);

-- changeset auto.generated:1825492372-65
CREATE INDEX FL_THEME_ASSET_CODE ON template_theme_asset(code);

-- changeset auto.generated:1825492372-66
CREATE INDEX FL_THEME_ASSET_THEME ON template_theme_asset(theme);

-- changeset auto.generated:1825492372-67
CREATE INDEX FL_THEME_GLOBAL ON template_theme(tenant);

-- changeset auto.generated:1825492372-68
CREATE INDEX FL_THEME_VERSION_THEMES ON template_theme_version(theme);

-- changeset auto.generated:1825492372-69
CREATE INDEX FL_USER_ACCEPTED_TERMS_OF_USE_TERMS_OF_USE ON identity_user_accepted_terms_of_use(terms_of_use);

-- changeset auto.generated:1825492372-70
CREATE INDEX FL_USER_ACCEPTED_TERMS_OF_USE_USERS ON identity_user_accepted_terms_of_use(user);

-- changeset auto.generated:1825492372-71
CREATE INDEX FL_USER_FEDERATED_IDENTITY_LOGIN_PROVIDERS ON identity_user_federated_identity(login_provider);

-- changeset auto.generated:1825492372-72
CREATE INDEX FL_USER_FEDERATED_IDENTITY_USERS ON identity_user_federated_identity(user);

-- changeset auto.generated:1825492372-73
CREATE INDEX FL_USER_GROUP_MEMBERSHIP_OAUTH_CLIENTS ON access_user_group_membership(oauth_client);

-- changeset auto.generated:1825492372-74
CREATE INDEX FL_USER_GROUP_MEMBERSHIP_RESOURCE_SERVER ON access_user_group_membership(resource_server);

-- changeset auto.generated:1825492372-75
CREATE INDEX FL_USER_NAME ON identity_user(name);

-- changeset auto.generated:1825492372-76
CREATE INDEX FL_USER_PURPOSE_CONSENT_CONSENT_PURPOSE ON identity_user_purpose_consent(consent_purpose);

-- changeset auto.generated:1825492372-77
CREATE INDEX FL_USER_PURPOSE_CONSENT_USER ON identity_user_purpose_consent(user);

-- changeset auto.generated:1825492372-78
CREATE INDEX FL_USER_ROLE_ASSIGNMENT_OAUTH_CLIENTS ON access_user_role_assignment(oauth_client);

-- changeset auto.generated:1825492372-79
CREATE INDEX FL_USER_ROLE_ASSIGNMENT_RESOURCE_SERVERS ON access_user_role_assignment(resource_server);

-- changeset auto.generated:1825492372-80
CREATE INDEX FL_USER_SCOPE_CONSENT_OAUTH_CLIENT ON access_user_scope_consent(oauth_client);

-- changeset auto.generated:1825492372-81
CREATE INDEX FL_USER_SCOPE_CONSENT_USER ON access_user_scope_consent(user);

-- changeset auto.generated:1825492372-82
CREATE INDEX FL_USER_TENANT ON identity_user(tenant);

-- changeset auto.generated:1825492372-83
CREATE INDEX FL_USER_VERIFICATION_CODE_PURPOSE ON access_user_verification_code(purpose);

-- changeset auto.generated:1825492372-84
CREATE INDEX FL_USER_VERIFICATION_CODE_USERS ON access_user_verification_code(user);

-- changeset auto.generated:1825492372-85
CREATE INDEX FL_USER_WEBAUTHN_CREDENTIAL_NAME ON access_user_webauthn_credential(name);

-- changeset auto.generated:1825492372-86
CREATE INDEX ST_OAUTH_CLIENT_ALLOWED_AUDIENCE_AUDIENCE_DESC ON access_oauth_client_allowed_audience(audience DESC);

-- changeset auto.generated:1825492372-87
CREATE INDEX ST_OAUTH_CLIENT_CODE_ASC ON access_oauth_client(code);

-- changeset auto.generated:1825492372-88
CREATE INDEX ST_OAUTH_CLIENT_CODE_DESC ON access_oauth_client(code DESC);

-- changeset auto.generated:1825492372-89
CREATE INDEX ST_SNIPPET_ASSET_CODE_ASC ON template_snippet_asset(code);

-- changeset auto.generated:1825492372-90
CREATE INDEX ST_SNIPPET_ASSET_CODE_DESC ON template_snippet_asset(code DESC);

-- changeset auto.generated:1825492372-91
CREATE INDEX ST_SNIPPET_CODE_ASC ON template_snippet(code);

-- changeset auto.generated:1825492372-92
CREATE INDEX ST_SNIPPET_CODE_DESC ON template_snippet(code DESC);

-- changeset auto.generated:1825492372-93
CREATE INDEX ST_TEMPLATE_ASSET_CODE_DESC ON template_template_asset(code DESC);

-- changeset auto.generated:1825492372-94
CREATE INDEX ST_TEMPLATE_CODE_DESC ON template_template(code DESC);

-- changeset auto.generated:1825492372-95
CREATE INDEX ST_TEMPLATE_VARIABLE_CODE_ASC ON template_template_variable(code);

-- changeset auto.generated:1825492372-96
CREATE INDEX ST_TEMPLATE_VARIABLE_CODE_DESC ON template_template_variable(code DESC);

-- changeset auto.generated:1825492372-97
CREATE INDEX ST_TENANT_LOGIN_PROVIDER_NAME_DESC ON identity_tenant_login_provider(name DESC);

-- changeset auto.generated:1825492372-98
CREATE INDEX ST_THEME_ASSET_CODE_DESC ON template_theme_asset(code DESC);

-- changeset auto.generated:1825492372-99
CREATE INDEX ST_THEME_NAME_ASC ON template_theme(name);

-- changeset auto.generated:1825492372-100
CREATE INDEX ST_THEME_NAME_DESC ON template_theme(name DESC);

-- changeset auto.generated:1825492372-101
CREATE INDEX ST_USER_FEDERATED_IDENTITY_SUBJECT_ASC ON identity_user_federated_identity(subject);

-- changeset auto.generated:1825492372-102
CREATE INDEX ST_USER_FEDERATED_IDENTITY_SUBJECT_DESC ON identity_user_federated_identity(subject DESC);

-- changeset auto.generated:1825492372-103
CREATE INDEX ST_USER_NAME_DESC ON identity_user(name DESC);

-- changeset auto.generated:1825492372-104
CREATE UNIQUE INDEX UK_CONSENT_PURPOSE_TENANT_TITLE ON identity_consent_purpose(tenant, title);

-- changeset auto.generated:1825492372-105
CREATE UNIQUE INDEX UK_OAUTH_CLIENT_ALLOWED_AUDIENCE_CLIENT_AUDIENCE ON access_oauth_client_allowed_audience(client, audience);

-- changeset auto.generated:1825492372-106
CREATE UNIQUE INDEX UK_OAUTH_CLIENT_TENANT_CODE ON access_oauth_client(tenant, code);

-- changeset auto.generated:1825492372-107
CREATE UNIQUE INDEX UK_ROLE_RESOURCE_SERVER_NAME ON access_role(resource_server, name);

-- changeset auto.generated:1825492372-108
CREATE UNIQUE INDEX UK_SNIPPET_ASSET_CODE_SNIPPET ON template_snippet_asset(code, snippet);

-- changeset auto.generated:1825492372-109
CREATE UNIQUE INDEX UK_SNIPPET_CODE_TENANT ON template_snippet(code, tenant);

-- changeset auto.generated:1825492372-110
CREATE UNIQUE INDEX UK_TEMPLATE_ASSET_CODE_TEMPLATE_TENANT ON template_template_asset(code, template, tenant);

-- changeset auto.generated:1825492372-111
CREATE UNIQUE INDEX UK_TEMPLATE_CODE_TENANT ON template_template(code, tenant);

-- changeset auto.generated:1825492372-112
CREATE UNIQUE INDEX UK_TEMPLATE_VARIABLE_CODE_TENANT ON template_template_variable(code, tenant);

-- changeset auto.generated:1825492372-113
CREATE UNIQUE INDEX UK_TENANT_LOGIN_PROVIDER_TENANT_NAME ON identity_tenant_login_provider(tenant, name);

-- changeset auto.generated:1825492372-114
CREATE UNIQUE INDEX UK_THEME_ASSET_CODE_THEME ON template_theme_asset(code, theme);

-- changeset auto.generated:1825492372-115
CREATE UNIQUE INDEX UK_THEME_NAME_TENANT ON template_theme(name, tenant);

-- changeset auto.generated:1825492372-116
CREATE UNIQUE INDEX UK_USER_ACCEPTED_TERMS_OF_USE_USER_TERMS_OF_USE ON identity_user_accepted_terms_of_use(user, terms_of_use);

-- changeset auto.generated:1825492372-117
CREATE UNIQUE INDEX UK_USER_FEDERATED_IDENTITY_LOGIN_PROVIDER_SUBJECT ON identity_user_federated_identity(login_provider, subject);

-- changeset auto.generated:1825492372-118
CREATE UNIQUE INDEX UK_USER_TENANT_NAME ON identity_user(tenant, name);

-- changeset auto.generated:1825492372-119
CREATE UNIQUE INDEX UK_USER_VERIFICATION_CODE_USER_PURPOSE ON access_user_verification_code(user, purpose);

-- changeset auto.generated:1825492372-120
ALTER TABLE access_dcr_initial_access_token ADD CONSTRAINT FK_ACCESS_DCR_INITIAL_ACCESS_TOKEN_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-121
ALTER TABLE access_oauth_client_allowed_audience ADD CONSTRAINT FK_ACCESS_OAUTH_CLIENT_ALLOWED_AUDIENCE_CLIENT FOREIGN KEY (client) REFERENCES access_oauth_client (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-122
ALTER TABLE access_oauth_client_allowed_login_redirect ADD CONSTRAINT FK_ACCESS_OAUTH_CLIENT_ALLOWED_LOGIN_REDIRECT_CLIENT FOREIGN KEY (client) REFERENCES access_oauth_client (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-123
ALTER TABLE access_oauth_client_allowed_logout_redirect ADD CONSTRAINT FK_ACCESS_OAUTH_CLIENT_ALLOWED_LOGOUT_REDIRECT_CLIENT FOREIGN KEY (client) REFERENCES access_oauth_client (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-124
ALTER TABLE access_oauth_client ADD CONSTRAINT FK_ACCESS_OAUTH_CLIENT_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-125
ALTER TABLE access_role ADD CONSTRAINT FK_ACCESS_ROLE_RESOURCE_SERVER FOREIGN KEY (resource_server) REFERENCES access_resource_server (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-126
ALTER TABLE access_user_group_membership ADD CONSTRAINT FK_ACCESS_USER_GROUP_MEMBERSHIP_OAUTH_CLIENT FOREIGN KEY (oauth_client) REFERENCES access_oauth_client (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-127
ALTER TABLE access_user_group_membership ADD CONSTRAINT FK_ACCESS_USER_GROUP_MEMBERSHIP_RESOURCE_SERVER FOREIGN KEY (resource_server) REFERENCES access_resource_server (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-128
ALTER TABLE access_user_group_membership ADD CONSTRAINT FK_ACCESS_USER_GROUP_MEMBERSHIP_USER FOREIGN KEY (user) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-129
ALTER TABLE access_user_invitation ADD CONSTRAINT FK_ACCESS_USER_INVITATION_ACCEPTED_BY FOREIGN KEY (accepted_by) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-130
ALTER TABLE access_user_invitation ADD CONSTRAINT FK_ACCESS_USER_INVITATION_INVITED_BY FOREIGN KEY (invited_by) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-131
ALTER TABLE access_user_invitation ADD CONSTRAINT FK_ACCESS_USER_INVITATION_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-132
ALTER TABLE access_user_login_throttle ADD CONSTRAINT FK_ACCESS_USER_LOGIN_THROTTLE_USER FOREIGN KEY (user) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-133
ALTER TABLE access_user_mfa_enrollment ADD CONSTRAINT FK_ACCESS_USER_MFA_ENROLLMENT_USER FOREIGN KEY (user) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-134
ALTER TABLE access_user_mfa_recovery_code ADD CONSTRAINT FK_ACCESS_USER_MFA_RECOVERY_CODE_USER FOREIGN KEY (user) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-135
ALTER TABLE access_user_personal_api_key ADD CONSTRAINT FK_ACCESS_USER_PERSONAL_API_KEY_USER FOREIGN KEY (user) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-136
ALTER TABLE access_user_role_assignment ADD CONSTRAINT FK_ACCESS_USER_ROLE_ASSIGNMENT_OAUTH_CLIENT FOREIGN KEY (oauth_client) REFERENCES access_oauth_client (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-137
ALTER TABLE access_user_role_assignment ADD CONSTRAINT FK_ACCESS_USER_ROLE_ASSIGNMENT_RESOURCE_SERVER FOREIGN KEY (resource_server) REFERENCES access_resource_server (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-138
ALTER TABLE access_user_role_assignment ADD CONSTRAINT FK_ACCESS_USER_ROLE_ASSIGNMENT_USER FOREIGN KEY (user) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-139
ALTER TABLE access_user_scope_consent ADD CONSTRAINT FK_ACCESS_USER_SCOPE_CONSENT_OAUTH_CLIENT FOREIGN KEY (oauth_client) REFERENCES access_oauth_client (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-140
ALTER TABLE access_user_scope_consent ADD CONSTRAINT FK_ACCESS_USER_SCOPE_CONSENT_USER FOREIGN KEY (user) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-141
ALTER TABLE access_user_verification_code ADD CONSTRAINT FK_ACCESS_USER_VERIFICATION_CODE_USER FOREIGN KEY (user) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-142
ALTER TABLE access_user_webauthn_credential ADD CONSTRAINT FK_ACCESS_USER_WEBAUTHN_CREDENTIAL_USER FOREIGN KEY (user) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-143
ALTER TABLE identity_consent_purpose ADD CONSTRAINT FK_IDENTITY_CONSENT_PURPOSE_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-144
ALTER TABLE identity_tenant_config ADD CONSTRAINT FK_IDENTITY_TENANT_CONFIG_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-145
ALTER TABLE identity_tenant_login_provider ADD CONSTRAINT FK_IDENTITY_TENANT_LOGIN_PROVIDER_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-146
ALTER TABLE identity_tenant_terms_of_use ADD CONSTRAINT FK_IDENTITY_TENANT_TERMS_OF_USE_RESOURCE_SERVER FOREIGN KEY (resource_server) REFERENCES access_resource_server (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-147
ALTER TABLE identity_tenant_terms_of_use ADD CONSTRAINT FK_IDENTITY_TENANT_TERMS_OF_USE_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-148
ALTER TABLE identity_user_accepted_terms_of_use ADD CONSTRAINT FK_IDENTITY_USER_ACCEPTED_TERMS_OF_USE_TERMS_OF_USE FOREIGN KEY (terms_of_use) REFERENCES identity_tenant_terms_of_use (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-149
ALTER TABLE identity_user_accepted_terms_of_use ADD CONSTRAINT FK_IDENTITY_USER_ACCEPTED_TERMS_OF_USE_USER FOREIGN KEY (user) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-150
ALTER TABLE identity_user_federated_identity ADD CONSTRAINT FK_IDENTITY_USER_FEDERATED_IDENTITY_LOGIN_PROVIDER FOREIGN KEY (login_provider) REFERENCES identity_tenant_login_provider (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-151
ALTER TABLE identity_user_federated_identity ADD CONSTRAINT FK_IDENTITY_USER_FEDERATED_IDENTITY_USER FOREIGN KEY (user) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-152
ALTER TABLE identity_user_profile ADD CONSTRAINT FK_IDENTITY_USER_PROFILE_USER FOREIGN KEY (user) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-153
ALTER TABLE identity_user_purpose_consent ADD CONSTRAINT FK_IDENTITY_USER_PURPOSE_CONSENT_CONSENT_PURPOSE FOREIGN KEY (consent_purpose) REFERENCES identity_consent_purpose (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-154
ALTER TABLE identity_user_purpose_consent ADD CONSTRAINT FK_IDENTITY_USER_PURPOSE_CONSENT_USER FOREIGN KEY (user) REFERENCES identity_user (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-155
ALTER TABLE identity_user ADD CONSTRAINT FK_IDENTITY_USER_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-156
ALTER TABLE notification_message ADD CONSTRAINT FK_NOTIFICATION_MESSAGE_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-157
ALTER TABLE notification_smtp_outbound_config ADD CONSTRAINT FK_NOTIFICATION_SMTP_OUTBOUND_CONFIG_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-158
ALTER TABLE template_snippet_asset ADD CONSTRAINT FK_TEMPLATE_SNIPPET_ASSET_SNIPPET FOREIGN KEY (snippet) REFERENCES template_snippet (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-159
ALTER TABLE template_snippet ADD CONSTRAINT FK_TEMPLATE_SNIPPET_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-160
ALTER TABLE template_snippet_version ADD CONSTRAINT FK_TEMPLATE_SNIPPET_VERSION_SNIPPET FOREIGN KEY (snippet) REFERENCES template_snippet (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-161
ALTER TABLE template_template_asset ADD CONSTRAINT FK_TEMPLATE_TEMPLATE_ASSET_TEMPLATE FOREIGN KEY (template) REFERENCES template_template (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-162
ALTER TABLE template_template_asset ADD CONSTRAINT FK_TEMPLATE_TEMPLATE_ASSET_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-163
ALTER TABLE template_template ADD CONSTRAINT FK_TEMPLATE_TEMPLATE_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-164
ALTER TABLE template_template_variable ADD CONSTRAINT FK_TEMPLATE_TEMPLATE_VARIABLE_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-165
ALTER TABLE template_template_version ADD CONSTRAINT FK_TEMPLATE_TEMPLATE_VERSION_TEMPLATE FOREIGN KEY (template) REFERENCES template_template (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-166
ALTER TABLE template_theme_asset ADD CONSTRAINT FK_TEMPLATE_THEME_ASSET_THEME FOREIGN KEY (theme) REFERENCES template_theme (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-167
ALTER TABLE template_theme ADD CONSTRAINT FK_TEMPLATE_THEME_TENANT FOREIGN KEY (tenant) REFERENCES identity_tenant (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-168
ALTER TABLE template_theme_version ADD CONSTRAINT FK_TEMPLATE_THEME_VERSION_THEME FOREIGN KEY (theme) REFERENCES template_theme (uid) ON UPDATE RESTRICT ON DELETE RESTRICT;

