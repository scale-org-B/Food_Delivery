<%-- FIXED VERSION --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <%@ page import="com.tap.model.MenuItem, java.util.List" %>
            <!DOCTYPE html>
            <html lang="en">
            <!-- Corrected Content -->
            <form action="CartServlet" method="post" style="margin-top: 24px;">
                <input type="hidden" name="action" value="add">
                <input type="hidden" name="itemId" value="<%= item.getMenuId() %>">
                <input type="hidden" name="restaurantId" value="<%= request.getAttribute(" restaurantId") %>">
                <input type="hidden" name="name" value="<%= item.getItemName() %>">
                <input type="hidden" name="price" value="<%= item.getPrice() %>">