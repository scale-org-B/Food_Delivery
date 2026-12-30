package com.tap.dao;

import java.util.List;

import com.tap.model.MenuItem;

public interface MenuDAO {

	List<MenuItem> getMenuByRestaurant(int restaurantId);

	int addMenu(MenuItem menuItem);

}
