package com.tap.DAOIMPL;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.orderDAO;
import com.tap.model.Order;
import com.tap.util.DBConnection;

public class orderDAOIMPL implements orderDAO{
	
	private static final String INSERT_QUEREY =
			"INSERT INTO `order` (UserId,RestaurantId,OrderDate,TotalAmount,Status,Payment) VALUES(?,?,?,?,?,?)";
	
	private static final String SELECT_QUEREY="SELECT * FROM  `order` WHERE OrderId=?";
	
	private static final String UPDATE_QUEREY="UPDATE `order` set UserId=?, RestaurantId=?, OrderDate=?,"
			+ "TotalAmount=?, Status=?,Payment=?  WHERE OrderId= ?";
	
	private static final String DELETE_QUEREY="DELETE  from `order` WHERE OrderId=?";
	
	
	private static final String SELECT_ALL_QUEREY= "SELECT * FROM `Order`";
	
	private static final String GET_BY_USER =
			"SELECT * FROM `order` WHERE UserId=? ORDER BY OrderDate DESC";
	
	
	

	@Override
	public void addOrder(Order order) {

	    Connection connection = DBConnection.getConnection();

	    try {

	        PreparedStatement pstmt =
	                connection.prepareStatement(INSERT_QUEREY);

	        pstmt.setInt(1, order.getUserId());
	        pstmt.setInt(2, order.getRestaurantId());
	        pstmt.setTimestamp(3, order.getOrderDate());
	        pstmt.setInt(4, order.getTotalAmount());
	        pstmt.setString(5, order.getStatus());
	        pstmt.setString(6, order.getPayment());

	        pstmt.executeUpdate();

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}

	@Override
	public Order getOrder(int orderId) {
		Order order=null;
		Connection connection = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = connection.prepareStatement(SELECT_QUEREY);
			
			pstmt.setInt(1, orderId);
			
			ResultSet rest = pstmt.executeQuery();
			
			while(rest.next()) {
				int orderid=rest.getInt("OrderId");
				int userid=rest.getInt("UserId");
				int restaurantid=rest.getInt("RestaurantId");
				Timestamp orderdate=rest.getTimestamp("OrderDate");
				int totalamount=rest.getInt("TotalAmount");
				String status=rest.getString("Status");
				String paymentmethod=rest.getString("Payment");
				
				 order = new Order(orderid, userid, restaurantid, orderdate, totalamount, status, paymentmethod);
				
			}
	
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return order ;
	}

	@Override
	public void UpdateOrder(Order order) {
			Connection connection = DBConnection.getConnection();
				try {
					PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUEREY);
					
					
					
					pstmt.setInt(1, order.getUserId());
					pstmt.setInt(2, order.getRestaurantId());
					pstmt.setTimestamp(3, order.getOrderDate());
					pstmt.setInt(4, order.getTotalAmount());
					pstmt.setString(5, order.getStatus());
					pstmt.setString(6, order.getPayment());
					pstmt.setInt(7, order.getOrderId());
					pstmt.executeUpdate();
					
					
					
				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
				
				
		
		
		
		
		
		
		
		
		
		
		
	}

	@Override
	public void deleteOrder(int orderId) {

		Connection connection = DBConnection.getConnection();
				try {
					PreparedStatement pstmt = connection.prepareStatement(DELETE_QUEREY);
					
					pstmt.setInt(1, orderId);
					
					pstmt.executeUpdate();
					
					
					
				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
		
		
		
	}

	@Override
	public List<Order> getAllOrders() {
		

		Connection connection = DBConnection.getConnection();
		ArrayList<Order> list = new ArrayList<Order>();
		try {
			Statement stmt = connection.createStatement();
			
			ResultSet rest = stmt.executeQuery(SELECT_ALL_QUEREY);
			

			while(rest.next()) {
				int orderid=rest.getInt("OrderId");
				int userid=rest.getInt("UserId");
				int restaurantid=rest.getInt("RestaurantId");
				Timestamp orderdate=rest.getTimestamp("OrderDate");
				int totalamount=rest.getInt("TotalAmount");
				String status=rest.getString("Status");
				String paymentmethod=rest.getString("Payment");
				
				Order order = new Order(orderid, userid, restaurantid, orderdate, totalamount, status, paymentmethod);
				
				list.add(order);
				
				
			}
	
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		return list;
	}
	
	@Override
	public List<Order> getOrdersByUserId(int userId) {

	    List<Order> list = new ArrayList<>();

	    try {

	        Connection con =
	                DBConnection.getConnection();

	        PreparedStatement pstmt =
	                con.prepareStatement(GET_BY_USER);

	        pstmt.setInt(1, userId);

	        ResultSet rs =
	                pstmt.executeQuery();

	        while(rs.next()) {

	            Order order =
	                new Order(
	                        rs.getInt("OrderId"),
	                        rs.getInt("UserId"),
	                        rs.getInt("RestaurantId"),
	                        rs.getTimestamp("OrderDate"),
	                        rs.getInt("TotalAmount"),
	                        rs.getString("Status"),
	                        rs.getString("Payment")
	                );

	            list.add(order);
	        }

	    }
	    catch(Exception e) {
	        e.printStackTrace();
	    }

	    return list;
	}

}
