package com.cog.apigateway;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.cloud.gateway.route.RouteLocator;
import org.springframework.cloud.gateway.config.GatewayProperties;

@SpringBootTest
class ApiGatewayApplicationTests {

    @Autowired
    private RouteLocator routeLocator;

    @Autowired
    private GatewayProperties gatewayProperties;

    @Test
    void contextLoads() {
        System.out.println("====== REGISTERED GATEWAY ROUTES ====== ");
        routeLocator.getRoutes().collectList().block().forEach(route -> {
            System.out.println("Route ID: " + route.getId() + ", URI: " + route.getUri() + ", Predicate: " + route.getPredicate());
        });
        System.out.println("=======================================");
    }

    @Test
    void testGatewayProperties() {
        System.out.println("====== GATEWAY PROPERTIES ROUTES ====== ");
        gatewayProperties.getRoutes().forEach(route -> {
            System.out.println("Route ID: " + route.getId() + ", URI: " + route.getUri());
        });
        System.out.println("=======================================");
    }

    @Test
    void testYamlParsing() {
        org.springframework.beans.factory.config.YamlPropertiesFactoryBean factory = new org.springframework.beans.factory.config.YamlPropertiesFactoryBean();
        factory.setResources(new org.springframework.core.io.FileSystemResource("src/main/resources/application.yml"));
        java.util.Properties props = factory.getObject();
        System.out.println("====== RESOLVED YAML PROPERTIES ====== ");
        props.forEach((k, v) -> {
            if (k.toString().startsWith("spring.cloud.gateway")) {
                System.out.println(k + "=" + v);
            }
        });
        System.out.println("=======================================");
    }
}
