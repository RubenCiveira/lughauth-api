-- liquibase formatted sql

-- changeset auto.generated:1825492372-1
ALTER TABLE _audit_action MODIFY action_type VARCHAR(255) NULL;

-- changeset auto.generated:1825492372-2
ALTER TABLE _audit_action ALTER action_type SET DEFAULT null;

-- changeset auto.generated:1825492372-3
ALTER TABLE _audit_action MODIFY request_method VARCHAR(10) NULL;

-- changeset auto.generated:1825492372-4
ALTER TABLE _audit_action ALTER request_method SET DEFAULT null;

-- changeset auto.generated:1825492372-5
ALTER TABLE _audit_action MODIFY request_path LONGTEXT NULL;

-- changeset auto.generated:1825492372-6
ALTER TABLE _audit_action ALTER request_path SET DEFAULT null;

-- changeset auto.generated:1825492372-7
DROP INDEX idx_audit_action_actor ON _audit_action;

-- changeset auto.generated:1825492372-8
CREATE INDEX idx_audit_action_actor ON _audit_action(actor_id, occurred_at);

-- changeset auto.generated:1825492372-9
CREATE TABLE access_xx_history_api_key_client (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_API_KEY_CLIENT PRIMARY KEY (id));

-- changeset auto.generated:1825492372-10
CREATE TABLE access_xx_history_dcr_initial_access_token (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_DCR_INITIAL_ACCESS_TOKEN PRIMARY KEY (id));

-- changeset auto.generated:1825492372-11
CREATE TABLE access_xx_history_oauth_client (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_OAUTH_CLIENT PRIMARY KEY (id));

-- changeset auto.generated:1825492372-12
CREATE TABLE access_xx_history_oauth_client_allowed_audience (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_OAUTH_CLIENT_ALLOWED_AUDIENCE PRIMARY KEY (id));

-- changeset auto.generated:1825492372-13
CREATE TABLE access_xx_history_oauth_client_login_redirect (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_OAUTH_CLIENT_LOGIN_REDIRECT PRIMARY KEY (id));

-- changeset auto.generated:1825492372-14
CREATE TABLE access_xx_history_oauth_client_logout_redirect (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_OAUTH_CLIENT_LOGOUT_REDIRECT PRIMARY KEY (id));

-- changeset auto.generated:1825492372-15
CREATE TABLE access_xx_history_resource_server (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_RESOURCE_SERVER PRIMARY KEY (id));

-- changeset auto.generated:1825492372-16
CREATE TABLE access_xx_history_role (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_ROLE PRIMARY KEY (id));

-- changeset auto.generated:1825492372-17
CREATE TABLE access_xx_history_user_group_membership (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_USER_GROUP_MEMBERSHIP PRIMARY KEY (id));

-- changeset auto.generated:1825492372-18
CREATE TABLE access_xx_history_user_invitation (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_USER_INVITATION PRIMARY KEY (id));

-- changeset auto.generated:1825492372-19
CREATE TABLE access_xx_history_user_login_throttle (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_USER_LOGIN_THROTTLE PRIMARY KEY (id));

-- changeset auto.generated:1825492372-20
CREATE TABLE access_xx_history_user_mfa_enrollment (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_USER_MFA_ENROLLMENT PRIMARY KEY (id));

-- changeset auto.generated:1825492372-21
CREATE TABLE access_xx_history_user_mfa_recovery_code (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_USER_MFA_RECOVERY_CODE PRIMARY KEY (id));

-- changeset auto.generated:1825492372-22
CREATE TABLE access_xx_history_user_personal_api_key (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_USER_PERSONAL_API_KEY PRIMARY KEY (id));

-- changeset auto.generated:1825492372-23
CREATE TABLE access_xx_history_user_role_assignment (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_USER_ROLE_ASSIGNMENT PRIMARY KEY (id));

-- changeset auto.generated:1825492372-24
CREATE TABLE access_xx_history_user_role_assignment_role (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_USER_ROLE_ASSIGNMENT_ROLE PRIMARY KEY (id));

-- changeset auto.generated:1825492372-25
CREATE TABLE access_xx_history_user_scope_consent (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_USER_SCOPE_CONSENT PRIMARY KEY (id));

-- changeset auto.generated:1825492372-26
CREATE TABLE access_xx_history_user_verification_code (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_USER_VERIFICATION_CODE PRIMARY KEY (id));

-- changeset auto.generated:1825492372-27
CREATE TABLE access_xx_history_user_webauthn_credential (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_ACCESS_XX_HISTORY_USER_WEBAUTHN_CREDENTIAL PRIMARY KEY (id));

-- changeset auto.generated:1825492372-28
CREATE TABLE identity_xx_history_consent_purpose (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_IDENTITY_XX_HISTORY_CONSENT_PURPOSE PRIMARY KEY (id));

-- changeset auto.generated:1825492372-29
CREATE TABLE identity_xx_history_tenant (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_IDENTITY_XX_HISTORY_TENANT PRIMARY KEY (id));

-- changeset auto.generated:1825492372-30
CREATE TABLE identity_xx_history_tenant_config (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_IDENTITY_XX_HISTORY_TENANT_CONFIG PRIMARY KEY (id));

-- changeset auto.generated:1825492372-31
CREATE TABLE identity_xx_history_tenant_login_provider (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_IDENTITY_XX_HISTORY_TENANT_LOGIN_PROVIDER PRIMARY KEY (id));

-- changeset auto.generated:1825492372-32
CREATE TABLE identity_xx_history_tenant_terms_of_use (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_IDENTITY_XX_HISTORY_TENANT_TERMS_OF_USE PRIMARY KEY (id));

-- changeset auto.generated:1825492372-33
CREATE TABLE identity_xx_history_user (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_IDENTITY_XX_HISTORY_USER PRIMARY KEY (id));

-- changeset auto.generated:1825492372-34
CREATE TABLE identity_xx_history_user_accepted_terms_of_use (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_IDENTITY_XX_HISTORY_USER_ACCEPTED_TERMS_OF_USE PRIMARY KEY (id));

-- changeset auto.generated:1825492372-35
CREATE TABLE identity_xx_history_user_federated_identity (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_IDENTITY_XX_HISTORY_USER_FEDERATED_IDENTITY PRIMARY KEY (id));

-- changeset auto.generated:1825492372-36
CREATE TABLE identity_xx_history_user_profile (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_IDENTITY_XX_HISTORY_USER_PROFILE PRIMARY KEY (id));

-- changeset auto.generated:1825492372-37
CREATE TABLE identity_xx_history_user_purpose_consent (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_IDENTITY_XX_HISTORY_USER_PURPOSE_CONSENT PRIMARY KEY (id));

-- changeset auto.generated:1825492372-38
CREATE TABLE notification_xx_history_message (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_NOTIFICATION_XX_HISTORY_MESSAGE PRIMARY KEY (id));

-- changeset auto.generated:1825492372-39
CREATE TABLE notification_xx_history_smtp_outbound_config (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_NOTIFICATION_XX_HISTORY_SMTP_OUTBOUND_CONFIG PRIMARY KEY (id));

-- changeset auto.generated:1825492372-40
CREATE TABLE template_xx_history_snippet (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_TEMPLATE_XX_HISTORY_SNIPPET PRIMARY KEY (id));

-- changeset auto.generated:1825492372-41
CREATE TABLE template_xx_history_snippet_asset (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_TEMPLATE_XX_HISTORY_SNIPPET_ASSET PRIMARY KEY (id));

-- changeset auto.generated:1825492372-42
CREATE TABLE template_xx_history_snippet_version (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_TEMPLATE_XX_HISTORY_SNIPPET_VERSION PRIMARY KEY (id));

-- changeset auto.generated:1825492372-43
CREATE TABLE template_xx_history_template (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_TEMPLATE_XX_HISTORY_TEMPLATE PRIMARY KEY (id));

-- changeset auto.generated:1825492372-44
CREATE TABLE template_xx_history_template_asset (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_TEMPLATE_XX_HISTORY_TEMPLATE_ASSET PRIMARY KEY (id));

-- changeset auto.generated:1825492372-45
CREATE TABLE template_xx_history_template_variable (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_TEMPLATE_XX_HISTORY_TEMPLATE_VARIABLE PRIMARY KEY (id));

-- changeset auto.generated:1825492372-46
CREATE TABLE template_xx_history_template_version (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_TEMPLATE_XX_HISTORY_TEMPLATE_VERSION PRIMARY KEY (id));

-- changeset auto.generated:1825492372-47
CREATE TABLE template_xx_history_theme (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_TEMPLATE_XX_HISTORY_THEME PRIMARY KEY (id));

-- changeset auto.generated:1825492372-48
CREATE TABLE template_xx_history_theme_asset (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_TEMPLATE_XX_HISTORY_THEME_ASSET PRIMARY KEY (id));

-- changeset auto.generated:1825492372-49
CREATE TABLE template_xx_history_theme_version (id CHAR(36) NOT NULL, action_id CHAR(36) NOT NULL, entity_id VARCHAR(255) NOT NULL, occurred_at datetime NOT NULL, operation VARCHAR(20) NOT NULL, usecase VARCHAR(100) NOT NULL, performed_by VARCHAR(255) NOT NULL, version BIGINT DEFAULT NULL NULL, before_values LONGTEXT NULL, after_values LONGTEXT NULL, masked LONGTEXT NULL, metadata LONGTEXT NULL, CONSTRAINT PK_TEMPLATE_XX_HISTORY_THEME_VERSION PRIMARY KEY (id));

-- changeset auto.generated:1825492372-50
ALTER TABLE _audit_action ADD channel VARCHAR(20) DEFAULT 'rest' NOT NULL;

-- changeset auto.generated:1825492372-51
ALTER TABLE _audit_action ADD usecase VARCHAR(100) DEFAULT '' NOT NULL;

-- changeset auto.generated:1825492372-52
ALTER TABLE _audit_action ADD trace_id VARCHAR(100) NULL;

-- changeset auto.generated:1825492372-53
ALTER TABLE _audit_action ADD span_id VARCHAR(100) NULL;

-- changeset auto.generated:1825492372-54
ALTER TABLE _audit_action ADD entities LONGTEXT DEFAULT '[]' NOT NULL;

-- changeset auto.generated:1825492372-55
CREATE INDEX idx_access_xx_history_api_key_client_action ON access_xx_history_api_key_client(action_id);

-- changeset auto.generated:1825492372-56
CREATE INDEX idx_access_xx_history_api_key_client_entity ON access_xx_history_api_key_client(entity_id, occurred_at);

-- changeset auto.generated:1825492372-57
CREATE INDEX idx_access_xx_history_api_key_client_occurred ON access_xx_history_api_key_client(occurred_at);

-- changeset auto.generated:1825492372-58
CREATE INDEX idx_access_xx_history_dcr_initial_access_token_action ON access_xx_history_dcr_initial_access_token(action_id);

-- changeset auto.generated:1825492372-59
CREATE INDEX idx_access_xx_history_dcr_initial_access_token_entity ON access_xx_history_dcr_initial_access_token(entity_id, occurred_at);

-- changeset auto.generated:1825492372-60
CREATE INDEX idx_access_xx_history_dcr_initial_access_token_occurred ON access_xx_history_dcr_initial_access_token(occurred_at);

-- changeset auto.generated:1825492372-61
CREATE INDEX idx_access_xx_history_oauth_client_action ON access_xx_history_oauth_client(action_id);

-- changeset auto.generated:1825492372-62
CREATE INDEX idx_access_xx_history_oauth_client_allowed_audience_action ON access_xx_history_oauth_client_allowed_audience(action_id);

-- changeset auto.generated:1825492372-63
CREATE INDEX idx_access_xx_history_oauth_client_allowed_audience_entity ON access_xx_history_oauth_client_allowed_audience(entity_id, occurred_at);

-- changeset auto.generated:1825492372-64
CREATE INDEX idx_access_xx_history_oauth_client_allowed_audience_occurred ON access_xx_history_oauth_client_allowed_audience(occurred_at);

-- changeset auto.generated:1825492372-65
CREATE INDEX idx_access_xx_history_oauth_client_entity ON access_xx_history_oauth_client(entity_id, occurred_at);

-- changeset auto.generated:1825492372-66
CREATE INDEX idx_access_xx_history_oauth_client_login_redirect_action ON access_xx_history_oauth_client_login_redirect(action_id);

-- changeset auto.generated:1825492372-67
CREATE INDEX idx_access_xx_history_oauth_client_login_redirect_entity ON access_xx_history_oauth_client_login_redirect(entity_id, occurred_at);

-- changeset auto.generated:1825492372-68
CREATE INDEX idx_access_xx_history_oauth_client_login_redirect_occurred ON access_xx_history_oauth_client_login_redirect(occurred_at);

-- changeset auto.generated:1825492372-69
CREATE INDEX idx_access_xx_history_oauth_client_logout_redirect_action ON access_xx_history_oauth_client_logout_redirect(action_id);

-- changeset auto.generated:1825492372-70
CREATE INDEX idx_access_xx_history_oauth_client_logout_redirect_entity ON access_xx_history_oauth_client_logout_redirect(entity_id, occurred_at);

-- changeset auto.generated:1825492372-71
CREATE INDEX idx_access_xx_history_oauth_client_logout_redirect_occurred ON access_xx_history_oauth_client_logout_redirect(occurred_at);

-- changeset auto.generated:1825492372-72
CREATE INDEX idx_access_xx_history_oauth_client_occurred ON access_xx_history_oauth_client(occurred_at);

-- changeset auto.generated:1825492372-73
CREATE INDEX idx_access_xx_history_resource_server_action ON access_xx_history_resource_server(action_id);

-- changeset auto.generated:1825492372-74
CREATE INDEX idx_access_xx_history_resource_server_entity ON access_xx_history_resource_server(entity_id, occurred_at);

-- changeset auto.generated:1825492372-75
CREATE INDEX idx_access_xx_history_resource_server_occurred ON access_xx_history_resource_server(occurred_at);

-- changeset auto.generated:1825492372-76
CREATE INDEX idx_access_xx_history_role_action ON access_xx_history_role(action_id);

-- changeset auto.generated:1825492372-77
CREATE INDEX idx_access_xx_history_role_entity ON access_xx_history_role(entity_id, occurred_at);

-- changeset auto.generated:1825492372-78
CREATE INDEX idx_access_xx_history_role_occurred ON access_xx_history_role(occurred_at);

-- changeset auto.generated:1825492372-79
CREATE INDEX idx_access_xx_history_user_group_membership_action ON access_xx_history_user_group_membership(action_id);

-- changeset auto.generated:1825492372-80
CREATE INDEX idx_access_xx_history_user_group_membership_entity ON access_xx_history_user_group_membership(entity_id, occurred_at);

-- changeset auto.generated:1825492372-81
CREATE INDEX idx_access_xx_history_user_group_membership_occurred ON access_xx_history_user_group_membership(occurred_at);

-- changeset auto.generated:1825492372-82
CREATE INDEX idx_access_xx_history_user_invitation_action ON access_xx_history_user_invitation(action_id);

-- changeset auto.generated:1825492372-83
CREATE INDEX idx_access_xx_history_user_invitation_entity ON access_xx_history_user_invitation(entity_id, occurred_at);

-- changeset auto.generated:1825492372-84
CREATE INDEX idx_access_xx_history_user_invitation_occurred ON access_xx_history_user_invitation(occurred_at);

-- changeset auto.generated:1825492372-85
CREATE INDEX idx_access_xx_history_user_login_throttle_action ON access_xx_history_user_login_throttle(action_id);

-- changeset auto.generated:1825492372-86
CREATE INDEX idx_access_xx_history_user_login_throttle_entity ON access_xx_history_user_login_throttle(entity_id, occurred_at);

-- changeset auto.generated:1825492372-87
CREATE INDEX idx_access_xx_history_user_login_throttle_occurred ON access_xx_history_user_login_throttle(occurred_at);

-- changeset auto.generated:1825492372-88
CREATE INDEX idx_access_xx_history_user_mfa_enrollment_action ON access_xx_history_user_mfa_enrollment(action_id);

-- changeset auto.generated:1825492372-89
CREATE INDEX idx_access_xx_history_user_mfa_enrollment_entity ON access_xx_history_user_mfa_enrollment(entity_id, occurred_at);

-- changeset auto.generated:1825492372-90
CREATE INDEX idx_access_xx_history_user_mfa_enrollment_occurred ON access_xx_history_user_mfa_enrollment(occurred_at);

-- changeset auto.generated:1825492372-91
CREATE INDEX idx_access_xx_history_user_mfa_recovery_code_action ON access_xx_history_user_mfa_recovery_code(action_id);

-- changeset auto.generated:1825492372-92
CREATE INDEX idx_access_xx_history_user_mfa_recovery_code_entity ON access_xx_history_user_mfa_recovery_code(entity_id, occurred_at);

-- changeset auto.generated:1825492372-93
CREATE INDEX idx_access_xx_history_user_mfa_recovery_code_occurred ON access_xx_history_user_mfa_recovery_code(occurred_at);

-- changeset auto.generated:1825492372-94
CREATE INDEX idx_access_xx_history_user_personal_api_key_action ON access_xx_history_user_personal_api_key(action_id);

-- changeset auto.generated:1825492372-95
CREATE INDEX idx_access_xx_history_user_personal_api_key_entity ON access_xx_history_user_personal_api_key(entity_id, occurred_at);

-- changeset auto.generated:1825492372-96
CREATE INDEX idx_access_xx_history_user_personal_api_key_occurred ON access_xx_history_user_personal_api_key(occurred_at);

-- changeset auto.generated:1825492372-97
CREATE INDEX idx_access_xx_history_user_role_assignment_action ON access_xx_history_user_role_assignment(action_id);

-- changeset auto.generated:1825492372-98
CREATE INDEX idx_access_xx_history_user_role_assignment_entity ON access_xx_history_user_role_assignment(entity_id, occurred_at);

-- changeset auto.generated:1825492372-99
CREATE INDEX idx_access_xx_history_user_role_assignment_occurred ON access_xx_history_user_role_assignment(occurred_at);

-- changeset auto.generated:1825492372-100
CREATE INDEX idx_access_xx_history_user_role_assignment_role_action ON access_xx_history_user_role_assignment_role(action_id);

-- changeset auto.generated:1825492372-101
CREATE INDEX idx_access_xx_history_user_role_assignment_role_entity ON access_xx_history_user_role_assignment_role(entity_id, occurred_at);

-- changeset auto.generated:1825492372-102
CREATE INDEX idx_access_xx_history_user_role_assignment_role_occurred ON access_xx_history_user_role_assignment_role(occurred_at);

-- changeset auto.generated:1825492372-103
CREATE INDEX idx_access_xx_history_user_scope_consent_action ON access_xx_history_user_scope_consent(action_id);

-- changeset auto.generated:1825492372-104
CREATE INDEX idx_access_xx_history_user_scope_consent_entity ON access_xx_history_user_scope_consent(entity_id, occurred_at);

-- changeset auto.generated:1825492372-105
CREATE INDEX idx_access_xx_history_user_scope_consent_occurred ON access_xx_history_user_scope_consent(occurred_at);

-- changeset auto.generated:1825492372-106
CREATE INDEX idx_access_xx_history_user_verification_code_action ON access_xx_history_user_verification_code(action_id);

-- changeset auto.generated:1825492372-107
CREATE INDEX idx_access_xx_history_user_verification_code_entity ON access_xx_history_user_verification_code(entity_id, occurred_at);

-- changeset auto.generated:1825492372-108
CREATE INDEX idx_access_xx_history_user_verification_code_occurred ON access_xx_history_user_verification_code(occurred_at);

-- changeset auto.generated:1825492372-109
CREATE INDEX idx_access_xx_history_user_webauthn_credential_action ON access_xx_history_user_webauthn_credential(action_id);

-- changeset auto.generated:1825492372-110
CREATE INDEX idx_access_xx_history_user_webauthn_credential_entity ON access_xx_history_user_webauthn_credential(entity_id, occurred_at);

-- changeset auto.generated:1825492372-111
CREATE INDEX idx_access_xx_history_user_webauthn_credential_occurred ON access_xx_history_user_webauthn_credential(occurred_at);

-- changeset auto.generated:1825492372-112
CREATE INDEX idx_audit_action_trace ON _audit_action(trace_id);

-- changeset auto.generated:1825492372-113
CREATE INDEX idx_identity_xx_history_consent_purpose_action ON identity_xx_history_consent_purpose(action_id);

-- changeset auto.generated:1825492372-114
CREATE INDEX idx_identity_xx_history_consent_purpose_entity ON identity_xx_history_consent_purpose(entity_id, occurred_at);

-- changeset auto.generated:1825492372-115
CREATE INDEX idx_identity_xx_history_consent_purpose_occurred ON identity_xx_history_consent_purpose(occurred_at);

-- changeset auto.generated:1825492372-116
CREATE INDEX idx_identity_xx_history_tenant_action ON identity_xx_history_tenant(action_id);

-- changeset auto.generated:1825492372-117
CREATE INDEX idx_identity_xx_history_tenant_config_action ON identity_xx_history_tenant_config(action_id);

-- changeset auto.generated:1825492372-118
CREATE INDEX idx_identity_xx_history_tenant_config_entity ON identity_xx_history_tenant_config(entity_id, occurred_at);

-- changeset auto.generated:1825492372-119
CREATE INDEX idx_identity_xx_history_tenant_config_occurred ON identity_xx_history_tenant_config(occurred_at);

-- changeset auto.generated:1825492372-120
CREATE INDEX idx_identity_xx_history_tenant_entity ON identity_xx_history_tenant(entity_id, occurred_at);

-- changeset auto.generated:1825492372-121
CREATE INDEX idx_identity_xx_history_tenant_login_provider_action ON identity_xx_history_tenant_login_provider(action_id);

-- changeset auto.generated:1825492372-122
CREATE INDEX idx_identity_xx_history_tenant_login_provider_entity ON identity_xx_history_tenant_login_provider(entity_id, occurred_at);

-- changeset auto.generated:1825492372-123
CREATE INDEX idx_identity_xx_history_tenant_login_provider_occurred ON identity_xx_history_tenant_login_provider(occurred_at);

-- changeset auto.generated:1825492372-124
CREATE INDEX idx_identity_xx_history_tenant_occurred ON identity_xx_history_tenant(occurred_at);

-- changeset auto.generated:1825492372-125
CREATE INDEX idx_identity_xx_history_tenant_terms_of_use_action ON identity_xx_history_tenant_terms_of_use(action_id);

-- changeset auto.generated:1825492372-126
CREATE INDEX idx_identity_xx_history_tenant_terms_of_use_entity ON identity_xx_history_tenant_terms_of_use(entity_id, occurred_at);

-- changeset auto.generated:1825492372-127
CREATE INDEX idx_identity_xx_history_tenant_terms_of_use_occurred ON identity_xx_history_tenant_terms_of_use(occurred_at);

-- changeset auto.generated:1825492372-128
CREATE INDEX idx_identity_xx_history_user_accepted_terms_of_use_action ON identity_xx_history_user_accepted_terms_of_use(action_id);

-- changeset auto.generated:1825492372-129
CREATE INDEX idx_identity_xx_history_user_accepted_terms_of_use_entity ON identity_xx_history_user_accepted_terms_of_use(entity_id, occurred_at);

-- changeset auto.generated:1825492372-130
CREATE INDEX idx_identity_xx_history_user_accepted_terms_of_use_occurred ON identity_xx_history_user_accepted_terms_of_use(occurred_at);

-- changeset auto.generated:1825492372-131
CREATE INDEX idx_identity_xx_history_user_action ON identity_xx_history_user(action_id);

-- changeset auto.generated:1825492372-132
CREATE INDEX idx_identity_xx_history_user_entity ON identity_xx_history_user(entity_id, occurred_at);

-- changeset auto.generated:1825492372-133
CREATE INDEX idx_identity_xx_history_user_federated_identity_action ON identity_xx_history_user_federated_identity(action_id);

-- changeset auto.generated:1825492372-134
CREATE INDEX idx_identity_xx_history_user_federated_identity_entity ON identity_xx_history_user_federated_identity(entity_id, occurred_at);

-- changeset auto.generated:1825492372-135
CREATE INDEX idx_identity_xx_history_user_federated_identity_occurred ON identity_xx_history_user_federated_identity(occurred_at);

-- changeset auto.generated:1825492372-136
CREATE INDEX idx_identity_xx_history_user_occurred ON identity_xx_history_user(occurred_at);

-- changeset auto.generated:1825492372-137
CREATE INDEX idx_identity_xx_history_user_profile_action ON identity_xx_history_user_profile(action_id);

-- changeset auto.generated:1825492372-138
CREATE INDEX idx_identity_xx_history_user_profile_entity ON identity_xx_history_user_profile(entity_id, occurred_at);

-- changeset auto.generated:1825492372-139
CREATE INDEX idx_identity_xx_history_user_profile_occurred ON identity_xx_history_user_profile(occurred_at);

-- changeset auto.generated:1825492372-140
CREATE INDEX idx_identity_xx_history_user_purpose_consent_action ON identity_xx_history_user_purpose_consent(action_id);

-- changeset auto.generated:1825492372-141
CREATE INDEX idx_identity_xx_history_user_purpose_consent_entity ON identity_xx_history_user_purpose_consent(entity_id, occurred_at);

-- changeset auto.generated:1825492372-142
CREATE INDEX idx_identity_xx_history_user_purpose_consent_occurred ON identity_xx_history_user_purpose_consent(occurred_at);

-- changeset auto.generated:1825492372-143
CREATE INDEX idx_notification_xx_history_message_action ON notification_xx_history_message(action_id);

-- changeset auto.generated:1825492372-144
CREATE INDEX idx_notification_xx_history_message_entity ON notification_xx_history_message(entity_id, occurred_at);

-- changeset auto.generated:1825492372-145
CREATE INDEX idx_notification_xx_history_message_occurred ON notification_xx_history_message(occurred_at);

-- changeset auto.generated:1825492372-146
CREATE INDEX idx_notification_xx_history_smtp_outbound_config_action ON notification_xx_history_smtp_outbound_config(action_id);

-- changeset auto.generated:1825492372-147
CREATE INDEX idx_notification_xx_history_smtp_outbound_config_entity ON notification_xx_history_smtp_outbound_config(entity_id, occurred_at);

-- changeset auto.generated:1825492372-148
CREATE INDEX idx_notification_xx_history_smtp_outbound_config_occurred ON notification_xx_history_smtp_outbound_config(occurred_at);

-- changeset auto.generated:1825492372-149
CREATE INDEX idx_template_xx_history_snippet_action ON template_xx_history_snippet(action_id);

-- changeset auto.generated:1825492372-150
CREATE INDEX idx_template_xx_history_snippet_asset_action ON template_xx_history_snippet_asset(action_id);

-- changeset auto.generated:1825492372-151
CREATE INDEX idx_template_xx_history_snippet_asset_entity ON template_xx_history_snippet_asset(entity_id, occurred_at);

-- changeset auto.generated:1825492372-152
CREATE INDEX idx_template_xx_history_snippet_asset_occurred ON template_xx_history_snippet_asset(occurred_at);

-- changeset auto.generated:1825492372-153
CREATE INDEX idx_template_xx_history_snippet_entity ON template_xx_history_snippet(entity_id, occurred_at);

-- changeset auto.generated:1825492372-154
CREATE INDEX idx_template_xx_history_snippet_occurred ON template_xx_history_snippet(occurred_at);

-- changeset auto.generated:1825492372-155
CREATE INDEX idx_template_xx_history_snippet_version_action ON template_xx_history_snippet_version(action_id);

-- changeset auto.generated:1825492372-156
CREATE INDEX idx_template_xx_history_snippet_version_entity ON template_xx_history_snippet_version(entity_id, occurred_at);

-- changeset auto.generated:1825492372-157
CREATE INDEX idx_template_xx_history_snippet_version_occurred ON template_xx_history_snippet_version(occurred_at);

-- changeset auto.generated:1825492372-158
CREATE INDEX idx_template_xx_history_template_action ON template_xx_history_template(action_id);

-- changeset auto.generated:1825492372-159
CREATE INDEX idx_template_xx_history_template_asset_action ON template_xx_history_template_asset(action_id);

-- changeset auto.generated:1825492372-160
CREATE INDEX idx_template_xx_history_template_asset_entity ON template_xx_history_template_asset(entity_id, occurred_at);

-- changeset auto.generated:1825492372-161
CREATE INDEX idx_template_xx_history_template_asset_occurred ON template_xx_history_template_asset(occurred_at);

-- changeset auto.generated:1825492372-162
CREATE INDEX idx_template_xx_history_template_entity ON template_xx_history_template(entity_id, occurred_at);

-- changeset auto.generated:1825492372-163
CREATE INDEX idx_template_xx_history_template_occurred ON template_xx_history_template(occurred_at);

-- changeset auto.generated:1825492372-164
CREATE INDEX idx_template_xx_history_template_variable_action ON template_xx_history_template_variable(action_id);

-- changeset auto.generated:1825492372-165
CREATE INDEX idx_template_xx_history_template_variable_entity ON template_xx_history_template_variable(entity_id, occurred_at);

-- changeset auto.generated:1825492372-166
CREATE INDEX idx_template_xx_history_template_variable_occurred ON template_xx_history_template_variable(occurred_at);

-- changeset auto.generated:1825492372-167
CREATE INDEX idx_template_xx_history_template_version_action ON template_xx_history_template_version(action_id);

-- changeset auto.generated:1825492372-168
CREATE INDEX idx_template_xx_history_template_version_entity ON template_xx_history_template_version(entity_id, occurred_at);

-- changeset auto.generated:1825492372-169
CREATE INDEX idx_template_xx_history_template_version_occurred ON template_xx_history_template_version(occurred_at);

-- changeset auto.generated:1825492372-170
CREATE INDEX idx_template_xx_history_theme_action ON template_xx_history_theme(action_id);

-- changeset auto.generated:1825492372-171
CREATE INDEX idx_template_xx_history_theme_asset_action ON template_xx_history_theme_asset(action_id);

-- changeset auto.generated:1825492372-172
CREATE INDEX idx_template_xx_history_theme_asset_entity ON template_xx_history_theme_asset(entity_id, occurred_at);

-- changeset auto.generated:1825492372-173
CREATE INDEX idx_template_xx_history_theme_asset_occurred ON template_xx_history_theme_asset(occurred_at);

-- changeset auto.generated:1825492372-174
CREATE INDEX idx_template_xx_history_theme_entity ON template_xx_history_theme(entity_id, occurred_at);

-- changeset auto.generated:1825492372-175
CREATE INDEX idx_template_xx_history_theme_occurred ON template_xx_history_theme(occurred_at);

-- changeset auto.generated:1825492372-176
CREATE INDEX idx_template_xx_history_theme_version_action ON template_xx_history_theme_version(action_id);

-- changeset auto.generated:1825492372-177
CREATE INDEX idx_template_xx_history_theme_version_entity ON template_xx_history_theme_version(entity_id, occurred_at);

-- changeset auto.generated:1825492372-178
CREATE INDEX idx_template_xx_history_theme_version_occurred ON template_xx_history_theme_version(occurred_at);

-- changeset auto.generated:1825492372-179
ALTER TABLE access_xx_history_api_key_client ADD CONSTRAINT fk_access_xx_history_api_key_client_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-180
ALTER TABLE access_xx_history_dcr_initial_access_token ADD CONSTRAINT fk_access_xx_history_dcr_initial_access_token_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-181
ALTER TABLE access_xx_history_oauth_client ADD CONSTRAINT fk_access_xx_history_oauth_client_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-182
ALTER TABLE access_xx_history_oauth_client_allowed_audience ADD CONSTRAINT fk_access_xx_history_oauth_client_allowed_audience_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-183
ALTER TABLE access_xx_history_oauth_client_login_redirect ADD CONSTRAINT fk_access_xx_history_oauth_client_login_redirect_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-184
ALTER TABLE access_xx_history_oauth_client_logout_redirect ADD CONSTRAINT fk_access_xx_history_oauth_client_logout_redirect_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-185
ALTER TABLE access_xx_history_resource_server ADD CONSTRAINT fk_access_xx_history_resource_server_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-186
ALTER TABLE access_xx_history_role ADD CONSTRAINT fk_access_xx_history_role_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-187
ALTER TABLE access_xx_history_user_group_membership ADD CONSTRAINT fk_access_xx_history_user_group_membership_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-188
ALTER TABLE access_xx_history_user_invitation ADD CONSTRAINT fk_access_xx_history_user_invitation_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-189
ALTER TABLE access_xx_history_user_login_throttle ADD CONSTRAINT fk_access_xx_history_user_login_throttle_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-190
ALTER TABLE access_xx_history_user_mfa_enrollment ADD CONSTRAINT fk_access_xx_history_user_mfa_enrollment_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-191
ALTER TABLE access_xx_history_user_mfa_recovery_code ADD CONSTRAINT fk_access_xx_history_user_mfa_recovery_code_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-192
ALTER TABLE access_xx_history_user_personal_api_key ADD CONSTRAINT fk_access_xx_history_user_personal_api_key_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-193
ALTER TABLE access_xx_history_user_role_assignment ADD CONSTRAINT fk_access_xx_history_user_role_assignment_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-194
ALTER TABLE access_xx_history_user_role_assignment_role ADD CONSTRAINT fk_access_xx_history_user_role_assignment_role_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-195
ALTER TABLE access_xx_history_user_scope_consent ADD CONSTRAINT fk_access_xx_history_user_scope_consent_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-196
ALTER TABLE access_xx_history_user_verification_code ADD CONSTRAINT fk_access_xx_history_user_verification_code_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-197
ALTER TABLE access_xx_history_user_webauthn_credential ADD CONSTRAINT fk_access_xx_history_user_webauthn_credential_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-198
ALTER TABLE identity_xx_history_consent_purpose ADD CONSTRAINT fk_identity_xx_history_consent_purpose_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-199
ALTER TABLE identity_xx_history_tenant ADD CONSTRAINT fk_identity_xx_history_tenant_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-200
ALTER TABLE identity_xx_history_tenant_config ADD CONSTRAINT fk_identity_xx_history_tenant_config_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-201
ALTER TABLE identity_xx_history_tenant_login_provider ADD CONSTRAINT fk_identity_xx_history_tenant_login_provider_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-202
ALTER TABLE identity_xx_history_tenant_terms_of_use ADD CONSTRAINT fk_identity_xx_history_tenant_terms_of_use_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-203
ALTER TABLE identity_xx_history_user_accepted_terms_of_use ADD CONSTRAINT fk_identity_xx_history_user_accepted_terms_of_use_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-204
ALTER TABLE identity_xx_history_user ADD CONSTRAINT fk_identity_xx_history_user_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-205
ALTER TABLE identity_xx_history_user_federated_identity ADD CONSTRAINT fk_identity_xx_history_user_federated_identity_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-206
ALTER TABLE identity_xx_history_user_profile ADD CONSTRAINT fk_identity_xx_history_user_profile_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-207
ALTER TABLE identity_xx_history_user_purpose_consent ADD CONSTRAINT fk_identity_xx_history_user_purpose_consent_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-208
ALTER TABLE notification_xx_history_message ADD CONSTRAINT fk_notification_xx_history_message_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-209
ALTER TABLE notification_xx_history_smtp_outbound_config ADD CONSTRAINT fk_notification_xx_history_smtp_outbound_config_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-210
ALTER TABLE template_xx_history_snippet ADD CONSTRAINT fk_template_xx_history_snippet_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-211
ALTER TABLE template_xx_history_snippet_asset ADD CONSTRAINT fk_template_xx_history_snippet_asset_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-212
ALTER TABLE template_xx_history_snippet_version ADD CONSTRAINT fk_template_xx_history_snippet_version_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-213
ALTER TABLE template_xx_history_template ADD CONSTRAINT fk_template_xx_history_template_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-214
ALTER TABLE template_xx_history_template_asset ADD CONSTRAINT fk_template_xx_history_template_asset_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-215
ALTER TABLE template_xx_history_template_variable ADD CONSTRAINT fk_template_xx_history_template_variable_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-216
ALTER TABLE template_xx_history_template_version ADD CONSTRAINT fk_template_xx_history_template_version_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-217
ALTER TABLE template_xx_history_theme ADD CONSTRAINT fk_template_xx_history_theme_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-218
ALTER TABLE template_xx_history_theme_asset ADD CONSTRAINT fk_template_xx_history_theme_asset_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

-- changeset auto.generated:1825492372-219
ALTER TABLE template_xx_history_theme_version ADD CONSTRAINT fk_template_xx_history_theme_version_action FOREIGN KEY (action_id) REFERENCES _audit_action (id) ON UPDATE RESTRICT ON DELETE RESTRICT;

