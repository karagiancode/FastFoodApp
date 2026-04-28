import oracle.jdbc.OracleTypes;

import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import java.awt.*;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;

public class BarWindow extends JFrame {
    private JTable table;
    private DefaultTableModel model;

    public BarWindow(){
        setTitle("Tαμειο");
        setSize(500,500);
        setDefaultCloseOperation(DISPOSE_ON_CLOSE);
        setLocationRelativeTo(null);

        //sthles
        String[] cols = {"DetailID", "Order ID", "Προϊόν", "Ποσότητα"};
        model = new DefaultTableModel(cols, 0);
        table = new JTable(model);

        add(new JScrollPane(table), BorderLayout.CENTER);

        JButton btnReady = new JButton("READY");
        add(btnReady,BorderLayout.SOUTH);

        loadItems();

        btnReady.addActionListener(e -> {
            int row = table.getSelectedRow();
            if (row != -1) {
                int detailId = Integer.parseInt(model.getValueAt(row, 0).toString());
                markItemAsDone(detailId);
                loadItems(); // Ανανέωση
            }
        });

        new Timer(5000, e -> loadItems()).start();
    }
    private void loadItems() {
        model.setRowCount(0);
        try (Connection conn = DBHelper.getConnection();
             CallableStatement cstmt = conn.prepareCall("{call get_bar_items(?)}")) {

            cstmt.registerOutParameter(1, OracleTypes.CURSOR);
            cstmt.execute();
            ResultSet rs = (ResultSet) cstmt.getObject(1);

            while (rs.next()) {
                model.addRow(new Object[]{
                        rs.getInt("detail_id"),
                        rs.getInt("order_id"),
                        rs.getString("name"),
                        rs.getInt("quantity")
                });
            }
        } catch (Exception ex) { ex.printStackTrace(); }
    }

    private void markItemAsDone(int detailId) {
        try (Connection conn = DBHelper.getConnection();
             CallableStatement cstmt = conn.prepareCall("{call mark_item_done(?)}")) {
            cstmt.setInt(1, detailId);
            cstmt.execute();
        } catch (Exception ex) { ex.printStackTrace();
            //katagrafi sto log
            ex.printStackTrace();
            DBHelper.log("ERROR", "Database", "SQL Error: " + ex.getMessage());
            JOptionPane.showMessageDialog(this, "Σφάλμα...");
        }
    }
}
