package dao;

import util.DBConnection;
import model.CartItem;
import model.FoodItem;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {

    // add qty (if exists -> increase, else insert)
    public static boolean addItem(int userId, int foodId, int qty) {
        String check = "SELECT id, qty FROM cart_items WHERE user_id=? AND food_id=?";
        String insert = "INSERT INTO cart_items(user_id, food_id, qty) VALUES(?,?,?)";
        String update = "UPDATE cart_items SET qty = qty + ? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement psCheck = con.prepareStatement(check)) {
            psCheck.setInt(1, userId);
            psCheck.setInt(2, foodId);
            ResultSet rs = psCheck.executeQuery();
            if (rs.next()) {
                int id = rs.getInt("id");
                try (PreparedStatement psUp = con.prepareStatement(update)) {
                    psUp.setInt(1, qty);
                    psUp.setInt(2, id);
                    return psUp.executeUpdate() == 1;
                }
            } else {
                try (PreparedStatement psIns = con.prepareStatement(insert)) {
                    psIns.setInt(1, userId);
                    psIns.setInt(2, foodId);
                    psIns.setInt(3, qty);
                    return psIns.executeUpdate() == 1;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // set exact qty (if qty <=0 -> remove)
    public static boolean updateQty(int userId, int foodId, int qty) {
        if (qty <= 0) return removeItem(userId, foodId);
        String sql = "UPDATE cart_items SET qty=? WHERE user_id=? AND food_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, qty);
            ps.setInt(2, userId);
            ps.setInt(3, foodId);
            return ps.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public static boolean removeItem(int userId, int foodId) {
        String sql = "DELETE FROM cart_items WHERE user_id=? AND food_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, foodId);
            return ps.executeUpdate() >= 1;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public static boolean clearCart(int userId) {
        String sql = "DELETE FROM cart_items WHERE user_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // returns CartItem list with embedded FoodItem (joined)
    public static List<CartItem> getCartByUser(int userId) {
        List<CartItem> list = new ArrayList<>();
        String sql = "SELECT c.id AS cid, c.user_id, c.food_id, c.qty, " +
                     "f.id AS fid, f.name, f.category, f.price, f.available " +
                     "FROM cart_items c JOIN foods f ON c.food_id = f.id " +
                     "WHERE c.user_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                CartItem ci = new CartItem();
                ci.setId(rs.getInt("cid"));
                ci.setUserId(rs.getInt("user_id"));
                ci.setFoodId(rs.getInt("food_id"));
                ci.setQty(rs.getInt("qty"));

                FoodItem fi = new FoodItem(
                    rs.getInt("fid"),
                    rs.getString("name"),
                    rs.getString("category"),
                    rs.getDouble("price"),
                    rs.getBoolean("available")
                );
                ci.setFood(fi);
                list.add(ci);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
