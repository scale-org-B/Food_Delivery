package com.tap.daoImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.tap.dao.OrderItemDAO;
import com.tap.model.OrderItem;
import com.tap.util.DBConnection;

public class OrderItemImpl implements OrderItemDAO {

    @Override
    public void addOrderItem(OrderItem item) {
        String sql = "INSERT INTO order_items(orderId,menuId,quantity,totalAmount) VALUES(?,?,?,?)";

        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, item.getOrderId());
            ps.setInt(2, item.getMenuId());
            ps.setInt(3, item.getQuantity());
            ps.setDouble(4, item.getTotalAmount());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

    }

}
