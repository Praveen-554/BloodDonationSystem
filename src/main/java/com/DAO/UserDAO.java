package com.DAO;

import com.model.User;
import com.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    public boolean registerUser(User user) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement("INSERT INTO DonorDetails VALUES (?,?,?,?,?,?,?,?)")) {

            pst.setString(1, user.getFullName());
            pst.setInt(2, user.getAge());
            pst.setString(3, user.getGender());
            pst.setString(4, user.getBloodGroup());
            pst.setString(5, user.getCity());
            pst.setLong(6, user.getPhoneNumber());
            pst.setString(7, user.getEmail()); // unique
            pst.setString(8, user.getPassword());

            int result = pst.executeUpdate();
            return result == 1;
        } catch (SQLIntegrityConstraintViolationException e) {
            return false;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean validateUser(String email, String password) throws Exception {
        boolean isValid = false;
        String sql = "SELECT * FROM DonorDetails WHERE Email=? AND Password=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, email);
            pst.setString(2, password);

            try (ResultSet res = pst.executeQuery()) {
                isValid = res.next();
            }
        }
        return isValid;
    }

    public User getUserByEmail(String email) throws Exception {
        User user = null;
        String sql = "SELECT * FROM DonorDetails WHERE Email=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, email);

            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    user = new User();
                    user.setFullName(rs.getString("FullName"));
                    user.setAge(rs.getInt("Age"));
                    user.setGender(rs.getString("Gender"));
                    user.setBloodGroup(rs.getString("BloodGroup"));
                    user.setCity(rs.getString("City"));
                    user.setPhoneNumber(rs.getLong("PhoneNumber"));
                    user.setEmail(rs.getString("Email"));
                    user.setPassword(rs.getString("Password"));
                }
            }
        }
        return user;
    }

    public boolean updateProfile(User user) throws Exception {
        String sql = "UPDATE DonorDetails SET FullName=?, Age=?, Gender=?, BloodGroup=?, City=?, PhoneNumber=? WHERE Email=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, user.getFullName());
            pst.setInt(2, user.getAge());
            pst.setString(3, user.getGender());
            pst.setString(4, user.getBloodGroup());
            pst.setString(5, user.getCity());
            pst.setLong(6, user.getPhoneNumber());
            pst.setString(7, user.getEmail());

            int result = pst.executeUpdate();
            return result == 1;
        }
    }

    public boolean deleteAccount(String email) throws Exception {
        String sql = "DELETE FROM DonorDetails WHERE Email=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, email);

            int result = pst.executeUpdate();
            return result == 1;
        }
    }
    
    
    public List<User> getDonorsByBloodGroup(String bloodGroup, String excludeEmail) throws Exception {
        List<User> donors = new ArrayList<>();
        String sql;
        boolean exclude = (excludeEmail != null && !excludeEmail.isEmpty());

        if (exclude) {
            sql = "SELECT * FROM DonorDetails WHERE BloodGroup = ? AND Email <> ?";
        } else {
            sql = "SELECT * FROM DonorDetails WHERE BloodGroup = ?";
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, bloodGroup);
            if (exclude) {
                pst.setString(2, excludeEmail);
            }

            try (ResultSet rs = pst.executeQuery()) {
                while (rs.next()) {
                    User user = new User();
                    user.setFullName(rs.getString("FullName"));
                    user.setAge(rs.getInt("Age"));
                    user.setGender(rs.getString("Gender"));
                    user.setBloodGroup(rs.getString("BloodGroup"));
                    user.setCity(rs.getString("City"));
                    user.setPhoneNumber(rs.getLong("PhoneNumber"));
                    user.setEmail(rs.getString("Email"));
                    user.setPassword(rs.getString("Password"));
                    donors.add(user);
                }
            }
        }
        return donors;
    }
   
    public List<User> getAllUsers() throws Exception {
        List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM DonorDetails";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {

            while (rs.next()) {
                User user = new User();
                user.setFullName(rs.getString("FullName"));
                user.setAge(rs.getInt("Age"));
                user.setGender(rs.getString("Gender"));
                user.setBloodGroup(rs.getString("BloodGroup"));
                user.setCity(rs.getString("City"));
                user.setPhoneNumber(rs.getLong("PhoneNumber"));
                user.setEmail(rs.getString("Email"));
                user.setPassword(rs.getString("Password"));
                users.add(user);
            }
        }
        return users;
    }

}