package com.tap.DAO;

import java.util.List;

import com.tap.model.Menu;


public interface menuDAO {
	
	void addMenu(Menu menu);
	
	Menu getMenuById (int menuId);
	
	void updateMenu(Menu menu);
	
	void deleteMenu(int menuId);
	
	List<Menu> getMenuByRestaurantId(int restaurantId);

}
