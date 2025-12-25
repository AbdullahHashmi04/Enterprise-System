package servlets;
/* Name:Enzo Licona
Course: CNT 4714 – Fall 2025 – Project Four
Assignment title: A Three-Tier Distributed Web-Based Application
Date: December 1, 2025
*/

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import dBHandlers.ProjectDBHandler;

public class ClientUserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String sqlCommand = request.getParameter("inputField");
		String action = request.getParameter("action");

		String[] splited = sqlCommand.split("\\s+");
		String errormsg = null;
		
		List<List<String>> listOflists = null;

		ProjectDBHandler dbHandler = new ProjectDBHandler();
		try {
			if(splited[0].equalsIgnoreCase("select")) {
			
				listOflists = dbHandler.runSelectQuery(sqlCommand);				
		        request.setAttribute("listOflists", listOflists);

			}else if(action.equals("Clear")) {
				request.setAttribute("listOflists", null);;
			}
			else if(splited[0].equalsIgnoreCase("insert")){
				 errormsg = "Error executing the SQL statement:\n INSERT command denied to user 'client@localhost'";
				request.setAttribute("errorMsg", errormsg);
			}
			else if(splited[0].equalsIgnoreCase("update")) {
				errormsg = "Error executing the SQL statement:\n UPDATE command denied to user 'client@localhost'";
				request.setAttribute("errorMsg", errormsg);
			}
			else if(splited[0].equalsIgnoreCase("delete")) {
				errormsg = "Error executing the SQL statement:\n DELETE command denied to user 'client@localhost'";
				request.setAttribute("errorMsg", errormsg);
			}
			else {
				errormsg = "Access Denied to User";
				request.setAttribute("errorMsg", errormsg);
			}
		} catch (ClassNotFoundException | SQLException e) {
			
			e.printStackTrace();
			 errormsg = "Error executing the SQL statement:\n"+e.getMessage();
			request.setAttribute("errorMsg", errormsg);
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			 errormsg = "Error executing the SQL statement:\n"+e.getMessage();
			request.setAttribute("errorMsg", errormsg);
		}
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("clientHome.jsp");
        dispatcher.forward(request,response);
		
	}

}
