import java.util.ArrayList;

public class Cart {
    public static ArrayList<CartItem> items = new ArrayList<>();

    //prosthiki sto kalathi
    public static void addItem(CartItem item) {
        items.add(item);
    }

    //total price gia to kalathi
    public static double getGrandTotal() {
        double total = 0;
        for (CartItem item : items) {
            total += item.getTotalPrice();
        }
        return total;
    }

    //clear gia na mpei kainoyrgia paraggelia
    public static void clear(){
        items.clear();
    }
}
