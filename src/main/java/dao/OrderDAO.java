package dao;

import model.Order;
import util.DBConnection;
import java.sql.*;
import java.util.*;

public class OrderDAO {

    public static boolean placeOrder(int userId, int foodId, int qty) {
        String sql = "INSERT INTO orders(user_id, food_id, quantity, status) VALUES(?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, foodId);
            ps.setInt(3, qty);
            ps.setString(4, "Pending");
            return ps.executeUpdate() == 1;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    public static List<Order> getOrdersByUser(int userId) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id=? ORDER BY id DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order(
                    rs.getInt("id"),
                    rs.getInt("user_id"),
                    rs.getInt("food_id"),
                    rs.getInt("quantity"),
                    rs.getString("status")
                );
                list.add(o);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public static List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY id DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order(
                    rs.getInt("id"),
                    rs.getInt("user_id"),
                    rs.getInt("food_id"),
                    rs.getInt("quantity"),
                    rs.getString("status")
                );
                list.add(o);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public static boolean updateOrderStatus(int id, String status) {
        String sql = "UPDATE orders SET status=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() == 1;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
}
