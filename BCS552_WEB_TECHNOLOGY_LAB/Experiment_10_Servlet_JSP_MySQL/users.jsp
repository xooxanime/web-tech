<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registered Candidates - users.jsp</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f8fafc; padding: 40px; }
        .container { max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); }
        h2 { color: #0f172a; border-bottom: 2px solid #0ea5e9; padding-bottom: 8px; margin-top: 0; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #e2e8f0; padding: 12px 14px; text-align: left; }
        th { background: #0284c7; color: white; }
        tr:nth-child(even) { background: #f8fafc; }
        .success-banner { background: #dcfce7; color: #166534; padding: 10px 14px; border-radius: 6px; margin-bottom: 15px; font-weight: 600; }
        .nav-link { display: inline-block; margin-top: 20px; color: #0284c7; text-decoration: none; font-weight: 600; }
    </style>
</head>
<body>

<div class="container">
    <h2>AKTU Portal: Registered Candidates</h2>

    <% if ("success".equals(request.getParameter("status"))) { %>
        <div class="success-banner">✔ New candidate registered successfully into MySQL webdb!</div>
    <% } %>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Candidate Name</th>
                <th>Email Address</th>
                <th>Phone Number</th>
            </tr>
        </thead>
        <tbody>
        <%
            String dbUrl = "jdbc:mysql://localhost:3306/webdb?useSSL=false&allowPublicKeyRetrieval=true";
            String dbUser = "root";
            String dbPass = "root";

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(dbUrl, dbUser, dbPass);
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT id, name, email, phone FROM users ORDER BY id ASC");

                while (rs.next()) {
        %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("phone") %></td>
            </tr>
        <%
                }
                rs.close();
                stmt.close();
                conn.close();
            } catch (Exception e) {
                out.println("<tr><td colspan='4' style='color:red;'>Database query note: " + e.getMessage() + "</td></tr>");
            }
        %>
        </tbody>
    </table>

    <a href="register.html" class="nav-link">&larr; Register Another User</a>
</div>

</body>
</html>
