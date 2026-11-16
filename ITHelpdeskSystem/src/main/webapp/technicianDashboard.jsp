<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Technician Dashboard - ITHelpdeskSystem</title>
    <link rel="stylesheet" href="technicianDashboard.css">
   
</head>
<body>

    <!-- Navbar -->
    <nav class="dashboard-nav">
        <div class="nav-brand">⚡ ITHelpdeskSystem <span style="font-size: 12px; background: #e0e7ff; color: #4338ca; padding: 2px 8px; border-radius: 4px; margin-left: 8px;">TECHNICIAN</span></div>
        <div class="user-info">
            <span class="user-badge">Technician: <%= session.getAttribute("name") %></span>
            <a href="logout" class="btn-logout">Logout</a>
        </div>
    </nav>

    <div class="main-container">
        
        <!-- Support Queue Table Card -->
        <div class="card">
            <h2>Assigned Support Tickets Queue</h2>
            <div class="table-responsive">
                <table>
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
                            
                           
                            PreparedStatement ps = con.prepareStatement("SELECT * FROM tickets");
                            ResultSet rs = ps.executeQuery();
                            
                            boolean hasTickets = false;
                            while(rs.next()) {
                                hasTickets = true;
                                int ticketId = rs.getInt("id");
                                String status = rs.getString("status");
                    %>
                    <tr>
                        <td>#<%= ticketId %></td>
                        <td><%= rs.getInt("user_id") %></td>
                        <td><%= rs.getString("title") %></td>
                        <td><%= rs.getString("description") %></td>
                        <td>
                            <% if("RESOLVED".equalsIgnoreCase(status)) { %>
                                <span class="badge-resolved">RESOLVED</span>
                            <% } else { %>
                                <span class="badge-open">OPEN</span>
                            <% } %>
                        </td>
                        <td>
                            <% if("OPEN".equalsIgnoreCase(status)) { %>
                                <form action="updateTicket" method="post" style="margin: 0;">
                                    <input type="hidden" name="ticketId" value="<%= ticketId %>">
                                    <button type="submit" class="btn-action">Resolve Ticket</button>
                                </form>
                            <% } else { %>
                                <span style="color: #94a3b8; font-size: 13px; font-weight: 600;">Closed</span>
                            <% } %>
                        </td>
                    </tr>
                    <%
                            }
                            if(!hasTickets) {
                                out.println("<tr><td colspan='6' style='text-align:center; color:#64748b;'>No tickets available in queue.</td></tr>");
                            }
                        } catch(Exception e) {
                            out.println("<tr><td colspan='6' style='color:red;'>Error loading queue: " + e.getMessage() + "</td></tr>");
                        }
                    %>
                </table>
            </div>
        </div>

    </div>

</body>
</html>