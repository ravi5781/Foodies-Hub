package dao;

import util.DBConnection;
import model.User;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    public static User findByEmailAndPassword(String email, String password){
        String sql = "SELECT * FROM users WHERE email=? AND password=?";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                return map(rs);
            }
        }catch(Exception e){ e.printStackTrace(); }
        return null;
    }

    public static boolean register(User u){
        // If first user in DB -> make ADMIN, else CUSTOMER
        String checkCount = "SELECT COUNT(*) FROM users";
        String sql = "INSERT INTO users(name,email,mobile,password,role) VALUES(?,?,?,?,?)";
        try(Connection con = DBConnection.getConnection();
            PreparedStatement c = con.prepareStatement(checkCount);
            PreparedStatement ps = con.prepareStatement(sql)){
            ResultSet rs = c.executeQuery();
            int count = 0;
            if(rs.next()) count = rs.getInt(1);
            String role = (count == 0) ? "ADMIN" : "CUSTOMER";
            ps.setString(1, u.getName());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getMobile());
            ps.setString(4, u.getPassword());
            ps.setString(5, role);
            return ps.executeUpdate() == 1;
        }catch(Exception e){ e.printStackTrace(); }
        return false;
    }

    public static boolean updateProfile(User u){
        String sql="UPDATE users SET name=?, email=?, mobile=? WHERE id=?";
        try(Connection con=DBConnection.getConnection();
            PreparedStatement ps=con.prepareStatement(sql)){
            ps.setString(1,u.getName());
            ps.setString(2,u.getEmail());
            ps.setString(3,u.getMobile());
            ps.setInt(4,u.getId());
            return ps.executeUpdate()==1;
        }catch(Exception e){ e.printStackTrace(); }
        return false;
    }

    public static List<User> allCustomers(){
        List<User> list = new ArrayList<>();
        try(Connection con=DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE role='CUSTOMER'")){
            ResultSet rs = ps.executeQuery();
            while(rs.next()) list.add(map(rs));
        }catch(Exception e){ e.printStackTrace(); }
        return list;
    }

    private static User map(ResultSet rs) throws SQLException {
        User u = new User();
        u.setId(rs.getInt("id"));
        u.setName(rs.getString("name"));
        u.setEmail(rs.getString("email"));
        u.setMobile(rs.getString("mobile"));
        u.setPassword(rs.getString("password"));
        u.setRole(rs.getString("role"));
        return u;
    }
}