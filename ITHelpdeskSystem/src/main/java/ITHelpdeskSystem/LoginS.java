package ITHelpdeskSystem;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.mysql.cj.protocol.Resultset;

public class LoginS extends HttpServlet {

	public void doPost(HttpServletRequest req,HttpServletResponse resp) throws ServletException,IOException{
		
		PrintWriter pw=resp.getWriter();
		
		
		String name=req.getParameter("txtname");
		String role=req.getParameter("role");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			System.out.println("Driver class loaded");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/it_helpdesk_db?user=root&&password=Parvez@712");
			System.out.println("Connection established");
			
			PreparedStatement ps=con.prepareStatement("select * from users where name=? and role=?");
			ps.setString(1, name);
			ps.setString(2, role);
			
			ResultSet rs=ps.executeQuery();
			
			if(rs.next()) {
				
				String dbname=rs.getString("name");
				String dbrole=rs.getString("role");
				
				
				HttpSession session = req.getSession();
				session.setAttribute("name",dbname );
				session.setAttribute("role", dbrole);
				session.setAttribute("userId", rs.getInt("id"));
				
				if("admin".equalsIgnoreCase(role)) {
					
					resp.sendRedirect("adminDashboard.jsp");
				}else if("technician".equalsIgnoreCase(role)){
					
					resp.sendRedirect("technicianDashboard.jsp");
				}else {
				
					
					resp.sendRedirect("userDashboard.jsp");
				}
				
			}else {
				
				pw.println("<html><body style='background-color:red;'><h1 style='color:white;'>Invalid Email or Password! <a href='login.html' style='color:white;'>Try Again</a></h1></body></html>");
			}
			
			
			
			
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
}
