# Plantilla PHP: adaptar al renombrado del modelo `multitenant-oidc`

- **Estado (28-10-2026):** pendiente. La plantilla Quarkus ya está adaptada; la PHP no.
- **Dónde:** `civi-generator/src/main/resources/template/php/traits/oidc/code` (capa activa).
- **Origen:** [semantica.md](semantica.md), fases 0–4 y sección «Tras la regeneración».
- **Referencia:** el código Java de phylax-api ya adaptado. Cada apartado indica la clase Java equivalente.

## Qué cambió en el modelo

El modelo `uses/multitenant-oidc.xml` es compartido por las plantillas Quarkus y PHP. Se renombraron entidades y propiedades para que digan lo que guardan y no choquen con el vocabulario OAuth/OIDC. Además se separó una entidad y se eliminó una propiedad. Al regenerar el proyecto PHP desaparecen las clases antiguas y el código a mano de la plantilla deja de compilar.

### Entidades

| Antes | Ahora | Notas |
|---|---|---|
| `relying-party` | `resource-server` | Es la API protegida, no el cliente |
| `trusted-client` | `oauth-client` | Incluye también los clientes de terceros registrados por DCR |
| `trusted-client-allowed-redirect` | `oauth-client-allowed-login-redirect` | Propiedad `allowed-redirects` → `allowed-login-redirects` |
| `trusted-client-allowed-logout-redirect` | `oauth-client-allowed-logout-redirect` | |
| `trusted-client-allowed-audience` | `oauth-client-allowed-audience` | |
| `user-consented-scopes` | `user-scope-consent` | Propiedad `trusted-client` → `oauth-client` |
| `user-consent-purposes` | `user-purpose-consent` | |
| `user-access-temporal-code` | **separada en tres** | Ver abajo |

Las referencias `relying-party` / `trusted-client` de `role`, `tenant-terms-of-use`, `user-role-assignment` y `user-group-membership` pasan a `resource-server` / `oauth-client`.

### Separación de `user-access-temporal-code`

| Entidad nueva | Campos | Acciones | Sustituye a |
|---|---|---|---|
| `user-login-throttle` | `user` (único), `failed-login-attempts`, `last-failed-at` | `mark-login-fail`, `mark-login-block`, `mark-login-ok` | Contador de intentos fallidos |
| `user-mfa-enrollment` | `user` (único), `pending-seed` (cifrado), `expires-at` | `generate-mfa-temporal-code`, `reset-mfa-temporal-code` | `temp-second-factor-seed*` |
| `user-verification-code` | `user`, `purpose` (`PASSWORD_RECOVERY`, `EMAIL_VERIFICATION`, `ACCOUNT_DELETION`), `code-hash` (digest, único), `return-url`, `expires-at`; único por (`user`, `purpose`) | `generate(code-hash, return-url, expires-at)`, `reset` | `recovery-code*` y `register-code*` |

`user-verification-code` guarda una fila por usuario y propósito. Emitir un código sobrescribe el anterior del mismo propósito, y consumirlo vacía `code-hash`, `return-url` y `expires-at`.

### Propiedades

| Entidad | Antes | Ahora |
|---|---|---|
| oauth-client | `public-allow` | **eliminada** (ver «Cambios de comportamiento») |
| oauth-client | `registration-access` | `registration-access-token` |
| oauth-client | `back-channel-logout-uri`, `back-channel-logout-session-required` | `backchannel-logout-uri`, `backchannel-logout-session-required` |
| oauth-client | `front-channel-logout-uri`, `front-channel-logout-session-required` | `frontchannel-logout-uri`, `frontchannel-logout-session-required` |
| oauth-client | `allowed_scopes_m2m`, `m2m_token_ttl_seconds` | `client-credentials-scopes`, `client-credentials-token-ttl-seconds` |
| oauth-client | `request_object_signing_alg`, `jwks_uri`, `jwks_json` | `request-object-signing-alg`, `jwks-uri`, `jwks-json` (cambia el XML; el nombre generado no debería cambiar) |
| oauth-client | `is-resource-server` | `introspection-allowed` |
| oauth-client | filtros `with-back-channelUrl`, `with-front-channelUrl` | `with-backchannel-logout-url`, `with-frontchannel-logout-url` |
| tenant-config | `inner-label` | `display-name` |
| tenant-config | `allow-register` | `self-registration-enabled` |
| tenant-config | `enable-register-users` | `auto-approve-registered-users` (decide `ACCEPTED` o `PENDING` al verificar) |
| tenant-config | `allow-recover-pass` | `password-recovery-enabled` |
| tenant-config | `welcome-email`, `registered-email`, `disabled-user-email`, `enabled-user-email`, `recover-pass-email` | `*-email-template` |
| user | `approve` | `approval-status` (`UserApproveOptions` → `UserApprovalStatusOptions`) |
| user | `provider` | `federated-provider` |
| tenant-terms-of-use | `attached` | `document` |
| user-accepted-terms-of-use | `conditions` | `terms-of-use` |
| tenant-login-provider | `source` | `provider-type` (`…SourceOptions` → `…ProviderTypeOptions`) |
| tenant-login-provider | `disabled` | `enabled`, **invertido** |
| user-invitation, user-mfa-enrollment | `expired-at` | `expires-at` (es una caducidad futura; columna `expires_at`) |

Los nombres de clases y métodos PHP de este documento siguen el patrón del generador. Por ejemplo, `TrustedClientAttributes` pasa a `OauthClientAllowedLoginRedirectsItem`, e `isPublicAllow()` desaparece. **Hay que confirmarlos contra el código regenerado.** Sobre todo los finders por campo único, por ejemplo `findOneForUpdateByRecoveryCode` → `findOneForUpdateByCodeHash`.

## Alcance

- **Capa activa:** `traits/oidc` (596 ficheros); unos 30 tienen referencias a los nombres antiguos. PHP no tiene un trait `multitenant-oidc` activo.
- **`traits/_x_oidc` y `traits/_x_multitenant-oidc`:** desactivadas por el prefijo `_x_`. No hace falta tocarlas. Si se reactivan, tienen las mismas referencias.
- **`traits/rbac` y `traits/multitenant-rbac`:** referencian `relying-party`. Igual que el modelo `uses/multitenant-rbac.xml`, se rompen con este renombrado y hay que adaptarlos aparte.

## Cambios por fichero (`traits/oidc/code`)

Rutas relativas a `src/Features/OAuth` (o `test/…`).

### Clientes (`trusted-client` → `oauth-client`)

| Fichero | Qué cambiar |
|---|---|
| `Client/Infrastructure/Driven/TrustedClientFinder.php` | Clase y gateway → `OauthClient…`. Conviene renombrar la clase a `OauthClientFinder`, como `TrustedClientPolicy` → `OauthClientPolicy` en Java |
| `Client/Infrastructure/Driven/ClientStoreAdapter.php` | Ver abajo |
| `Client/Infrastructure/Driven/DynamicClientAdapter.php` | `TrustedClient*` → `OauthClient*`. `TrustedClientAllowedRedirects*` → `OauthClientAllowedLoginRedirects*`. `->allowedRedirects(` → `->allowedLoginRedirects(`. `getAllowedRedirects()` → `getAllowedLoginRedirects()`. `TrustedClientRegistrationAccessVO`, `->registrationAccess(` y `verifyRegistrationAccess` → `…RegistrationAccessToken…` |
| `Client/Infrastructure/Driven/DcrInitialAccessTokenSqlAdapter.php` | `TrustedClientFinder` |
| `Client/Domain/ClientData.php`, `Client/Domain/Gateway/ClientStoreGateway.php`, `Client/Domain/Gateway/DynamicClientGateway.php` | Referencias a `TrustedClient` (tipos y docblocks) |
| `Client/README.md` | Nombres |
| `Authentication/Application/BackChannelLogoutDispatcher.php` | `TrustedClient`; getters `BackChannelLogout*` → `BackchannelLogout*` |
| `Authentication/Infrastructure/Driver/Rest/LogoutController.php` | `TrustedClient`, `TrustedClientFinder`; getters `Back/FrontChannelLogout*` |
| `Common/Application/Usecase/InstallUsecase.php` | `RelyingParty*` → `ResourceServer*`; `TrustedClient*` → `OauthClient*`; `allowedRedirects` → `allowedLoginRedirects`; quitar `->publicAllow(true)` (el cliente ya es `NONE`) |
| `User/Infrastructure/Driven/LoginAdapter.php` | `RelyingParty*`, `TrustedClientFinder`; filtros `relyingParty`/`trustedClient` → `resourceServer`/`oauthClient` |
| `Consent/Infrastructure/Driven/ScopesConsentAdapter.php`, `Profile/Infrastructure/Driven/ConsentedScopesAdapter.php` | `UserConsentedScopes*` → `UserScopeConsent*`; `trustedClient`/`trustedClientUid` → `oauthClient`/`oauthClientUid` |
| `Consent/Infrastructure/Driven/GdprConsentAdapter.php` | `UserConsentPurposes*` → `UserPurposeConsent*` |
| `Consent/Infrastructure/Driven/TermsOfUseConsentAdapter.php` | `RelyingParty*`; `findOneByUserAndConditions` → nombre generado con `TermsOfUse` |

En `ClientStoreAdapter.php`:
- `TrustedClient*` → `OauthClient*`; `getAllowedRedirects()` → `getAllowedLoginRedirects()`.
- Líneas 105 y 132: `isPublicAllow()` desaparece; ver «Cambios de comportamiento».
- Líneas 251–267: `getAllowedScopesM2m()` → `getClientCredentialsScopes()`; `getM2mTokenTtlSeconds()` → `getClientCredentialsTokenTtlSeconds()`; `isIsResourceServer()` → `isIntrospectionAllowed()`; `is{Back,Front}ChannelLogoutSessionRequired()` → `is{Backchannel,Frontchannel}LogoutSessionRequired()`.
- Línea 188 (`allowsPostLogoutRedirect`): ver «Cambios de comportamiento».

Los parámetros con nombre de `ClientData` (`allowedScopesM2m:`, `m2mTokenTtlSeconds:`, `isResourceServer:`, `backChannelLogoutSessionRequired:`…) son código a mano. Renombrarlos no es obligatorio, pero en Java se hizo (`ClientDetails`: `clientCredentialsScopes`, `clientCredentialsTokenTtlSeconds`, `introspectionAllowed`, `backchannelLogout*`). Si se renombran, hay que tocar también `TokenFactory.php`, `TokenGranter/ResolverForClientCredentials.php`, `Client/Domain/ApiKeyData.php` y los stubs y pruebas que los usan.

### Códigos temporales (`user-access-temporal-code` → tres entidades)

| Fichero | Qué cambiar | Equivalente Java |
|---|---|---|
| `Common/Infrastructure/Driven/UserLoaderAdapter.php` | Ver abajo | `VerificationCodeService` |
| `User/Infrastructure/Driven/LoginAdapter.php` (`markLogin`) | Pasa a `UserLoginThrottle` (mismas acciones `markLoginFail/Block/Ok`, mismo `getFailedLoginAttempts()`) | `UserLoginService.markLoginFails` |
| `User/Infrastructure/Driven/ChangePasswordAdapter.php` | `generatePasswordRecover($url, …)` → `generate(code, returnUrl, expiresAt)` sobre la fila `PASSWORD_RECOVERY`. `resetPasswordRecover()` → consumir (ver «Fallos que hay que corregir») | `ChangePasswordAdapter` + `VerificationCodeService` |
| `User/Infrastructure/Driven/RegisterUserAdapter.php` | `verifyRegisterCode` y `checkUserByRegisterCode` → `user-verification-code` con `EMAIL_VERIFICATION`. `isAllowRegister()` → `isSelfRegistrationEnabled()`. `isEnableRegisterUsers()` → `isAutoApproveRegisteredUsers()`. `getApprove()`/`UserApproveOptions` → `getApprovalStatus()`/`UserApprovalStatusOptions` | — (en Java el autorregistro no está integrado) |
| `User/Application/Listener/NotifyRecover.php` | `UserAccessTemporalCodeGeneratePasswordRecoverEvent` → `UserVerificationCodeGenerateEvent`. Se lanza para todos los propósitos; si alguna vez hace algo, filtrar por `getPurpose()` | `NotifyRecover` |

En `UserLoaderAdapter.php`:
- `userCodeForUpdate` y `updateCode` se separan por entidad: throttle para el login y verification code para recuperación y registro.
- `checkUserByRecoveryCode` y `checkUserByRegisterCode` buscaban por `findOneForUpdateByRecoveryCode`/`…RegisterCode`; ahora es `…ByCodeHash`. **Tras la búsqueda hay que comprobar el `purpose`**: `code-hash` es único en toda la tabla, y sin esa comprobación un código de otro propósito serviría aquí.
- `getApprove()` → `getApprovalStatus()`.

PHP no guarda la semilla MFA provisional en `user-access-temporal-code`: no hay referencias a `TempSecondFactor`. `user-mfa-enrollment` no tiene consumidores en PHP.

### Resto de propiedades

| Fichero | Qué cambiar |
|---|---|
| `DelegateLogin/Infrastructure/Driven/DelegateLoginAdapter.php` | `TenantLoginProviderSourceOptions` → `…ProviderTypeOptions`. `getSource()` → `getProviderType()`. `$attr->provider(…)` → `federatedProvider(…)`. `$account->getProvider()` → `getFederatedProvider()`. `!$provider->isDisabled()` → `$provider->isEnabled()`, y `if ($provider->isDisabled())` → `if (!$provider->isEnabled())` |
| `Mfa/Infrastructure/Driven/UserMfaAdapter.php:63` | `getInnerLabel()` → `getDisplayName()` |
| `User/Infrastructure/Driven/ChangePasswordAdapter.php:88` | `isAllowRecoverPass()` → `isPasswordRecoveryEnabled()` |
| `User/Application/Usecase/RegisterUserUsecase.php`, `User/Domain/Gateway/RegisterUserGateway.php`, `Authentication/Infrastructure/Driver/Html/Forms/LoginForm.php` | Si se sigue a Java, `allowRegister(…)` → `selfRegistrationEnabled(…)` (renombrado opcional de código a mano) |

Falsos positivos que **no** hay que tocar:
- `approve` en `Device/*` es la aprobación de un dispositivo.
- `conditions` en excepciones y en `TermsAndGdprConsentForm`.
- `getSource()` en `NotifyLogin.php` es la IP de la conexión.
- `getProvider(string $tenant, string $id)` en `DelegateLoginAdapter` es un método propio.

### Pruebas

| Fichero | Qué cambiar |
|---|---|
| `test/integration/Features/OAuth/DcrRegistrationFlowTest.php` | SQL: `access_trusted_client` → `access_oauth_client`, `access_trusted_client_allowed_redirect` → `access_oauth_client_allowed_login_redirect`; clases `TrustedClient*` |
| `test/integration/Features/OAuth/{BearerHttpTest,DcrInitialAccessTokenSqlAdapterTest,LogoutEndpointTest,TokenEndpointTest}.php` | `TrustedClient*`; en `LogoutEndpointTest`, también `allowedRedirects` y los getters de logout |
| `test/unit/Features/OAuth/Client/{ClientStoreAdapterUnitTest,DynamicClientAdapterUnitTest}.php` | `TrustedClient*`, `AllowedRedirects*`, `isPublicAllow`, `isIsResourceServer`, `Back/FrontChannel*` |
| `test/unit/Features/OAuth/Consent/Infrastructure/ScopesConsentAdapterUnitTest.php` | `UserConsentedScopes*` |
| `test/unit/Features/OAuth/User/LoginAdapterPendingStepsUnitTest.php` | `RelyingParty*`, `TrustedClientFinder` |
| `test/unit/Features/OAuth/DelegateLogin/DelegateLoginAdapterLinkingUnitTest.php` | `isDisabled` → `isEnabled` (invertir el valor de los stubs), `getSource` |

## Cambios de comportamiento (no son solo renombrados)

1. **`public-allow` eliminado.** Un cliente es público solo si `token_endpoint_auth_method == none`. En `ClientStoreAdapter` (líneas 105 y 132), `!$existent->isPublicAllow()` pasa a `$existent->getTokenEndpointAuthMethod() !== …::NONE`. El cliente del install PHP (`lughauth-ui`) ya es `NONE`, así que basta con quitar `publicAllow(true)`. En Java el cliente del install era `client_secret_post` + `public-allow` y se cambió a `NONE` sin secreto.
2. **El destino tras el logout debe salir de su propia lista.** `allowsPostLogoutRedirect` (`ClientStoreAdapter:188`) compara contra `getAllowedRedirects()`, que son los redirects **del login**. Debe usar `getAllowedLogoutRedirects()`, como Java desde la tarea 2.4. Una URI no registrada se rechaza con 400 y la sesión sigue abierta. El install debería crear también un `allowed-logout-redirect` para la UI, como hace Java con `oidc.trusted-client.logout-redirect`.
3. **`tenant-login-provider.enabled` está invertido y su valor por defecto es `false`.** Los proveedores nuevos se crean desactivados; antes se creaban activos. Las pruebas que crean proveedores deben llamar a `enable` o fijar `enabled = true`.

## Fallos que hay que corregir (también presentes en el PHP actual)

1. **El código de recuperación no caduca.** `ChangePasswordAdapter::validateChangeRequest` y `UserLoaderAdapter::checkUserByRecoveryCode` no miran la fecha de caducidad. Hay que rechazar el código si `expires-at` ya pasó.
2. **El código de recuperación no se invalida tras usarlo.** `resetPasswordRecover()` ponía a null la semilla MFA, no el código: era un error del modelo, ya corregido al separar la entidad. Hoy el código se puede reutilizar hasta que se pida otro. Tras aceptarlo hay que vaciar `code-hash`, `return-url` y `expires-at`.
3. **Fallo del generador Quarkus, ya corregido; comprobar si PHP lo tiene.** Los setters `xNull()` generados hacían lo mismo que `unsetX()`, así que ninguna acción `<set-null>` vaciaba nada. Se corrigió en `ValueHolder.java` del generador Java: ahora guardan `Optional.of(VO.nullValue())`, y lo prueba `ClearingActionsUnitTest`. El generador PHP (`PhpAttributeHolder`) usa un indicador `xAssigned` y parece no tener el fallo. Conviene comprobarlo con una prueba equivalente sobre `reset()`.
4. **Espacio de nombres fijo.** Hay plantillas con `Civi\Lughauth\…` en lugar de `{{base}}`: `Common/Infrastructure/Driven/UserLoaderAdapter.php`, `Consent/Infrastructure/Driven/TermsOfUseConsentAdapter.php`, `Consent/Infrastructure/Driven/GdprConsentAdapter.php`, `Profile/Infrastructure/Driven/ProfileAdapter.php` y `Profile/Infrastructure/Driven/ConsentedScopesAdapter.php`. Solo funcionan en el proyecto `lughauth`. Aprovechar el cambio para pasarlas a `{{base}}`.

Pruebas mínimas que conviene añadir. Son las mismas que cubre `VerificationCodeServiceUnitTest` en Java:
- un código de recuperación usado no sirve una segunda vez;
- un código caducado se rechaza;
- un código de un propósito no sirve para otro, aunque se busque por `code-hash`.

## Datos y migraciones

El generador crea las tablas y columnas nuevas vacías y deja las antiguas. En una base con datos hacen falta changesets escritos a mano (decisión D1 de `semantica.md`):
- copiar datos tabla a tabla y columna a columna;
- `enabled = NOT disabled` en los proveedores;
- los contadores, semillas y códigos temporales no se migran: son de vida corta y basta con que el usuario vuelva a pedirlos;
- eliminar las tablas y columnas antiguas. Algunas son `NOT NULL` sin valor por defecto (`access_user_accepted_terms_of_use.conditions`, `access_tenant_login_provider.source`) y hacen fallar los `INSERT` del código nuevo.

`mariadb-init.sql` de la capa solo nombra `access_tenant_login_provider` en un comentario. Las tablas `access_*` las crea el generador.

## Verificación

1. Regenerar el proyecto PHP con el modelo actual.
2. `grep -rE 'TrustedClient|RelyingParty|UserAccessTemporalCode|UserConsentedScopes|UserConsentPurposes|isPublicAllow|AllowedRedirects[^L]|SourceOptions|isDisabled|getApprove|InnerLabel|Civi\\Lughauth'` sobre `traits/oidc/code` no debe devolver nada salvo los falsos positivos listados.
3. Análisis estático (psalm/phpstan, si el proyecto lo usa) y la batería unitaria y de integración del proyecto generado.
4. Las pruebas nuevas del apartado anterior en verde.
