<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.security.MessageDigest, java.security.SecureRandom, java.util.Base64" %>
<%!
    // Utility function for SHA-256 password hashing with salt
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
    String message = "";
    String msgType = "";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullName");

        if (username != null && password != null && !username.trim().isEmpty() && !password.trim().isEmpty()) {
            // Generate random salt
            byte[] saltBytes = new byte[16];
            new SecureRandom().nextBytes(saltBytes);
            String salt = Base64.getEncoder().encodeToString(saltBytes);
            String hash = hashPassword(password, salt);

            String dbUrl = "jdbc:mysql://localhost:3306/authdb?useSSL=false&allowPublicKeyRetrieval=true";
            String dbUser = "root";
            String dbPass = "root";

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPass)) {
                    String sql = "INSERT INTO users (username, password_hash, salt, full_name) VALUES (?, ?, ?, ?)";
                    try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                        stmt.setString(1, username.trim());
                        stmt.setString(2, hash);
                        stmt.setString(3, salt);
                        stmt.setString(4, fullName.trim());
                        stmt.executeUpdate();
                        message = "User registered successfully! You may now login.";
                        msgType = "success";
                    }
                }
            } catch (Exception e) {
                message = "Registration Error: " + e.getMessage();
                msgType = "error";
            }
        } else {
            message = "Please provide all required fields.";
            msgType = "error";
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>JSP User Registration</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #e2e8f0; padding: 40px; margin: 0; }
        .box { max-width: 450px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
        h2 { color: #1e3a8a; margin-top: 0; }
        .msg { padding: 10px 14px; border-radius: 6px; margin-bottom: 15px; font-size: 14px; }
        .msg-success { background: #dcfce7; color: #166534; border: 1px solid #86efac; }
        .msg-error { background: #fee2e2; color: #991b1b; border: 1px solid #fca5a5; }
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
    <h2>AKTU Auth Portal - Register</h2>
    <% if (!message.isEmpty()) { %>
        <div class="msg msg-<%= msgType %>"><%= message %></div>
    <% } %>

    <form method="POST" action="register.jsp">
        <div class="form-group">
            <label for="fullName">Full Name</label>
            <input type="text" id="fullName" name="fullName" required placeholder="Aditya Sharma">
        </div>
        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" required placeholder="aditya2026">
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required placeholder="Choose a secure password">
        </div>
        <button type="submit">Create Account</button>
    </form>
    <a href="login.jsp">Already registered? Login here &rarr;</a>
</div>

</body>
</html>
