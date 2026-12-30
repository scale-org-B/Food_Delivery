package com.tap.dao;

import java.util.List;

import com.tap.model.Restaurant;

public interface RestaurantDAO {

	List<Restaurant> getAllRestaurants();

	int addRestaurant(Restaurant restaurant);
	int deleteRestaurant(int restaurantId);


}
