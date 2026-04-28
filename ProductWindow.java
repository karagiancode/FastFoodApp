import javax.swing.*;
import java.awt.*;
import java.sql.*;
import oracle.jdbc.OracleTypes;

public class ProductWindow extends JFrame {

    public ProductWindow(String categoryName) {
        //mapping parathirou
        setTitle(categoryName);
        setSize(800, 600);
        setLocationRelativeTo(null);
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);

         //flow gia na mpainoyn aftomata ta koympia se seira
        setLayout(new FlowLayout(FlowLayout.CENTER,20,20));

        loadProductsFromDB(categoryName);
    }

    private void loadProductsFromDB(String categoryName) {
        String sql = "{call get_items_by_category(?, ?)}";

        try (Connection conn = DBHelper.getConnection();
             CallableStatement cstmt = conn.prepareCall(sql)) {

            cstmt.setString(1, categoryName);

            cstmt.registerOutParameter(2, OracleTypes.CURSOR);

            cstmt.execute();
            ResultSet rs = (ResultSet) cstmt.getObject(2);
            while (rs.next()) {
                String name = rs.getString("name");
                double price = rs.getDouble("price");
                int id = rs.getInt("item_id"); // Θα το χρειαστούμε αργότερα για την παραγγελία

                // button
                JButton productBtn = new JButton("<html><center>" + name + "<br>" + price + "€</center></html>");

                // setting button
                productBtn.setPreferredSize(new Dimension(150, 100)); // Τετράγωνο κουμπί
                productBtn.setBackground(Color.WHITE);
                productBtn.setFont(new Font("Arial", Font.BOLD, 14));


                productBtn.addActionListener(e -> {

                    String qtyStr = JOptionPane.showInputDialog(this, "Ποσότητα για " + name + ":", "1");

                    if (qtyStr != null && !qtyStr.isEmpty()) {
                        try {
                            int qty = Integer.parseInt(qtyStr);

                            // 2. Δημιουργούμε το αντικείμενο CartItem
                            CartItem newItem = new CartItem(id, name, price, qty);

                            // 3. Το βάζουμε στο παγκόσμιο Καλάθι
                            Cart.addItem(newItem);

                            // 4. Ενημέρωση
                            JOptionPane.showMessageDialog(this, "Προστέθηκε στο καλάθι!\nΣύνολο μέχρι στιγμής: " + Cart.getGrandTotal() + "€");

                        } catch (NumberFormatException ex) {
                            JOptionPane.showMessageDialog(this, "Παρακαλώ δώστε έγκυρο αριθμό!");
                            //katagrafi sto log
                            ex.printStackTrace();
                            DBHelper.log("ERROR", "Database", "SQL Error: " + ex.getMessage());
                            JOptionPane.showMessageDialog(this, "Σφάλμα...");
                        }
                    }
                });

                // Προσθήκη στο παράθυρο
                add(productBtn);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            JOptionPane.showMessageDialog(this, "Σφάλμα φόρτωσης: " + e.getMessage());
            e.printStackTrace();
            // katagrafi sto log
            DBHelper.log("ERROR", "Database", "SQL Error: " + e.getMessage());
            JOptionPane.showMessageDialog(this, "Σφάλμα...");
        }
    }
}