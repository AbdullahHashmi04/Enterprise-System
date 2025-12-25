package dBHandlers;
/* Name:Enzo Licona
Course: CNT 4714 – Fall 2025 – Project Four
Assignment title: A Three-Tier Distributed Web-Based Application
Date: December 1, 2025
*/

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class ProjectDBHandler {

	public static Connection getConnection() throws ClassNotFoundException, SQLException {
		
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection conc = DriverManager.getConnection("jdbc:mysql://localhost:3306/project4", "root", "Siblings@5");
	return conc;
	
	}
	

	public int executeUpdate(String sql) throws Exception{
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection connection = getConnection();
	
		Statement statement = connection.createStatement();
		int updatedRows = statement.executeUpdate(sql);
		return updatedRows;
	}
	
	
	public List<List<String>> runSelectQuery(String sql) throws Exception{
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection connection = getConnection();
	
		Statement statement = connection.createStatement();
		ResultSet rs = statement.executeQuery(sql);

		List<List<String>> listOfLists = new ArrayList<List<String>>();
		
		ResultSetMetaData rsMetaData = rs.getMetaData();
	  
	      int count = rsMetaData.getColumnCount();
	      
	      List<String> columnNameList = new ArrayList<>();
	      for(int i = 1; i<=count; i++) {
	         columnNameList.add(rsMetaData.getColumnName(i));
	      }
	      
	      listOfLists.add(columnNameList);
	 
	      while(rs.next()){
	    	  
	    	  List<String> rowData = new ArrayList<>();
	    	  

		      for(int i = 1; i<=count; i++) {
		    	  rowData.add(rs.getString(i));
			  }
	    	  
		      listOfLists.add(rowData);

	      }
	      
	      return listOfLists;
	}
	
}
