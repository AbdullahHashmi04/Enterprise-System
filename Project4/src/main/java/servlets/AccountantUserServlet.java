package servlets;
/* Name:Enzo Licona
Course: CNT 4714 – Fall 2025 – Project Four
Assignment title: A Three-Tier Distributed Web-Based Application
Date: December 1, 2025
*/

import java.io.IOException;
import java.util.List;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import dBHandlers.ProjectDBHandler;

public class AccountantUserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		ProjectDBHandler dbHandler = new ProjectDBHandler();
		String sqlCommand = null;
		String buttonAction = request.getParameter("action");
		
		String selectedQuery = request.getParameter("choice");
		List<List<String>> listOflists = null;
		try {
		if(buttonAction.equals("Execute")) {
			
			if(selectedQuery.equals("MaxValueSupplier")) {
			
		 sqlCommand = "SELECT MAX(STATUS) from suppliers;";
		 listOflists = dbHandler.runSelectQuery(sqlCommand);
		 request.setAttribute("listOflists", listOflists);	
		} 
			else if(selectedQuery.equals("TotalWeight")) {
			
			sqlCommand = "SELECT SUM(WEIGHT) FROM project4.parts;";
			listOflists = dbHandler.runSelectQuery(sqlCommand);
			request.setAttribute("listOflists", listOflists);	
		} 
			else if(selectedQuery.equals("TotalShipments")) {
			
			sqlCommand = "SELECT COUNT(*) FROM project4.shipments;";
			listOflists = dbHandler.runSelectQuery(sqlCommand);
			request.setAttribute("listOflists", listOflists);	
		} 
			else if(selectedQuery.equals("JobandWorkers")) {
			
			sqlCommand = "SELECT jname, numworkers FROM jobs WHERE numworkers = (SELECT MAX(numworkers) FROM jobs);";
			listOflists = dbHandler.runSelectQuery(sqlCommand);
			request.setAttribute("listOflists", listOflists);	
		} 
			else if(selectedQuery.equals("NameandStatus")) {
			
			sqlCommand = "select snum,status from project4.suppliers;";
			listOflists = dbHandler.runSelectQuery(sqlCommand);
			request.setAttribute("listOflists", listOflists);	
		}
		}else if(buttonAction.equals("Clear")) {
			request.setAttribute("listOflists", null);
		}
		}catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
			String errormsg = "Error executing the SQL statement:\n"+e.getMessage();
			request.setAttribute("errorMsg", errormsg);
		}	
			
		
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("accountantHome.jsp");
        dispatcher.forward(request,response);
		
	}

	}