package org.movie.project_001.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.web.embedded.tomcat.TomcatServletWebServerFactory;
import org.springframework.boot.web.server.WebServerFactoryCustomizer;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import java.io.File;

@Configuration
public class WebConfig implements WebMvcConfigurer {
    @Autowired
    private AuthInterceptor authInterceptor;

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(authInterceptor)
                .addPathPatterns("/**") // Apply to all routes
                .excludePathPatterns("/auth/login", "/css/**", "/js/**"); // Exclude static resources
    }

    @Bean
    public WebServerFactoryCustomizer<TomcatServletWebServerFactory> webServerFactoryCustomizer() {
        return factory -> {
            File webapp = new File("src/main/webapp");
            if (!webapp.exists()) {
                File nestedWebapp = new File("Project_001-master/src/main/webapp");
                if (nestedWebapp.exists()) {
                    factory.setDocumentRoot(nestedWebapp);
                }
            } else {
                factory.setDocumentRoot(webapp);
            }
        };
    }
}