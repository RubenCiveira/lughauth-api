<?php

declare(strict_types=1);

namespace {
    use PHPUnit\Framework\TestCase;
    use PHPUnit\Framework\Attributes\AllowMockObjectsWithoutExpectations;
    use Slim\Routing\RouteCollectorProxy;
    use Slim\Interfaces\RouteGroupInterface;
    use Civi\Lughauth\Bootstrap\Plugin\OAuthPlugin;
    use Civi\Lughauth\Shared\Infrastructure\MicroPlugin;
    use Civi\Lughauth\Features\OAuth\Client\Domain\Gateway\ClientStoreGateway;
    use Civi\Lughauth\Features\OAuth\Client\Domain\Gateway\ApiKeyStoreGateway;
    use Civi\Lughauth\Features\OAuth\User\Domain\Gateway\LoginGateway;
    use Civi\Lughauth\Features\OAuth\TokenSecurity\Domain\Gateway\TokenSigner;
    use Civi\Lughauth\Features\OAuth\Session\Domain\Gateway\SessionStoreGateway;
    use Civi\Lughauth\Features\OAuth\MagicLink\Domain\Gateway\MagicLinkGateway;

    /**
     * Unit tests for {@see OAuthPlugin}.
     */
    #[AllowMockObjectsWithoutExpectations]
    final class OAuthPluginUnitTest extends TestCase
    {
        /**
         * Ensures OAuthPlugin is a MicroPlugin.
         */
        public function testIsMicroPlugin(): void
        {
            $plugin = new OAuthPlugin();

            $this->assertInstanceOf(MicroPlugin::class, $plugin);
        }

        /**
         * Ensures registerServiceDefinition binds all expected gateway interfaces.
         */
        public function testRegisterServiceDefinitionBindsGateways(): void
        {
            $plugin = new OAuthPlugin();

            $result = $plugin->registerServiceDefinition([]);

            $this->assertArrayHasKey(ClientStoreGateway::class, $result);
            $this->assertArrayHasKey(ApiKeyStoreGateway::class, $result);
            $this->assertArrayHasKey(LoginGateway::class, $result);
            $this->assertArrayHasKey(TokenSigner::class, $result);
            $this->assertArrayHasKey(SessionStoreGateway::class, $result);
            $this->assertArrayHasKey(MagicLinkGateway::class, $result);
        }

        /**
         * Ensures a federated identity link can only join a provider and a user of one tenant,
         * whether it is created or updated through the access API.
         */
        public function testRegisterEventsKeepsFederatedIdentityLinksWithinOneTenant(): void
        {
            $registered = [];
            $registrar = $this->createMock(\Civi\Lughauth\Shared\Event\EventListenersRegistrarInterface::class);
            $registrar->method('registerListener')->willReturnCallback(function (string $event, string $type) use (&$registered): void {
                $registered[$event][] = $type;
            });

            (new OAuthPlugin())->registerEvents($registrar);

            $check = \Civi\Lughauth\Features\OAuth\DelegateLogin\Application\Listener\FederatedIdentityWithinOneTenant::class;
            $this->assertContains($check, $registered[\Civi\Lughauth\Features\Identity\UserFederatedIdentity\Application\Usecase\Create\UserFederatedIdentityCreateCheck::class] ?? []);
            $this->assertContains($check, $registered[\Civi\Lughauth\Features\Identity\UserFederatedIdentity\Application\Usecase\Update\UserFederatedIdentityUpdateCheck::class] ?? []);
        }

        /**
         * Ensures the initial data of the provider joins the startup migrations: without it a new
         * database has no tenant, user or admin client.
         */
        public function testGetManagementsInterfacesAddsTheInitialDataMigration(): void
        {
            $provider = $this->createMock(\Civi\Lughauth\Features\OAuth\Common\Infrastructure\Driver\Management\OAuthMigrationProvider::class);
            $migrations = $this->createMock(\Civi\Lughauth\Bootstrap\Management\Migration\MigrationManagement::class);
            // A factory: the provider (and its repositories) is built only when the migration runs
            $registered = null;
            $migrations->expects($this->once())->method('addProvider')
                ->willReturnCallback(function ($factory) use (&$registered): void {
                    $registered = $factory;
                });
            $container = $this->createMock(\Psr\Container\ContainerInterface::class);
            $container->method('get')->willReturnMap([
                [\Civi\Lughauth\Bootstrap\Management\Migration\MigrationManagement::class, $migrations],
                [\Civi\Lughauth\Features\OAuth\Common\Infrastructure\Driver\Management\OAuthMigrationProvider::class, $provider],
            ]);

            $this->assertSame([], (new OAuthPlugin())->getManagementsInterfaces($container));
            $this->assertInstanceOf(\Closure::class, $registered);
            $this->assertSame($provider, $registered());
        }

        /**
         * Ensures registerServiceDefinition preserves existing definitions.
         */
        public function testRegisterServiceDefinitionPreservesExistingDefs(): void
        {
            $plugin = new OAuthPlugin();

            $result = $plugin->registerServiceDefinition(['existing' => 'value']);

            $this->assertArrayHasKey('existing', $result);
            $this->assertSame('value', $result['existing']);
        }

        /**
         * Ensures registerRoutes registers top-level and grouped routes without errors.
         */
        public function testRegisterRoutesRegistersExpectedRoutes(): void
        {
            $plugin = new OAuthPlugin();

            $innerCollector = $this->getMockBuilder(RouteCollectorProxy::class)
                ->disableOriginalConstructor()
                ->getMock();
            $routeGroup = $this->createMock(RouteGroupInterface::class);

            $collector = $this->getMockBuilder(RouteCollectorProxy::class)
                ->disableOriginalConstructor()
                ->getMock();

            $collector->method('group')
                ->willReturnCallback(
                    function (string $pattern, callable $callable) use ($innerCollector, $routeGroup): RouteGroupInterface {
                        $callable($innerCollector);
                        return $routeGroup;
                    }
                );

            $collector->expects($this->atLeastOnce())->method('get');

            $plugin->registerRoutes($collector);
        }

        /**
         * Ensures the shutdown cleanup never fails when there is no database to purge.
         */
        public function testShutdownCleanupNeverFailsWithoutDatabase(): void
        {
            $container = $this->createStub(\Psr\Container\ContainerInterface::class);
            $container->method('get')->willThrowException(new \PDOException('SQLSTATE[HY000] [2002] Connection refused'));

            OAuthPlugin::purgeExpired($container);

            $this->addToAssertionCount(1);
        }
    }
}
