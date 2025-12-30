package com.util;

import java.sql.*;

public class DBConnection {
    
	public static Connection getConnection() throws Exception {
		
		Class.forName("com.mysql.cj.jdbc.Driver");
		
		String url="jdbc:mysql://localhost:3306/BloodDonationSystem";
		String username="root";
		String password="Praveen_554";
		
		return DriverManager.getConnection(url, username, password);
	}
}
