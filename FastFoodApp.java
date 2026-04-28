import javax.swing.*;
import java.awt.*;
import java.awt.event.ActionListener;


public class FastFoodApp extends JFrame{

    //constructor gia main menu
    public FastFoodApp(){
        setTitle("Kiosk");
        setSize(300, 400);
        setDefaultCloseOperation(EXIT_ON_CLOSE);
        setLocationRelativeTo(null);

        //dhmioyrgia layout
        setLayout(new BorderLayout());

        //header
        JPanel header = new JPanel();
        header.setPreferredSize(new Dimension(400, 80));
        header.setBackground(Color.orange);

        //logo
        JLabel logo =  new JLabel("Fast Food");
        logo.setAlignmentX(Component.CENTER_ALIGNMENT);
        logo.setForeground(Color.black);
        logo.setFont(new Font("Verdana", Font.BOLD, 28));

        //add toy header
        header.add(logo);
        add(header, BorderLayout.NORTH);

        //koumpia

        JPanel buttonPanel = new JPanel();
        buttonPanel.setLayout(new GridLayout(2, 1, 10, 10));
        //keno metaksi twn koumiwn gia omorfia
        buttonPanel.setBorder(BorderFactory.createEmptyBorder(20, 20, 20, 20));


        JButton kioskButton = new JButton("Kiosk");
        JButton stuffButton = new JButton("Stuff");

        //settings omorfias koumpiwn
        kioskButton.setFont(new Font("Arial", Font.BOLD, 20));
        stuffButton.setFont(new Font("Arial", Font.BOLD, 20));

        kioskButton.setBackground(Color.yellow);
        stuffButton.setBackground(Color.lightGray);
        kioskButton.setForeground(Color.white);
        stuffButton.setForeground(Color.white);

        buttonPanel.add(kioskButton);
        buttonPanel.add(stuffButton);
        add(buttonPanel, BorderLayout.CENTER);

        kioskButton.addActionListener(e -> {
           new KioskWindow().setVisible(true);
        });
        stuffButton.addActionListener(e -> {
            new StaffMenu().setVisible(true);
        });

    }

    public static void main(String[] args) {
        FastFoodApp app = new FastFoodApp();
        app.setVisible(true);
    }
}

