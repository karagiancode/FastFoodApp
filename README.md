# 🍔 FastFood Kiosk App

Μια desktop εφαρμογή Java/Swing για τη διαχείριση παραγγελιών σε fast food εστιατόριο. Αναπτύχθηκε ως project για το μάθημα Βάσεων Δεδομένων, με σύνδεση σε Oracle Database μέσω JDBC και stored procedures.

---

## 📋 Περιγραφή

Η εφαρμογή προσομοιώνει ένα ολοκληρωμένο σύστημα λειτουργίας fast food, με ξεχωριστές οθόνες για κάθε τμήμα (kiosk πελάτη, κουζίνα, bar, παραλαβή). Κάθε τμήμα επικοινωνεί σε πραγματικό χρόνο με την κοινή βάση δεδομένων.

---

## 🚀 Λειτουργίες

### Πελάτης (Kiosk)
- Επιλογή προϊόντων ανά κατηγορία (Burgers, Drinks, Sweets)
- Προσθήκη στο καλάθι με επιλογή ποσότητας
- Checkout και ολοκλήρωση πληρωμής

### Προσωπικό (Staff)
- **Kitchen:** Εμφανίζει τα εκκρεμή αντικείμενα παραγγελιών για την κουζίνα. Αυτόματη ανανέωση κάθε 5 δευτερόλεπτα.
- **Bar:** Ίδια λογική με την κουζίνα, για ποτά/γλυκά.
- **Pickup:** Monitor παραλαβής — εμφανίζει τις έτοιμες παραγγελίες και τις ολοκληρώνει όταν παραδοθούν στον πελάτη.

---

## 🗄️ Βάση Δεδομένων

- **Oracle Database** (σύνδεση μέσω JDBC thin driver)
- Η επικοινωνία γίνεται **αποκλειστικά μέσω Stored Procedures**

### Stored Procedures που χρησιμοποιούνται

| Procedure | Περιγραφή |
|---|---|
| `get_items_by_category(category, cursor)` | Επιστρέφει προϊόντα ανά κατηγορία |
| `create_order_header(total, out order_id)` | Δημιουργεί νέα παραγγελία, επιστρέφει ID |
| `add_order_detail(order_id, item_id, qty, subtotal)` | Προσθέτει γραμμή παραγγελίας |
| `get_kitchen_items(cursor)` | Εκκρεμή αντικείμενα για κουζίνα |
| `get_bar_items(cursor)` | Εκκρεμή αντικείμενα για bar |
| `mark_item_done(detail_id)` | Σημειώνει αντικείμενο ως έτοιμο |
| `get_pickup_orders(cursor)` | Παραγγελίες έτοιμες για παραλαβή |
| `complete_pickup(order_id)` | Ολοκληρώνει παραλαβή |
| `add_log(level, source, message)` | Καταγραφή events στη βάση |

---

## 🛠️ Τεχνολογίες

- **Java 17+** με **Swing** για το GUI
- **Oracle JDBC Driver** (`ojdbc8.jar`)
- **Oracle Database XE** (τοπικά ή απομακρυσμένα)
- **IntelliJ IDEA** (project structure)

---

## ⚙️ Εγκατάσταση & Εκτέλεση

### Προϋποθέσεις
- Java JDK 17 ή νεότερο
- Oracle JDBC Driver (`ojdbc8.jar`) στο classpath
- Πρόσβαση σε Oracle Database με τις αντίστοιχες stored procedures

### Ρύθμιση σύνδεσης

Άνοιξε το αρχείο `DBHelper.java` και συμπλήρωσε τα στοιχεία σύνδεσής σου:

```java
private static final String HOST = "192.168.X.X";   // IP του Oracle server
private static final String PORT = "1521";
private static final String SID  = "XE";

private static final String USER = "your_username";
private static final String PASS = "your_password";
```

### Εκτέλεση

```bash
# Compile
javac -cp .;ojdbc8.jar *.java

# Run
java -cp .;ojdbc8.jar FastFoodApp
```

> Σε Linux/macOS χρησιμοποίησε `:` αντί για `;` στο classpath.

---

## 📁 Δομή Αρχείων

```
FastFoodApp/
├── FastFoodApp.java       # Main class / Κεντρικό μενού
├── KioskWindow.java       # Οθόνη επιλογής κατηγορίας
├── ProductWindow.java     # Λίστα προϊόντων
├── Cart.java              # Λογική καλαθιού (static)
├── CartItem.java          # Μοντέλο αντικειμένου καλαθιού
├── CheckoutWindow.java    # Ταμείο & αποθήκευση παραγγελίας
├── StaffMenu.java         # Μενού προσωπικού
├── KitchenWindow.java     # Οθόνη κουζίνας
├── BarWindow.java         # Οθόνη bar
├── PickupWindow.java      # Οθόνη παραλαβής
└── DBHelper.java          # Σύνδεση & logging βάσης
```

---

## 📝 Σημειώσεις

- Το `Cart` είναι static class — μοιράζεται κατάσταση σε όλα τα παράθυρα της ίδιας session.
- Το logging γίνεται ασύγχρονα (σε ξεχωριστό thread) για να μην επιβραδύνει το UI.
- Οι οθόνες Kitchen/Bar ανανεώνονται αυτόματα κάθε 5 δευτερόλεπτα με `javax.swing.Timer`.

---

## 👨‍💻 Ανάπτυξη

Προσωπικό project για εκπαιδευτικούς σκοπούς.