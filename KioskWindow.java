import javax.swing.*;
import javax.swing.text.html.ImageView;
import java.awt.*;
import java.awt.event.ActionListener;


public class KioskWindow extends JFrame {

    public KioskWindow() {
        setTitle("Επιλέξτε κατηορία");
        setSize(800, 800);
        //gia na mh kleinei teleiws
        setDefaultCloseOperation(JFrame.DISPOSE_ON_CLOSE);
        setLocationRelativeTo(null);

        setLayout(new BorderLayout());
        //header
        JPanel header = new JPanel();
        header.setPreferredSize(new Dimension(600, 60));
        header.setBackground(Color.orange);

        //logo
        JLabel logo = new JLabel("Fast Food");
        logo.setAlignmentX(Component.CENTER_ALIGNMENT);
        logo.setForeground(Color.black);
        logo.setFont(new Font("Verdana", Font.BOLD, 28));

        //add toy header
        header.add(logo);
        add(header, BorderLayout.NORTH);

        //koympia kai kathogries
        //seetings
        JPanel categories = new JPanel();

        categories.setPreferredSize(new Dimension(250, 0));
        categories.setLayout(new GridLayout(3, 1, 10, 15));
        categories.setBorder(BorderFactory.createEmptyBorder(20, 20, 20, 20));

        //background eikona
        JPanel sidePanel = new JPanel() {

            java.net.URL imgUrl = getClass().getResource("/images/nai.jpg");
            ImageIcon icon = new ImageIcon(imgUrl);
            Image img = icon.getImage();

            @Override
            protected void paintComponent(Graphics g) {
                super.paintComponent(g);

                g.drawImage(img, 0, 0, getWidth(), getHeight(), this);
            }
        };

        add(sidePanel, BorderLayout.CENTER);


        //koympia
        ImageIcon burgericon = getResizedIcon("burger.jpg",50,50);
        JButton btnburgers = new JButton("Burgers", burgericon);
        btnburgers.setBackground(Color.orange);
        btnburgers.setForeground(Color.black);
        btnburgers.setFont(new Font("Verdana", Font.BOLD, 28));
        btnburgers.setVerticalTextPosition(SwingConstants.BOTTOM);
        btnburgers.setHorizontalTextPosition(SwingConstants.CENTER);

        ImageIcon drinkicon = getResizedIcon("drink.jpg",50,50);
        JButton btndrinks = new JButton("Drinks", drinkicon);
        btndrinks.setBackground(Color.orange);
        btndrinks.setForeground(Color.black);
        btndrinks.setFont(new Font("Verdana", Font.BOLD, 28));

        btndrinks.setVerticalTextPosition(SwingConstants.BOTTOM);
        btndrinks.setHorizontalTextPosition(SwingConstants.CENTER);

        ImageIcon sweeticon = getResizedIcon("icecream.jpg",50,50);
        JButton btnsweets = new JButton("Sweets", sweeticon);
        btnsweets.setBackground(Color.orange);
        btnsweets.setForeground(Color.black);
        btnsweets.setFont(new Font("Verdana", Font.BOLD, 28));
        btnsweets.setVerticalTextPosition(SwingConstants.BOTTOM);
        btnsweets.setHorizontalTextPosition(SwingConstants.CENTER);
///////////////////////////////////////////////////////////////
        //btn gia checkout
        JButton btnCheckout = new JButton("Προβολή Καλαθιού / Πληρωμή");
        btnCheckout.setFont(new Font("Arial", Font.BOLD, 16));
        btnCheckout.setBackground(Color.BLACK);
        btnCheckout.setForeground(Color.YELLOW);
        btnCheckout.setPreferredSize(new Dimension(600, 50));

        btnCheckout.addActionListener(e -> {
            // Άνοιγμα του Ταμείου
            new CheckoutWindow().setVisible(true);
        });

        add(btnCheckout, BorderLayout.SOUTH);

        categories.add(btnburgers);
        categories.add(btndrinks);
        categories.add(btnsweets);
        add(categories, BorderLayout.WEST);


        btnburgers.addActionListener(e -> {
            new ProductWindow("Burger").setVisible(true);
        });

        btndrinks.addActionListener(e -> {
            new ProductWindow("Drink").setVisible(true);
        });

        btnsweets.addActionListener(e -> {
            new ProductWindow("Sweet").setVisible(true);
        });

    }
    // methodos gia na kanei resize tis eikones kai fortosh

    private ImageIcon getResizedIcon(String filename, int width, int height) {
        java.net.URL imgUrl = getClass().getResource("/images/" + filename);

        // Έλεγχος: Αν δεν βρεθεί η εικόνα, για να μην σκάσει η εφαρμογή
        if (imgUrl == null) {
            System.err.println("Η εικόνα δε βρεθηκε");
            return null;
        }
        ImageIcon originalIcon = new ImageIcon(imgUrl);

        Image scaledImage = originalIcon.getImage().getScaledInstance(width, height, Image.SCALE_SMOOTH);

        return new ImageIcon(scaledImage);
    }
}
