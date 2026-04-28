import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBHelper {
    // syndesh local
    //private static final String URL = "jdbc:oracle:thin:@localhost:1521:XE";
    //private static final String USER = "system";
    //private static final String PASS = "admin123";

    //apomakrinsmenh
    //USE YOUR OWN DATABASE
    
    private static final String HOST = "192.168.XXX.XXX";
    private static final String PORT = "1521";
    private static final String SID  = "dblabs";

    private static final String URL = "jdbc:oracle:thin:@" + HOST + ":" + PORT + ":" + SID;
    private static final String USER = "ieeXXXXXX";
    private static final String PASS = "PASSWORD";

    // methodos syndeshs
    public static Connection getConnection() {
        try {
            Class.forName("oracle.jdbc.OracleDriver");

            return DriverManager.getConnection(URL, USER, PASS);

        } catch (ClassNotFoundException e) {
            System.out.println("Error: Oracle Driver not found!");
            e.printStackTrace();
            return null;
        } catch (SQLException e) {
            System.out.println("Error: Connection Failed!");
            e.printStackTrace();
            return null;
        }
    }
    //methodos logg
    public static void log(String level, String source, String message) {
        // Χρησιμοποιούμε νέο νήμα για να μην καθυστερεί η εφαρμογή όσο γράφει το log
        new Thread(() -> {
            try (Connection conn = getConnection();
                 java.sql.CallableStatement cstmt = conn.prepareCall("{call add_log(?, ?, ?)}")) {

                cstmt.setString(1, level);
                cstmt.setString(2, source);
                cstmt.setString(3, message);
                cstmt.execute();

            } catch (SQLException e) {
                System.err.println("Log failed: " + e.getMessage());
            }
        }).start();
    }
}