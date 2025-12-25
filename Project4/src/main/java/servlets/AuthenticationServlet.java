package servlets;
/* Name:Enzo Licona
Course: CNT 4714 – Fall 2025 – Project Four
Assignment title: A Three-Tier Distributed Web-Based Application
Date: December 1, 2025
*/

import java.io.IOException;
import java.sql.SQLException;

import dBHandlers.CredentialDBHandler;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;

public class AuthenticationServlet extends HttpServlet {
    

	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException,IOException {
		CredentialDBHandler dbHandler = new CredentialDBHandler();
		String User = request.getParameter("fname");
		String Pass = request.getParameter("password");
		String TryAgain = request.getParameter("tryAgain");
		
		try {
			if(dbHandler.authenticateUsers(User,Pass)) {
				if(User.equalsIgnoreCase("root") && Pass.equalsIgnoreCase("rootMAC1$"))
				response.sendRedirect("rootHome.jsp");
				else if(User.equalsIgnoreCase("client") && Pass.equalsIgnoreCase("client"))
					response.sendRedirect("clientHome.jsp");
				else if(User.equalsIgnoreCase("dataentry") && Pass.equalsIgnoreCase("dataentry"))
					response.sendRedirect("dataEntryHome.jsp");	
				else if(User.equalsIgnoreCase("theaccountant") && Pass.equalsIgnoreCase("theaccountant"))
						response.sendRedirect("accountantHome.jsp");
		
			}else if("Again".equals(TryAgain)){
				response.sendRedirect("authenticate.html");
			}
			else {
				response.sendRedirect("authenticationFailed.jsp");
			}
			
			
		} catch (SQLException e) {
		
			e.printStackTrace();
		} catch (ClassNotFoundException e) {
			
			e.printStackTrace();
		}
		
		
		
	}

}
