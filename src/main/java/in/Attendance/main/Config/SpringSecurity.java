package in.Attendance.main.Config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationProvider;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;

@Configuration
@EnableWebSecurity
public class SpringSecurity {

    // Inject your custom UserDetailsService implementation
    // Assuming MyUserdetailsService is annotated with @Service
	
    private final MyUserdetailsService myUserDetailsService;

    // Constructor Injection for the UserDetailsService
    public SpringSecurity(MyUserdetailsService myUserDetailsService) {
        this.myUserDetailsService = myUserDetailsService;
    }

    // 1. PasswordEncoder Bean (Same as your image, but modern practice)
    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    // 2. AuthenticationProvider Bean (The correct, non-deprecated way)
    // This connects your UserDetailsService and PasswordEncoder
    @Bean
    public AuthenticationProvider authenticationProvider() {
        // Pass UserDetailsService to the constructor
        DaoAuthenticationProvider provider = new DaoAuthenticationProvider(myUserDetailsService); 
        
        // Set the PasswordEncoder
        provider.setPasswordEncoder(this.passwordEncoder()); 
        
        return provider;
    }
    @Bean
    public AuthenticationSuccessHandler myAuthenticationSuccessHandler(){
        return new CustomSuccessHandler();
    }

    // 3. SecurityFilterChain Bean (Modern, Lambda-based Configuration)
    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        return http
            // Use modern lambda syntax for configuration
            .csrf(AbstractHttpConfigurer::disable) // equivalent to .csrf().disable()
            
            // Configure authorization rules using requestMatchers
            .authorizeHttpRequests(auth -> auth
            	
                 // Allow unauthenticated access to the home page
                .requestMatchers("/home","/save","/sign_up/**","/WEB-INF/views/**","/css/**","/javascript/**","/forgot_password","/otp","/change_password").permitAll() 
                
                // Restrict /admin/** to users with the 'ADMIN' role
                .requestMatchers("/admin/**").hasRole("ADMIN") 
                
                // Restrict /user/** to users with the 'USER' role
                .requestMatchers("/user/**").hasRole("USER") 
                
                // Require authentication for all other requests
                .anyRequest().authenticated() 
            )
            // Configure form login with defaults
            .formLogin(form -> form
            		
            		.loginPage("/login_p")
            		
            		.successHandler(this.myAuthenticationSuccessHandler()).permitAll())
            
            .build();
    }
}