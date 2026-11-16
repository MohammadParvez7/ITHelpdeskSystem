<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="userDashboard.css">
</head>
<body>
<h2>Welcome,<%= session.getAttribute("name") %>!</h2>
<a href="logout">Logout</a>
<hr>

<h3>Raise a New IT Ticket</h3>
<form action="createTicket" method="post">

  <label>Title:</label><br>
  <input type="text" name="title" required placeholder="e.g.,Printer not working"><br><br>
  
  <label>Description:</label><br>
  <textarea name="description" rows="4" cols="30" required placeholder="Describe your issue..."></textarea><br><br>
  <button type="submit">Submit Ticket</button>


</form>

<hr>
    <h3>Your Raised Tickets</h3>
    <table border="1" cellpadding="8" cellspacing="0">
        <tr>
            <th>Ticket ID</th>
            <th>Title</th>
            <th>Description</th>
            <th>Status</th>
        </tr>
        <%@ page import="java.sql.*" %>
        <%
            Integer currentUserId = (Integer) session.getAttribute("userId");
            
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/it_helpdesk_db?user=root&password=Parvez@712");
                
                // Sirf current user ki tickets fetch karne ke liye WHERE clause
                PreparedStatement ps = con.prepareStatement("SELECT * FROM tickets WHERE user_id = ?");
                ps.setInt(1, currentUserId);
                ResultSet rs = ps.executeQuery();
                
                while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("description") %></td>
            <td><strong><%= rs.getString("status") %></strong></td>
        </tr>
        <%
                }
            } catch(Exception e) {
                out.println("<tr><td colspan='4' style='color:red;'>Error loading tickets: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>

</body>
</html>