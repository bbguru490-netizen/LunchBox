package com.tap.DAOIMPL;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.restaurantDAO;
import com.tap.model.restaurant;
import com.tap.util.DBConnection;

public class restaurantDAOIMPL implements restaurantDAO{
				
			private static final String INSERET_QUEREY="INSERT INTO restaurant (Name,CuisineType,"
					+ "DeliveryTime,Address,Rating,IsActive )VALUES ( ?, ?, ?, ?, ?,?)";
			

			public static final String SELECT_QUERY="SELECT * FROM restaurant where  RestaurantId = ?";
			
			private static final String UPDATE_QUEREY="UPDATE restaurant set Name=?, "
					+ "CuisineType=?, DeliveryTime=? , Address=?,Rating=?, IsActive=?  WHERE RestaurantId=? ";
			
			private static final String DELETE_QUEREY="DELETE FROM restaurant where RestaurantId= ?";
			
			private static final String SELECT_ALL_QUEREY="SELECT * FROM restaurant";
	
			private static final String SEARCH_QUERY =
					"SELECT * FROM restaurant WHERE Name LIKE ?";
		

//		private static final String DBConnetion = null;

		@Override
		public void addrestaurant(restaurant restaurant) {
			Connection connection =DBConnection.getConnection();
			
					try {
						PreparedStatement pstmt =connection.prepareStatement(INSERET_QUEREY);
						
						pstmt.setString(1, restaurant.getName());
						pstmt.setString(2, restaurant.getCuisineType());
						pstmt.setInt(3, restaurant.getDeliveryTime());
						pstmt.setString(4, restaurant.getAddress());
						pstmt.setFloat(5, restaurant.getRating());
						pstmt.setBoolean(6, restaurant.getIsActive());
						
						
						pstmt.executeUpdate();
						
						
						
					} catch (SQLException e) {
						// TODO Auto-generated catch block
						e.printStackTrace();
					}
			
		}
		
		@Override
		public restaurant getRestaurant(int RestaurantId) {

		    restaurant rest1 = null;

		    Connection connection = DBConnection.getConnection();

		    try {

		        PreparedStatement pstmt = connection.prepareStatement(SELECT_QUERY);

		        pstmt.setInt(1, RestaurantId);

		        ResultSet res = pstmt.executeQuery();

		        while (res.next()) {

		            int id = res.getInt("RestaurantId");
		            String name = res.getString("Name");
		            String custype = res.getString("CuisineType");
		            int DeliveryTime = res.getInt("DeliveryTime");
		            String Address = res.getString("Address");
		            float Rating = res.getFloat("Rating");
		            boolean isactive = res.getBoolean("IsActive");

		            String imagePath = res.getString("ImagePath");

		            rest1 = new restaurant(
		                    id,
		                    name,
		                    custype,
		                    DeliveryTime,
		                    Address,
		                    Rating,
		                    isactive,
		                    imagePath);
		        }

		    } catch (SQLException e) {
		        e.printStackTrace();
		    }

		    return rest1;
		}
		
		
		
		
		
		

		@Override
		public void updateRestaurant(restaurant restaurant) {
				
			Connection connection =DBConnection.getConnection();
			
			try {
				PreparedStatement pstmt =connection.prepareStatement(UPDATE_QUEREY);
				
				pstmt.setString(1, restaurant.getName());
				pstmt.setString(2, restaurant.getCuisineType());
				pstmt.setInt(3, restaurant.getDeliveryTime());
				pstmt.setString(4, restaurant.getAddress());
				pstmt.setFloat(5, restaurant.getRating());
				pstmt.setBoolean(6, restaurant.getIsActive());
				pstmt.setInt(7,restaurant.getRestaurantId());
				
				
				pstmt.executeUpdate();
				
				
				
				
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
		}

		@Override
		public void deleteRestaurant(int restaurant) {

			Connection connection = DBConnection.getConnection();
			
			try {
				PreparedStatement pstmt = connection.prepareStatement(DELETE_QUEREY);
				
				pstmt.setInt(1, restaurant);
				
				pstmt.executeUpdate();
				
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
			
			
		}
		
		

		@Override
		public List<restaurant> getAllRestaurant() {

		    Connection connection = DBConnection.getConnection();

		    ArrayList<restaurant> list = new ArrayList<>();

		    try {

		        Statement stmt = connection.createStatement();

		        ResultSet rst = stmt.executeQuery(SELECT_ALL_QUEREY);

		        while (rst.next()) {

		            int id = rst.getInt("RestaurantId");
		            String name = rst.getString("Name");
		            String type = rst.getString("CuisineType");
		            int deliverytime = rst.getInt("DeliveryTime");
		            String address = rst.getString("Address");
		            float rating = rst.getFloat("Rating");
		            boolean active = rst.getBoolean("IsActive");

		            String imagePath = rst.getString("ImagePath");

		            restaurant restaurant = new restaurant(
		                    id,
		                    name,
		                    type,
		                    deliverytime,
		                    address,
		                    rating,
		                    active,
		                    imagePath);

		            list.add(restaurant);
		        }

		    } catch (SQLException e) {
		        e.printStackTrace();
		    }

		    return list;
		}
		
		@Override
		public List<restaurant> searchRestaurant(
		        String name) {

		    List<restaurant> list =
		            new ArrayList<>();

		    try {

		        Connection con =
		                DBConnection.getConnection();

		        PreparedStatement pstmt =
		                con.prepareStatement(
		                        SEARCH_QUERY);

		        pstmt.setString(
		                1,
		                "%" + name + "%");

		        ResultSet rs =
		                pstmt.executeQuery();

		        while(rs.next()) {

		            restaurant r =
		                    new restaurant(
		                            rs.getInt("RestaurantId"),
		                            rs.getString("Name"),
		                            rs.getString("CuisineType"),
		                            rs.getInt("DeliveryTime"),
		                            rs.getString("Address"),
		                            rs.getFloat("Rating"),
		                            rs.getBoolean("IsActive"),
		                            rs.getString("ImagePath")
		                    );

		            list.add(r);
		        }

		    }
		    catch(Exception e) {
		        e.printStackTrace();
		    }

		    return list;
		}
		
		
		
}
