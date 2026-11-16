package ITHelpdeskSystem;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


public class CreateTicketServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        HttpSession session = req.getSession();
        String userName = (String) session.getAttribute("name");
        
      
        String title = req.getParameter("title");
        String description = req.getParameter("description");
        Integer userId = (Integer) session.getAttribute("userId");
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/it_helpdesk_db?user=root&password=Parvez@712");
            
           
            PreparedStatement ps = con.prepareStatement("INSERT INTO tickets (user_id,title, description, status) VALUES (?,?, ?, 'OPEN')");
            ps.setInt(1, userId);
            ps.setString(2, title);
            ps.setString(3, description);
            
            int i = ps.executeUpdate();
            
            if (i > 0) {
                resp.sendRedirect("userDashboard.jsp");
            } else {
                resp.getWriter().println("<h3 style='color:red;'>Failed to create ticket. Try again!</h3>");
            }
            
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            resp.getWriter().println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
}