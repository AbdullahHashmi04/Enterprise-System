package servlets;
/* Name:Enzo Licona
Course: CNT 4714 – Fall 2025 – Project Four
Assignment title: A Three-Tier Distributed Web-Based Application
Date: December 1, 2025
*/

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import dBHandlers.ProjectDBHandler;

public class JobsInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
  
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String Jnum = request.getParameter("jnum");
		String Jname = request.getParameter("jname");
		String NumofWorkers = request.getParameter("numworkers");
		String City = request.getParameter("city");
		String button = request.getParameter("action");
		
		String sqlCommand = "Insert into jobs(jnum,jname,numworkers,city) values(?,?,?,?)";
		
		String successMsg = ("New suppliers record:"+"("+Jnum+","+Jname+","+NumofWorkers+","+City+")"+" - "+"successfully entered int database.");
		ProjectDBHandler dbHandler = new ProjectDBHandler();
		Connection connection = null;
		PreparedStatement statement = null;
		if("clear".equals(button)) {
			request.setAttribute("successMsg", null);
			request.setAttribute("errorMsg", null);
			response.sendRedirect("dataEntryHome.jsp");
		}else if("Execute".equals(button)) {
		try {
			connection = dbHandler.getConnection();
			statement = connection.prepareStatement(sqlCommand);
		
		statement.setString(1, Jnum);
		statement.setString(2, Jname);
		statement.setString(3, NumofWorkers);
		statement.setString(4, City);
		statement.executeUpdate();
		request.setAttribute("successMsg", successMsg);
		}
		
		 catch (ClassNotFoundException | SQLException e) {
			
			e.printStackTrace();
			
			request.setAttribute("errorMsg", e.getMessage());

			
		}
			 catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			request.setAttribute("errorMsg", e.getMessage());

		}
		
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("dataEntryHome.jsp");
        dispatcher.forward(request,response);
	}
	}
}
