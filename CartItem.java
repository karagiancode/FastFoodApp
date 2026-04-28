public class CartItem {
    private int quantity;
    private double price;
    private String name;
    private int itemId;

    public CartItem(int itemId, String name, double price, int quantity) {
        this.quantity = quantity;
        this.price = price;
        this.name = name;
        this.itemId = itemId;
    }

    public int getQuantity() {
        return quantity;
    }

    public double getPrice() {
        return price;
    }

    public String getName() {
        return name;
    }

    public int getItemId() {
        return itemId;
    }

    public double getTotalPrice() {

        return price * quantity;
    }

    @Override
    public String toString() {
        return quantity + " " + name + " " + getTotalPrice() + " ";
    }
}
