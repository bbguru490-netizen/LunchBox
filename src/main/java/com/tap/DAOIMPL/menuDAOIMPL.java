package com.tap.DAOIMPL;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.menuDAO;
import com.tap.model.Menu;
import com.tap.util.DBConnection;

public class menuDAOIMPL implements menuDAO {

    private static final String INSERT_MENU =
        "INSERT INTO menu(RestaurantID, ItemName, Description, Price, IsAvailable, ImagePath) VALUES (?, ?, ?, ?, ?, ?)";

    private static final String GET_MENU_BY_ID =
        "SELECT * FROM menu WHERE MenuID = ?";

    private static final String GET_MENU_BY_RESTAURANT_ID =
        "SELECT * FROM menu WHERE RestaurantID = ?";

    private static final String UPDATE_MENU =
        "UPDATE menu SET ItemName=?, Description=?, Price=?, IsAvailable=?, ImagePath=? WHERE MenuID=?";

    private static final String DELETE_MENU =
        "DELETE FROM menu WHERE MenuID=?";

    @Override
    public void addMenu(Menu menu) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement pstmt = con.prepareStatement(INSERT_MENU);

            pstmt.setInt(1, menu.getRestaurantId());
            pstmt.setString(2, menu.getIteamName());
            pstmt.setString(3, menu.getDescription());
            pstmt.setDouble(4, menu.getPrice());
            pstmt.setBoolean(5, menu.isAvailable());
            pstmt.setString(6, menu.getImagePath());

            pstmt.executeUpdate();
            System.out.println("Menu item added successfully");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public Menu getMenuById(int menuId) {
        Menu menu = null;

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement pstmt = con.prepareStatement(GET_MENU_BY_ID);
            pstmt.setInt(1, menuId);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                menu = extractMenu(rs);
            }

            
            
            
            
        } catch (Exception e) {
            e.printStackTrace();
        }

        return menu;
    }

    @Override
	public String toString() {
		return "menuDAOIMPL [getClass()=" + getClass() + ", hashCode()=" + hashCode() + ", toString()="
				+ super.toString() + "]";
	}

	@Override
    public List<Menu> getMenuByRestaurantId(int restaurantId) {
        List<Menu> menuList = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement pstmt = con.prepareStatement(GET_MENU_BY_RESTAURANT_ID);
            pstmt.setInt(1, restaurantId);

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                menuList.add(extractMenu(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return menuList;
    }

    @Override
    public void updateMenu(Menu menu) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement pstmt = con.prepareStatement(UPDATE_MENU);

            pstmt.setString(1, menu.getIteamName());
            pstmt.setString(2, menu.getDescription());
            pstmt.setDouble(3, menu.getPrice());
            pstmt.setBoolean(4, menu.isAvailable());
            pstmt.setString(5, menu.getImagePath());
            pstmt.setInt(6, menu.getMenuId());

            pstmt.executeUpdate();
            System.out.println("Menu item updated successfully");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteMenu(int menuId) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement pstmt = con.prepareStatement(DELETE_MENU);
            pstmt.setInt(1, menuId);

            pstmt.executeUpdate();
            System.out.println("Menu item deleted successfully");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private Menu extractMenu(ResultSet rs) throws SQLException {
        return new Menu(
            rs.getInt("MenuID"),
            rs.getInt("RestaurantID"),
            rs.getString("ItemName"),
            rs.getString("Description"),
            rs.getDouble("Price"),
            rs.getBoolean("IsAvailable"),
            rs.getString("ImagePath")
        );
    }
}