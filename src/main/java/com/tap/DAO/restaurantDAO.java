package com.tap.DAO;

import java.util.List;

import com.tap.model.restaurant;

public interface restaurantDAO {
		void addrestaurant(restaurant restaurant);
		
		restaurant getRestaurant(int restaurant);
		
		void updateRestaurant(restaurant restaurant);
		
		void deleteRestaurant(int restaurant);
		
		List<restaurant>getAllRestaurant();
		
		List<restaurant> searchRestaurant(String name);

		
		
}
