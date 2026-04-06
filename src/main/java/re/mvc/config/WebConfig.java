package re.mvc.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.ViewResolver;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

@Configuration
@EnableWebMvc
@ComponentScan(basePackages = {"re.mvc"}) // quét toàn bộ package re.mvc để phát hiện các component : @Component, @Controller, @Service và @Repository
public class WebConfig {
    // Cấu hình view resolver : giao diện
    @Bean
    public ViewResolver viewResolver(){
        InternalResourceViewResolver viewResolver = new InternalResourceViewResolver();
        viewResolver.setPrefix("/views/"); // /views/demo.jsp
        viewResolver.setSuffix(".jsp");
        return viewResolver;
    }
}
