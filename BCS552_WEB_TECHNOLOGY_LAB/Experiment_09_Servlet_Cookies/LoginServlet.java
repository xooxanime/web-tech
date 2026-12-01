package com.aktu.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Experiment 09: Servlet Cookie Authentication
 * Laboratory Demonstration of Cookies for user session identification
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Demonstration credentials required by AKTU syllabus
    private static final Map<String, String> VALID_USERS = new HashMap<>();

    static {
        VALID_USERS.put("user1", "pwd1");
        VALID_USERS.put("user2", "pwd2");
        VALID_USERS.put("user3", "pwd3");
        VALID_USERS.put("user4", "pwd4");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        out.println("<!DOCTYPE html><html><head><title>Cookie Auth Result</title>");
        out.println("<style>body{font-family:'Segoe UI',sans-serif;background:#f0f4f8;padding:40px;}");
        out.println(".card{max-width:500px;margin:auto;background:white;padding:30px;border-radius:10px;box-shadow:0 4px 10px rgba(0,0,0,0.1);}");
        out.println(".success{color:#15803d;background:#dcfce7;padding:15px;border-radius:6px;border:1px solid #86efac;}");
        out.println(".fail{color:#b91c1c;background:#fee2e2;padding:15px;border-radius:6px;border:1px solid #fca5a5;}");
        out.println("a{display:inline-block;margin-top:15px;color:#2563eb;text-decoration:none;font-weight:600;}</style></head><body>");
        out.println("<div class='card'>");

        if (username != null && password != null && VALID_USERS.containsKey(username) && VALID_USERS.get(username).equals(password)) {
            // Lab Requirement: Create cookies for demonstrated user
            Cookie userCookie = new Cookie("lab_user", username);
            Cookie authStatusCookie = new Cookie("lab_auth", "authenticated");
            userCookie.setMaxAge(60 * 60); // 1 hour
            authStatusCookie.setMaxAge(60 * 60);
            response.addCookie(userCookie);
            response.addCookie(authStatusCookie);

            out.println("<div class='success'>");
            out.println("<h3>Login Successful!</h3>");
            out.println("<p>Welcome, <strong>" + username + "</strong>.</p>");
            out.println("<p><em>Cookie [lab_user=" + username + "] set successfully in browser.</em></p>");
            out.println("</div>");
        } else {
            out.println("<div class='fail'>");
            out.println("<h3>Authentication Failed</h3>");
            out.println("<p>Invalid username or password provided.</p>");
            out.println("<p>Allowed test users: user1/pwd1, user2/pwd2, user3/pwd3, user4/pwd4</p>");
            out.println("</div>");
        }

        out.println("<a href='index.html'>&larr; Back to Login Page</a>");
        out.println("</div></body></html>");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.html");
    }
}
