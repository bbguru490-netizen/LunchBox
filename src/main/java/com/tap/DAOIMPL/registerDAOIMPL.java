package com.tap.DAOIMPL;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.tap.model.register;

public class registerDAOIMPL {
	
	private static final String url="jdbc:mysql://Localhost:3306/fooddeliveryapplication";
	private static final String username="root";
	private static final String password="root2003";
	
	
	private static final String INSERT_QUERY="INSERT INTO register(name,email,password) values (?,?,?)";
	
public void addRegister(register r) {
	
try{
	Class.forName("com.mysql.cj.jdbc.Driver");
	
	Connection connection =DriverManager.getConnection(url,username,password);
	 
	 PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERY);
	 
	 
	 pstmt.setString(1,r.getName());
	 pstmt.setString(2, r.getEmail());
	 pstmt.setString(3, r.getPassword());
	 
	 
	 pstmt.executeUpdate();	 
	 
}
catch (ClassNotFoundException  e ) {
e.printStackTrace();		
} catch (SQLException e1) {
	// TODO Auto-generated catch block
	e1.printStackTrace();
}
}
	
	

}
