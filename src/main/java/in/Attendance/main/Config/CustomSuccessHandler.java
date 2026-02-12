package in.Attendance.main.Config;


import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;

import java.io.IOException;

public class CustomSuccessHandler implements AuthenticationSuccessHandler {

    @Override
    public void onAuthenticationSuccess(
            HttpServletRequest request, 
            HttpServletResponse response, 
            Authentication authentication
    ) throws IOException, ServletException {
        
        // 1. Check if the user has the "ROLE_ADMIN" authority
        boolean isAdmin = authentication.getAuthorities().stream()
                .anyMatch(a -> a.getAuthority().equals("ROLE_ADMIN"));

        // 2. Check if the user has the "ROLE_USER" authority
        boolean isUser = authentication.getAuthorities().stream()
                .anyMatch(a -> a.getAuthority().equals("ROLE_USER"));

        // 3. Redirect based on the role
        String targetUrl = "/home"; // Default fallback

        if (isAdmin) {
            targetUrl = "/admin/dashboard";
        } else if (isUser) {
            targetUrl = "/user/dashboard";
        }
        
        // Note: Spring Security's hasRole('X') checks for 'ROLE_X', 
        // so the authority name must be 'ROLE_ADMIN' or 'ROLE_USER'.

        response.sendRedirect(request.getContextPath() + targetUrl);
    }
}