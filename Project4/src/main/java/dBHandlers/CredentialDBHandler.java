package dBHandlers;
/* Name:Enzo Licona
Course: CNT 4714 – Fall 2025 – Project Four
Assignment title: A Three-Tier Distributed Web-Based Application
Date: December 1, 2025
*/

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;


public class CredentialDBHandler {

	public static Connection getConnection() throws ClassNotFoundException, SQLException {
		
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection conc = DriverManager.getConnection("jdbc:mysql://localhost:3306/credentialsDB", "root", "Siblings@5");
	return conc;
	
	}
	
	public boolean authenticateUsers(String userName, String password) throws SQLException, ClassNotFoundException {
		
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection conc = getConnection();
		
		String sql = "Select * from usercredentials where login_username=? AND login_password=?";

		PreparedStatement stmt = conc.prepareStatement(sql);
		stmt.setString(1, userName);
		stmt.setString(2, password);
		
		ResultSet rst = stmt.executeQuery();
		
		if(rst.next()) {
			
		return true;
		}
		return false;
		
	
	}
	
	
}
