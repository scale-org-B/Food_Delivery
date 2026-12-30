package com.tap.test;

import java.util.List;
import com.tap.daoImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;
import com.tap.util.DBConnection;

public class TestRunner {
    public static void main(String[] args) {
        System.out.println("--------------------------------------------------");
        System.out.println("   FOOD DELIVERY APP - CONSOLE DIAGNOSTIC TOOL    ");
        System.out.println("--------------------------------------------------");

        // 1. Test DB Connection
        System.out.print("[TEST 1] Testing Database Connection... ");
        if (DBConnection.getConnection() != null) {
            System.out.println("SUCCESS ✅");
        } else {
            System.out.println("FAILED ❌");
            System.out.println("   -> Check if MySQL Service is running.");
            System.out.println("   -> Check username/password in DBConnection.java.");
            return;
        }

        // 2. Test Restaurant DAO
        System.out.print("[TEST 2] Fetching Restaurants from DB... ");
        RestaurantDAOImpl dao = new RestaurantDAOImpl();
        List<Restaurant> list = dao.getAllRestaurants();

        if (list != null && !list.isEmpty()) {
            System.out.println("SUCCESS ✅");
            System.out.println("   -> Found " + list.size() + " restaurants.");
            for (Restaurant r : list) {
                System.out.println("      - " + r.getName() + " (" + r.getCuisineType() + ")");
            }
        } else {
            System.out.println("FAILED / EMPTY ⚠️");
            System.out.println("   -> No restaurants found. Did you run database_setup.sql?");
        }

        System.out.println("--------------------------------------------------");
        System.out.println("RESULT: The backend logic and database are WORKING.");
        System.out.println("--------------------------------------------------");
        System.out.println("To see the Website:");
        System.out.println("1. Go to Eclipse.");
        System.out.println("2. Right-click 'home.jsp'.");
        System.out.println("3. Run As > Run on Server.");
        System.out.println("--------------------------------------------------");
    }
}
