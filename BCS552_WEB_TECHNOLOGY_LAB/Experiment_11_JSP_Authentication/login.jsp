<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.security.MessageDigest" %>
<%!
    public String hashPassword(String password, String salt) throws Exception {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        md.update(salt.getBytes("UTF-8"));
        byte[] bytes = md.digest(password.getBytes("UTF-8"));
        StringBuilder sb = new StringBuilder();
        for (byte b : bytes) {
            sb.append(String.format("%02x", b));
        }
        return sb.toString();
    }
%>
<%
    String loginStatus = "";
    String welcomeUser = "";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        String dbUrl = "jdbc:mysql://localhost:3306/authdb?useSSL=false&allowPublicKeyRetrieval=true";
        String dbUser = "root";
        String dbPass = "root";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPass)) {
                String sql = "SELECT password_hash, salt, full_name FROM users WHERE username = ?";
                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setString(1, username);
                    try (ResultSet rs = stmt.executeQuery()) {
                        if (rs.next()) {
                            String storedHash = rs.getString("password_hash");
                            String salt = rs.getString("salt");
                            String computedHash = hashPassword(password, salt);

                            if (storedHash.equals(computedHash)) {
                                loginStatus = "SUCCESS";
                                welcomeUser = rs.getString("full_name");
                            } else {
                                loginStatus = "FAILED";
                            }
                        } else {
                            loginStatus = "FAILED";
                        }
                    }
                }
            }
        } catch (Exception e) {
            loginStatus = "ERROR: " + e.getMessage();
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>JSP User Login</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #e2e8f0; padding: 40px; margin: 0; }
        .box { max-width: 450px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        h2 { color: #1e3a8a; margin-top: 0; }
        .status-box { padding: 12px 16px; border-radius: 6px; margin-bottom: 20px; font-weight: 600; font-size: 14px; }
        .success { background: #dcfce7; color: #166534; border: 1px solid #86efac; }
        .failed { background: #fee2e2; color: #991b1b; border: 1px solid #fca5a5; }
        .form-group { margin-bottom: 15px; }
        label { display: block; font-weight: 600; margin-bottom: 5px; font-size: 14px; color: #334155; }
        input { width: 100%; padding: 10px; border: 1px solid #cbd5e1; border-radius: 6px; box-sizing: border-box; }
        button { width: 100%; padding: 12px; background: #2563eb; color: white; border: none; border-radius: 6px; font-size: 15px; font-weight: 600; cursor: pointer; }
        button:hover { background: #1d4ed8; }
        a { display: block; text-align: center; margin-top: 15px; color: #2563eb; text-decoration: none; }
    </style>
</head>
<body>

<div class="box">
    <h2>AKTU Auth Portal - Login</h2>

    <% if ("SUCCESS".equals(loginStatus)) { %>
        <div class="status-box success">
            ✔ Login Successful! Welcome back, <strong><%= welcomeUser %></strong>.
        </div>
    <% } else if ("FAILED".equals(loginStatus)) { %>
        <div class="status-box failed">
            ✖ Invalid credentials! Please check your username and password.
        </div>
    <% } %>

    <form method="POST" action="login.jsp">
        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" required placeholder="Enter username">
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required placeholder="Enter password">
        </div>
        <button type="submit">Sign In</button>
    </form>
    <a href="register.jsp">Don't have an account? Register here &rarr;</a>
</div>

</body>
</html>
