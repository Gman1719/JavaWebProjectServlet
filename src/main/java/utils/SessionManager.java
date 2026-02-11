package utils;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

public class SessionManager {

    public static boolean isLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return (session != null && session.getAttribute("userId") != null);
    }

    public static boolean checkAccess(HttpServletRequest request, HttpServletResponse response, String requiredRole) throws IOException {
        HttpSession session = request.getSession(false);
        
        if (session == null || 
            session.getAttribute("role") == null || 
            !requiredRole.equalsIgnoreCase(session.getAttribute("role").toString())) {
            
            response.sendRedirect(request.getContextPath() + "/index.html?error=unauthorized");
            return false;
        }

        // Fix for back-button security
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);
        
        return true;
    }

    public static int getUserId(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("userId") != null) {
            // SAFE CASTING: Converts object to string then to int to avoid ClassCastException
            return Integer.parseInt(session.getAttribute("userId").toString());
        }
        return -1; 
    }

    public static void logout(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect(request.getContextPath() + "/index.html?msg=logged_out");
    }
}