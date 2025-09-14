/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author hp
 */
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.List;

public class StockManager {

    public static class PurchasedMedicine {
        private int medicineId;
        private int quantity;

        public PurchasedMedicine(int medicineId, int quantity) {
            this.medicineId = medicineId;
            this.quantity = quantity;
        }

        public int getMedicineId() { return medicineId; }
        public int getQuantity() { return quantity; }
    }

    /**
     * Reduce stock for all medicines in a bill
     * @param conn - active SQL Connection
     * @param purchasedList - list of PurchasedMedicine
     * @return true if all stock updated successfully, false if any medicine has insufficient stock
     * @throws SQLException
     */
    public static boolean reduceStockForBill(Connection conn, List<PurchasedMedicine> purchasedList) throws SQLException {
        String sql = "sp_UpdateMedicineStock(?, ?)";
        boolean allSuccess = true;

        try {
            conn.setAutoCommit(false); // start transaction
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                for (PurchasedMedicine item : purchasedList) {
                    ps.setInt(1, item.getQuantity());
                    ps.setInt(2, item.getMedicineId());
                    ps.setInt(3, item.getQuantity());

                    int rows = ps.executeUpdate();
                    if (rows == 0) {
                        allSuccess = false; // stock insufficient
                        throw new SQLException("Not enough stock for medicineId: " + item.getMedicineId());
                    }
                }
            }
            conn.commit(); // commit all updates
        } catch (SQLException e) {
            conn.rollback(); // rollback if any failure
            throw e;
        } finally {
            conn.setAutoCommit(true);
        }

        return allSuccess;
    }
}