package com.tap.daoImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.MenuDAO;
import com.tap.model.MenuItem;
import com.tap.util.DBConnection;

public class MenuDAOImpl implements MenuDAO {

    @Override
    public List<MenuItem> getMenuByRestaurant(int restaurantId) {
        List<MenuItem> list = new ArrayList<>();
        String sql = "SELECT * FROM menu WHERE restaurantId=?";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, restaurantId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    MenuItem m = new MenuItem();
                    m.setMenuId(rs.getInt("menuId"));
                    m.setItemName(rs.getString("itemName"));
                    m.setPrice(rs.getDouble("price"));
                    m.setDescription(rs.getString("description"));
                    m.setAvailable(rs.getBoolean("isAvailable"));
                    m.setImagePath(rs.getString("imagePath"));
                    list.add(m);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public int addMenu(MenuItem menuItem) {
        System.out.println("Adding Menu Item: " + menuItem);
        String sql = "INSERT INTO menu (restaurantId, itemName, description, price, isAvailable, imagePath) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection connection = DBConnection.getConnection();
                PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, menuItem.getRestaurantId());
            ps.setString(2, menuItem.getItemName());
            ps.setString(3, menuItem.getDescription());
            ps.setDouble(4, menuItem.getPrice());
            ps.setBoolean(5, menuItem.isAvailable());
            ps.setString(6, menuItem.getImagePath());

            return ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

}
