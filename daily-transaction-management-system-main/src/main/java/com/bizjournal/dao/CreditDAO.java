package com.bizjournal.dao;

import com.bizjournal.model.CreditSale;
import com.bizjournal.util.DBConnection;
import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CreditDAO {

    public boolean addCreditSale(CreditSale creditSale, int userId) {
        String sql = "INSERT INTO credit_sales (customer_name, item_details, amount_due, due_date, status, user_id) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, creditSale.getCustomerName());
            stmt.setString(2, creditSale.getItemDetails());
            stmt.setBigDecimal(3, creditSale.getAmountDue());
            stmt.setDate(4, creditSale.getDueDate());
            stmt.setString(5, creditSale.getStatus()); // PENDING usually
            stmt.setInt(6, userId);

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<CreditSale> getAllCreditSales() {
        List<CreditSale> list = new ArrayList<>();
        String sql = "SELECT * FROM credit_sales ORDER BY due_date ASC";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql);
                ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                list.add(new CreditSale(
                        rs.getInt("id"),
                        rs.getString("customer_name"),
                        rs.getString("item_details"),
                        rs.getBigDecimal("amount_due"),
                        rs.getDate("due_date"),
                        rs.getString("status")));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<CreditSale> getCreditSalesByUser(int userId) {
        List<CreditSale> list = new ArrayList<>();
        String sql = "SELECT * FROM credit_sales WHERE user_id = ? ORDER BY due_date ASC";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    list.add(new CreditSale(
                            rs.getInt("id"),
                            rs.getString("customer_name"),
                            rs.getString("item_details"),
                            rs.getBigDecimal("amount_due"),
                            rs.getDate("due_date"),
                            rs.getString("status")));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updateStatus(int id, String status) {
        String sql = "UPDATE credit_sales SET status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, status);
            stmt.setInt(2, id);

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public CreditSale getCreditSaleById(int id, int userId) {
        String sql = "SELECT * FROM credit_sales WHERE id = ? AND user_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            stmt.setInt(2, userId);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new CreditSale(
                            rs.getInt("id"),
                            rs.getString("customer_name"),
                            rs.getString("item_details"),
                            rs.getBigDecimal("amount_due"),
                            rs.getDate("due_date"),
                            rs.getString("status"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateCreditSale(int id, String customerName, String itemDetails, BigDecimal amountDue, Date dueDate,
            int userId) {
        String sql = "UPDATE credit_sales SET customer_name = ?, item_details = ?, amount_due = ?, due_date = ? WHERE id = ? AND user_id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, customerName);
            stmt.setString(2, itemDetails);
            stmt.setBigDecimal(3, amountDue);
            stmt.setDate(4, dueDate);
            stmt.setInt(5, id);
            stmt.setInt(6, userId);

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
