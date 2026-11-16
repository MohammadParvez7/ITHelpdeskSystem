package ITHelpdeskSystem;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class RegisterS extends HttpServlet {

	
	public void doPost(HttpServletRequest req,HttpServletResponse resp) throws ServletException,IOException{
		
		PrintWriter pw=resp.getWriter();
		
		String name=req.getParameter("txtname");
		String email=req.getParameter("txtemail");
		String password=req.getParameter("txtpassword");
		String  role=req.getParameter("role");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			System.out.println("Driver Class Loaded");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/it_helpdesk_db?user=root&&password=Parvez@712");
			System.out.println("Connection established");
			
			PreparedStatement ps=con.prepareStatement("INSERT INTO users(name, email, password_hash, role) VALUES (?, ?, ?, ?)");
			ps.setString(1, name);
			ps.setString(2, email);
			ps.setString(3, password);
			ps.setString(4, role);
			
			int result=ps.executeUpdate();
			
			if(result>0) {
				
				resp.sendRedirect("login.html");
			}else {
				pw.println("<html><body style='background-color:red;'><h1 style='color:white;'>Invalid Email or Password! <a href='login.html' style='color:white;'>Try Again</a></h1></body></html>");
			}
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}
}
