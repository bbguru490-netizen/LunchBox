package com.tap.DAO;

import java.util.List;

import com.tap.model.Order;

public interface orderDAO {
	
		void addOrder(Order order);
											
		Order getOrder(int orderId);
										
		void UpdateOrder(Order order);
										
		void deleteOrder(int orderId);	
		
		List<Order>getAllOrders();
		
		List<Order> getOrdersByUserId(int userId);

}
