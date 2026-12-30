package com.tap.dao;

import java.util.List;

import com.tap.model.Order;

public interface OrderDAO {
	int placeOrder(Order order);

	List<Order> getAllOrders();

}
