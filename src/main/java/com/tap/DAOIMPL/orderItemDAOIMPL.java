package com.tap.DAOIMPL;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.orderItemDAO;
import com.tap.model.OrderItem;
import com.tap.util.DBConnection;

public class orderItemDAOIMPL implements orderItemDAO {

	private static final String INSERT = "INSERT INTO orderitem(OrderID,MenuID,Quantity,ItemTotal) VALUES(?,?,?,?)";

	private static final String GET_ONE = "SELECT * FROM orderitem WHERE OrderItemID=?";

	private static final String GET_ALL = "SELECT * FROM orderitem";

	private static final String UPDATE = "UPDATE orderitem SET OrderID=?, MenuID=?, Quantity=?, ItemTotal=? WHERE OrderItemID=?";

	private static final String DELETE = "DELETE FROM orderitem WHERE OrderItemID=?";

	@Override
	public void addOrderItem(OrderItem orderItem) {

		try {
			Connection con = DBConnection.getConnection();

			PreparedStatement pstmt = con.prepareStatement(INSERT);

			pstmt.setInt(1, orderItem.getOrderId());
			pstmt.setInt(2, orderItem.getMenuId());
			pstmt.setInt(3, orderItem.getQuantity());
			pstmt.setDouble(4, orderItem.getItemTotal());

			pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public OrderItem getOrderItem(int orderItemId) {

		OrderItem item = null;

		try {
			Connection con = DBConnection.getConnection();

			PreparedStatement pstmt = con.prepareStatement(GET_ONE);

			pstmt.setInt(1, orderItemId);

			ResultSet rs = pstmt.executeQuery();

			if (rs.next()) {

				item = new OrderItem();

				item.setOrderItemId(rs.getInt("OrderItemID"));
				item.setOrderId(rs.getInt("OrderID"));
				item.setMenuId(rs.getInt("MenuID"));
				item.setQuantity(rs.getInt("Quantity"));
				item.setItemTotal(rs.getDouble("ItemTotal"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return item;
	}

	@Override
	public List<OrderItem> getAllOrderItems() {

		List<OrderItem> list = new ArrayList<>();

		try {
			Connection con = DBConnection.getConnection();

			PreparedStatement pstmt = con.prepareStatement(GET_ALL);

			ResultSet rs = pstmt.executeQuery();

			while (rs.next()) {

				OrderItem item = new OrderItem();

				item.setOrderItemId(rs.getInt("OrderItemID"));
				item.setOrderId(rs.getInt("OrderID"));
				item.setMenuId(rs.getInt("MenuID"));
				item.setQuantity(rs.getInt("Quantity"));
				item.setItemTotal(rs.getDouble("ItemTotal"));

				list.add(item);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public void updateOrderItem(OrderItem orderItem) {

		try {
			Connection con = DBConnection.getConnection();

			PreparedStatement pstmt = con.prepareStatement(UPDATE);

			pstmt.setInt(1, orderItem.getOrderId());
			pstmt.setInt(2, orderItem.getMenuId());
			pstmt.setInt(3, orderItem.getQuantity());
			pstmt.setDouble(4, orderItem.getItemTotal());
			pstmt.setInt(5, orderItem.getOrderItemId());

			pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteOrderItem(int orderItemId) {

		try {
			Connection con = DBConnection.getConnection();

			PreparedStatement pstmt = con.prepareStatement(DELETE);

			pstmt.setInt(1, orderItemId);

			pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}