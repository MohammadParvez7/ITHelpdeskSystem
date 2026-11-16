<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link rel="stylesheet" href="adminDashboard.css">
</head>
<body>
    <h2>Welcome, <%= session.getAttribute("name") %>!</h2>
    <a href="logout">Logout</a>
    <hr>

    <h3>All Employee Tickets</h3>
    <table border="1" cellpadding="8" cellspacing="0">
        <tr>
            <th>Ticket ID</th>
            <th>User ID</th>
            <th>Title</th>
            <th>Description</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
        <%@ page import="java.sql.*" %>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/it_helpdesk_db?user=root&password=Parvez@712");
                
                // Admin saari tickets dekhega
                PreparedStatement ps = con.prepareStatement("SELECT * FROM tickets");
                ResultSet rs = ps.executeQuery();
                
                while(rs.next()) {
                    int ticketId = rs.getInt("id");
                    String status = rs.getString("status");
        %>
        <tr>
            <td><%= ticketId %></td>
            <td><%= rs.getInt("user_id") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("description") %></td>
            <td><strong><%= status %></strong></td>
            <td>
                <% if("OPEN".equalsIgnoreCase(status)) { %>
                    <form action="updateTicket" method="post" style="margin: 0;">
                        <input type="hidden" name="ticketId" value="<%= ticketId %>">
                        <button type="submit">Mark Resolved</button>
                    </form>
                <% } else { %>
                    <span>Closed</span>
                <% } %>
            </td>
        </tr>
        <%
                }
            } catch(Exception e) {
                out.println("<tr><td colspan='6' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>
</body>
</html>