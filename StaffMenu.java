import javax.swing.*;
import java.awt.*;
import java.awt.event.ActionListener;

public class StaffMenu extends JFrame{
    public StaffMenu(){
        setTitle("Staff Menu");
        setSize(500,500);
        setDefaultCloseOperation(DISPOSE_ON_CLOSE);
        setLocationRelativeTo(null);
        setLayout(new GridLayout(3,1,10,10));

        //buttons gia posta
        JButton btnkitchen = new JButton("Kitchen");
        JButton btnBar = new JButton("Bar");
        JButton btnPickup = new JButton("Pickup");

        btnkitchen.setBackground(new Color(255, 100, 100));
        btnBar.setBackground(new Color(100, 200, 200));
        btnPickup.setBackground((new Color(100, 255, 100)));

        add(btnkitchen);
        add(btnBar);
        add(btnPickup);

        //listeners
        btnkitchen.addActionListener(e -> new KitchenWindow().setVisible(true));
        btnBar.addActionListener(e -> new BarWindow().setVisible(true));
        btnPickup.addActionListener(e -> new PickupWindow().setVisible(true));

    }

}
