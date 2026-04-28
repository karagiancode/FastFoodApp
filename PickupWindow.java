import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import java.awt.*;
import java.sql.*;
import oracle.jdbc.OracleTypes;

public class PickupWindow extends JFrame {
    private JTable table;
    private DefaultTableModel model;

    public PickupWindow() {
        setTitle("ΠΑΡΑΛΑΒΗ / PICKUP MONITOR");
        setSize(500, 400);
        setLocationRelativeTo(null);
        setDefaultCloseOperation(DISPOSE_ON_CLOSE);

        model = new DefaultTableModel(new String[]{"Order ID", "Ώρα"}, 0);
        table = new JTable(model);
        table.setFont(new Font("Arial", Font.BOLD, 20)); // Μεγάλα γράμματα
        table.setRowHeight(40);

        add(new JScrollPane(table), BorderLayout.CENTER);

        JButton btnDelivered = new JButton("ΠΑΡΑΔΟΘΗΚΕ ΣΤΟΝ ΠΕΛΑΤΗ");
        btnDelivered.setBackground(Color.GREEN);
        add(btnDelivered, BorderLayout.SOUTH);

        loadOrders();

        // button
        btnDelivered.addActionListener(e -> {
            int row = table.getSelectedRow();
            if (row != -1) {
                int orderId = Integer.parseInt(model.getValueAt(row, 0).toString());
                completePickup(orderId);
                loadOrders();
            }
        });

        // ananewsh ana 3 deftera
        new Timer(3000, e -> loadOrders()).start();
    }

    private void loadOrders() {
        model.setRowCount(0);
        try (Connection conn = DBHelper.getConnection();
             CallableStatement cstmt = conn.prepareCall("{call get_pickup_orders(?)}")) {

            cstmt.registerOutParameter(1, OracleTypes.CURSOR);
            cstmt.execute();
            ResultSet rs = (ResultSet) cstmt.getObject(1);
            while (rs.next()) {
                model.addRow(new Object[]{ rs.getInt("order_id"), rs.getString("order_time") });
            }
        } catch (Exception ex) { ex.printStackTrace(); }
    }

    private void completePickup(int orderId) {
        try (Connection conn = DBHelper.getConnection();
             CallableStatement cstmt = conn.prepareCall("{call complete_pickup(?)}")) {
            cstmt.setInt(1, orderId);
            cstmt.execute();
        } catch (Exception ex) { ex.printStackTrace();
            //katagrafi sto log
            ex.printStackTrace();
            DBHelper.log("ERROR", "Database", "SQL Error: " + ex.getMessage());
            JOptionPane.showMessageDialog(this, "Σφάλμα...");}
    }
}