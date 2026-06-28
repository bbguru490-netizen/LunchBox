package com.tap.model;

import java.sql.Timestamp;

public class Order {
	
	private int orderId;
	private int UserId;
	private int RestaurantId;
	private Timestamp OrderDate;
	private int TotalAmount;
	private String Status;
	private String Payment;
	
	public Order() {
		
	}
	
	

	public Order(int orderId, int userId, int restaurantId, Timestamp orderDate, int totalAmount, String status,
			String payment) {
		super();
		this.orderId = orderId;
		UserId = userId;
		RestaurantId = restaurantId;
		OrderDate = orderDate;
		TotalAmount = totalAmount;
		Status = status;
		Payment = payment;
	}



	public Order(int userId, int restaurantId, Timestamp orderDate, int totalAmount, String status, String payment) {
		super();
		UserId = userId;
		RestaurantId = restaurantId;
		OrderDate = orderDate;
		TotalAmount = totalAmount;
		Status = status;
		Payment = payment;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public int getUserId() {
		return UserId;
	}

	public void setUserId(int userId) {
		UserId = userId;
	}

	public int getRestaurantId() {
		return RestaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		RestaurantId = restaurantId;
	}

	public Timestamp getOrderDate() {
		return OrderDate;
	}

	public void setOrderDate(Timestamp orderDate) {
		OrderDate = orderDate;
	}

	public int getTotalAmount() {
		return TotalAmount;
	}

	public void setTotalAmount(int totalAmount) {
		TotalAmount = totalAmount;
	}

	public String getStatus() {
		return Status;
	}

	public void setStatus(String status) {
		Status = status;
	}

	public String getPayment() {
		return Payment;
	}

	public void setPayment(String payment) {
		Payment = payment;
	}

	@Override
	public String toString() {
		return "Order [orderId=" + orderId + ", UserId=" + UserId + ", RestaurantId=" + RestaurantId + ", OrderDate="
				+ OrderDate + ", TotalAmount=" + TotalAmount + ", Status=" + Status + ", Payment=" + Payment + "]";
	}
	
	
	
	
	
	

}
