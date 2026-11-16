package ITHelpdeskSystem;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/updateTicket")
public class UpdateTicketServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        String ticketIdStr = req.getParameter("ticketId");
        
        if (ticketIdStr != null) {
            int ticketId = Integer.parseInt(ticketIdStr);
            
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/it_helpdesk_db?user=root&password=Parvez@712");
                
                PreparedStatement ps = con.prepareStatement("UPDATE tickets SET status = 'RESOLVED' WHERE id = ?");
                ps.setInt(1, ticketId);
                ps.executeUpdate();
                
            } catch (ClassNotFoundException | SQLException e) {
                e.printStackTrace();
            }
        }
        
        
        resp.sendRedirect("adminDashboard.jsp");
    }
}