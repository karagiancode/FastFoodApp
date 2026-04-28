import javax.swing.*;
import java.awt.event.*;
import java.awt.*;
import java.sql.*;


public class CheckoutWindow extends JFrame {

    public CheckoutWindow() {
        setTitle ("Checkout Window");
        setSize (800, 600);
        setDefaultCloseOperation (DISPOSE_ON_CLOSE);
        setLocationRelativeTo (null);
        setLayout(new BorderLayout());

        //lista me proionta
        JTextArea textReciept = new JTextArea();
        textReciept.setEditable(false);
        textReciept.setFont(new Font("Monospaced", Font.PLAIN, 12));

        //gemisma kalathiou
        StringBuilder sb = new StringBuilder();
        sb.append("--- Η ΠΑΡΑΓΓΕΛΙΑ ΣΑΣ ---\n\n");

        for (CartItem item : Cart.items) {
            sb.append(item.toString()).append("\n");
        }

        sb.append("\n--------------------------\n");
        sb.append("ΣΥΝΟΛΟ: ").append(Cart.getGrandTotal()).append("€");

        textReciept.setText(sb.toString());
        add(new JScrollPane(textReciept), BorderLayout.CENTER);

        // --- 2. Κουμπί Πληρωμής (Νότος) ---
        JButton btnPay = new JButton("ΠΛΗΡΩΜΗ & ΟΛΟΚΛΗΡΩΣΗ");
        btnPay.setBackground(new Color(0, 150, 0)); // Πράσινο
        btnPay.setForeground(Color.WHITE);
        btnPay.setFont(new Font("Arial", Font.BOLD, 18));
        btnPay.setPreferredSize(new Dimension(400, 60));

        add(btnPay, BorderLayout.SOUTH);

        // --- 3. Η Λογική της Πληρωμής ---
        btnPay.addActionListener(e -> {
            if (Cart.items.isEmpty()) {
                JOptionPane.showMessageDialog(this, "Το καλάθι είναι άδειο!");
                return;
            }

            // Αποθήκευση στη Βάση
            saveOrderToDB();
        });
    }

    private void saveOrderToDB() {
        Connection conn = null;
        try {
            conn = DBHelper.getConnection();

            // kefalida
            CallableStatement cstmtHeader = conn.prepareCall("{call create_order_header(?, ?)}");
            cstmtHeader.setDouble(1, Cart.getGrandTotal());
            cstmtHeader.registerOutParameter(2, java.sql.Types.NUMERIC);
            cstmtHeader.execute();

            int newOrderId = cstmtHeader.getInt(2); // Πήραμε το ID!

            // order details
            CallableStatement cstmtDetail = conn.prepareCall("{call add_order_detail(?, ?, ?, ?)}");

            for (CartItem item : Cart.items) {
                cstmtDetail.setInt(1, newOrderId);
                cstmtDetail.setInt(2, item.getItemId());
                cstmtDetail.setInt(3, item.getQuantity());
                cstmtDetail.setDouble(4, item.getTotalPrice());
                cstmtDetail.execute();
            }
            JOptionPane.showMessageDialog(this, "Ευχαριστούμε! Η παραγγελία #" + newOrderId + " ελήφθη.");

            //log
            DBHelper.log("INFO", "Checkout", "παραγγελία με ID: " + newOrderId);

            //katharismos meta thn plhromh
            Cart.clear();

            // epistrofi sot arxiko menu
            Window[] windows = Window.getWindows();
            for (Window window : windows) {
                if (window instanceof JFrame && !(window instanceof FastFoodApp)) {
                    window.dispose();
                }
            }

        } catch (SQLException ex) {
            ex.printStackTrace();
            JOptionPane.showMessageDialog(this, "Σφάλμα συστήματος: " + ex.getMessage());
        } finally {
            try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
    }


}
