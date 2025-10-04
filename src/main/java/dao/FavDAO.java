package dao;

import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.FoodItem;

public class FavDAO {
    public static boolean addFavourite(int userId, int foodId){
        String sql = "INSERT INTO favourites(user_id, food_id) VALUES(?,?)";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){
            ps.setInt(1, userId);
            ps.setInt(2, foodId);
            return ps.executeUpdate() > 0;
        } catch(Exception e){ e.printStackTrace(); return false; }
    }

    public static boolean removeFavourite(int userId, int foodId){
        String sql = "DELETE FROM favourites WHERE user_id=? AND food_id=?";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){
            ps.setInt(1, userId);
            ps.setInt(2, foodId);
            return ps.executeUpdate() > 0;
        } catch(Exception e){ e.printStackTrace(); return false; }
    }

    public static List<FoodItem> getFavourites(int userId){
        List<FoodItem> list = new ArrayList<>();
        String sql = "SELECT f.id,f.name,f.category,f.price,f.available " +
                     "FROM food_items f JOIN favourites fav ON f.id=fav.food_id " +
                     "WHERE fav.user_id=?";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while(rs.next()){
                FoodItem fi = new FoodItem();
                fi.setId(rs.getInt("id"));
                fi.setName(rs.getString("name"));
                fi.setCategory(rs.getString("category"));
                fi.setPrice(rs.getDouble("price"));
                fi.setAvailable(rs.getBoolean("available"));
                list.add(fi);
            }
        } catch(Exception e){ e.printStackTrace(); }
        return list;
    }
}
