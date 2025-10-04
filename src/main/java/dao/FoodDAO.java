package dao;

import util.DBConnection;
import model.FoodItem;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FoodDAO {

    public static List<FoodItem> getAll(){
        List<FoodItem> list = new ArrayList<>();
        String sql = "SELECT * FROM foods ORDER BY id DESC";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){
            ResultSet rs = ps.executeQuery();
            while(rs.next()){
                FoodItem f = new FoodItem();
                f.setId(rs.getInt("id"));
                f.setName(rs.getString("name"));
                f.setCategory(rs.getString("category"));
                f.setPrice(rs.getDouble("price"));
                f.setAvailable(rs.getBoolean("available"));
                list.add(f);
            }
        }catch(Exception e){ e.printStackTrace(); }
        return list;
    }

    public static FoodItem findById(int id){
        String sql = "SELECT * FROM foods WHERE id=?";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                FoodItem f = new FoodItem();
                f.setId(rs.getInt("id"));
                f.setName(rs.getString("name"));
                f.setCategory(rs.getString("category"));
                f.setPrice(rs.getDouble("price"));
                f.setAvailable(rs.getBoolean("available"));
                return f;
            }
        }catch(Exception e){ e.printStackTrace(); }
        return null;
    }

    public static boolean add(FoodItem f){
        String sql = "INSERT INTO foods(name,category,price,available) VALUES(?,?,?,?)";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){
            ps.setString(1, f.getName());
            ps.setString(2, f.getCategory());
            ps.setDouble(3, f.getPrice());
            ps.setBoolean(4, f.isAvailable());
            return ps.executeUpdate() == 1;
        }catch(Exception e){ e.printStackTrace(); }
        return false;
    }

    public static boolean update(FoodItem f){
        String sql = "UPDATE foods SET name=?, category=?, price=?, available=? WHERE id=?";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){
            ps.setString(1, f.getName());
            ps.setString(2, f.getCategory());
            ps.setDouble(3, f.getPrice());
            ps.setBoolean(4, f.isAvailable());
            ps.setInt(5, f.getId());
            return ps.executeUpdate() == 1;
        }catch(Exception e){ e.printStackTrace(); }
        return false;
    }

    public static boolean delete(int id){
        String sql = "DELETE FROM foods WHERE id=?";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){
            ps.setInt(1, id);
            return ps.executeUpdate() == 1;
        }catch(Exception e){ e.printStackTrace(); }
        return false;
    }

    public static List<FoodItem> search(String name, String category){
        StringBuilder sb = new StringBuilder("SELECT * FROM foods WHERE 1=1");
        List<Object> params = new ArrayList<>();
        if(name != null && !name.isBlank()){ sb.append(" AND name LIKE ?"); params.add("%"+name.trim()+"%"); }
        if(category != null && !category.isBlank()){ sb.append(" AND category LIKE ?"); params.add("%"+category.trim()+"%"); }
        sb.append(" ORDER BY id DESC");

        List<FoodItem> list = new ArrayList<>();
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sb.toString())){
            for(int i=0;i<params.size();i++) ps.setObject(i+1, params.get(i));
            ResultSet rs = ps.executeQuery();
            while(rs.next()){
                FoodItem f = new FoodItem();
                f.setId(rs.getInt("id"));
                f.setName(rs.getString("name"));
                f.setCategory(rs.getString("category"));
                f.setPrice(rs.getDouble("price"));
                f.setAvailable(rs.getBoolean("available"));
                list.add(f);
            }
        }catch(Exception e){ e.printStackTrace(); }
        return list;
    }
    
    public static FoodItem findById1(int id) {
        String sql = "SELECT * FROM foods WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new FoodItem(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("category"),
                    rs.getDouble("price"),
                    rs.getBoolean("available")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }



}