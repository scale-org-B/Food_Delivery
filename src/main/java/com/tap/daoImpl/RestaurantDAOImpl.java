package com.tap.daoImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.RestaurantDAO;
import com.tap.model.Restaurant;
import com.tap.util.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO {

	@Override
	public List<Restaurant> getAllRestaurants() {
		List<Restaurant> list = new ArrayList<>();
		String sql = "SELECT * FROM restaurant";

		try (Connection connection = DBConnection.getConnection();
				Statement st = connection.createStatement();
				ResultSet rs = st.executeQuery(sql)) {

			while (rs.next()) {
				Restaurant r = new Restaurant();
				r.setRestaurantId(rs.getInt("restaurantId"));
				r.setName(rs.getString("name"));
				r.setCuisineType(rs.getString("cuisineType"));
				r.setAddress(rs.getString("address"));
				r.setDeliveryTime(rs.getDouble("deliveryTime"));
				r.setRating(rs.getDouble("rating"));
				r.setActive(rs.getBoolean("isActive"));
				r.setImagePath(rs.getString("imagePath"));
				list.add(r);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public int addRestaurant(Restaurant restaurant) {
		String sql = "INSERT INTO restaurant (name, cuisineType, deliveryTime, address, rating, isActive, imagePath) VALUES (?, ?, ?, ?, ?, ?, ?)";
		try (Connection connection = DBConnection.getConnection();
				PreparedStatement ps = connection.prepareStatement(sql)) {

			ps.setString(1, restaurant.getName());
			ps.setString(2, restaurant.getCuisineType());
			ps.setDouble(3, restaurant.getDeliveryTime());
			ps.setString(4, restaurant.getAddress());
			ps.setDouble(5, restaurant.getRating());
			ps.setBoolean(6, restaurant.isActive());
			ps.setString(7, restaurant.getImagePath());

			return ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return 0;
	}
	
	@Override
	public int deleteRestaurant(int restaurantId) {

	    String sql = "DELETE FROM restaurant WHERE restaurantId = ?";

	    try (Connection connection = DBConnection.getConnection();
	         PreparedStatement ps = connection.prepareStatement(sql)) {

	        ps.setInt(1, restaurantId);

	        return ps.executeUpdate();   // returns number of rows deleted

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return 0;
	}


	
	
}
