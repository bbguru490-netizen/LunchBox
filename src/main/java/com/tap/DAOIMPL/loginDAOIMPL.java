
package com.tap.DAOIMPL;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.tap.DAO.loginDAO;
import com.tap.model.register;
import com.tap.util.DBConnection;

public class loginDAOIMPL implements loginDAO {

    private static final String CHECK_LOGIN =
            "SELECT * FROM register WHERE email = ? AND password = ?";

    @Override
    public boolean checkLogin(String email, String password) {

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(CHECK_LOGIN);
            pstmt.setString(1, email);
            pstmt.setString(2, password);

            ResultSet rs = pstmt.executeQuery();

            return rs.next();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    @Override
    public register getUser(String email,
                            String password) {

        register user = null;

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
            	    "SELECT * FROM register WHERE email=? AND password=?";

            PreparedStatement pstmt =
                    con.prepareStatement(sql);

            pstmt.setString(1, email);
            pstmt.setString(2, password);

            ResultSet rs =
                    pstmt.executeQuery();

            if (rs.next()) {

            	user = new register(
            	        rs.getInt("id"),
            	        rs.getString("name"),
            	        rs.getString("email"),
            	        rs.getString("password")
            	);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }
}