package com.tap.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
	private static final String url="jdbc:mysql://Localhost:3306/fooddeliveryapplication";
	private static final String username="root";
	private static final String password="root2003";
	
	private static Connection connection =null;
public static Connection getConnection() {
	
try{
	Class.forName("com.mysql.cj.jdbc.Driver");
	
	 connection =DriverManager.getConnection(url,username,password);
}

catch (ClassNotFoundException  e ) {
e.printStackTrace();		
} catch (SQLException e1) {
	// TODO Auto-generated catch block
	e1.printStackTrace();
}
return connection;

	}

}

