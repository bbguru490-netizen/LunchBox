package com.tap.DAO;

import com.tap.model.register;

public interface loginDAO {
	boolean checkLogin(String email, String password);
	register getUser(String email, String password);
}
