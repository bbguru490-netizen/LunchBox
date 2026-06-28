package com.tap.model;

public class Menu {
	private int menuId;
	private int restaurantId;
	private String iteamName;
	private String description;
	private double price;
	private boolean isAvailable;
	private String imagePath;
	
	public  Menu () {
		
	}
	
	
	
	

	public Menu(int menuId, int restaurantId, String iteamName, String description, double price, boolean isAvailable,
			String imagePath) {
		super();
		this.menuId = menuId;
		this.restaurantId = restaurantId;
		this.iteamName = iteamName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		this.imagePath = imagePath;
	}





	public Menu(int restaurantId, String iteamName, String description, double price, boolean isAvailable,
			String imagePath) {
		super();
		this.restaurantId = restaurantId;
		this.iteamName = iteamName;
		this.description = description;
		this.price = price;
		this.isAvailable = isAvailable;
		
		this.imagePath = imagePath;
	}

	public int getMenuId() {
		return menuId;
	}

	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}

	public int getRestaurantId() {
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	public String getIteamName() {
		return iteamName;
	}

	public void setIteamName(String iteamName) {
		this.iteamName = iteamName;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public boolean isAvailable() {
		return isAvailable;
	}

	public void setAvailable(boolean isAvailable) {
		this.isAvailable = isAvailable;
	}

	public String getImagePath() {
		return imagePath;
	}

	public void setImagePath(String imagePath) {
		this.imagePath = imagePath;
	}

	@Override
	public String toString() {
		return "menu [menuId=" + menuId + ", restaurantId=" + restaurantId + ", iteamName=" + iteamName
				+ ", description=" + description + ", price=" + price + ", isAvailable=" + isAvailable + ", imagePath="
				+ imagePath + "]";
	}
	
	

}

