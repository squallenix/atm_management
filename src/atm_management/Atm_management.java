
package atm_management;

import javax.swing.SwingUtilities;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;

class BalanceFetcher  {   
    
    public static double getBalance() 
    {
        double balance = 0f;
        try (Connection c = DB.conn();
            PreparedStatement ps = c.prepareStatement(
            "SELECT balance FROM users WHERE id=?")) {
            ps.setInt(1, Atm_management.getLoggedUserId());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                balance = rs.getFloat("balance");
            }
        }
        catch (SQLException ex) {
        ex.printStackTrace();
    }
        return balance;
    }
}
    class DB {
    private static final String URL  = "jdbc:mysql://localhost:3306/atm_db";
    private static final String USER = "root";
    private static final String PASS = "";     // your password

    public static Connection conn() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
public class Atm_management  {
    private static final String URL = "jdbc:mysql://localhost:3306/atm_db";
    private static final String USER = "root"; // your MySQL username
    private static final String PASSWORD = ""; // your MySQL password
    static double balance=0.0;
    static double deposit;
    static double withdraw;
    static double recharge;
    private static int loggedUserId = -1;
    private static final ArrayList<String[]> transactionHistory = new ArrayList<>();
    
    public static void setBalance(double b) { balance = b; }
    public static String getBalance()       
    { 
        String Balance = String.valueOf(balance);
        return Balance; 
    }

    public static void setLoggedUserId(int id)
    {
        loggedUserId = id; 
    }
    public static int  getLoggedUserId()
    { 
        return loggedUserId; 
    }
    
    public static void addTransaction(String type, double amount) {
        String[] entry = new String[] {
            type,
            String.valueOf(amount),
            java.time.LocalDateTime.now().toString()
        };
        transactionHistory.add(entry);
    }

    public static ArrayList<String[]> getTransactionHistory() {
        return transactionHistory;
    }
    
    
    public static void recordTx(String type, double amount) {
    int uid = getLoggedUserId();
    if (uid == -1) return;    // not logged in

    try (Connection c = DB.conn()) {
        // 1) update balance
        String upd = switch (type) {
            case "Deposit"  -> "UPDATE users SET balance = balance + ? WHERE id = ?";
            case "Withdraw",
                 "Recharge" -> "UPDATE users SET balance = balance - ? WHERE id = ?";
            default -> throw new IllegalArgumentException("type");
        };
        try (PreparedStatement ps = c.prepareStatement(upd)) {
            ps.setDouble(1, amount);
            ps.setInt   (2, uid);
            ps.executeUpdate();
        }

        // 2) insert transaction row
        String ins = "INSERT INTO transactions (user_id, type, amount) VALUES (?,?,?)";
        try (PreparedStatement ps = c.prepareStatement(ins)) {
            ps.setInt   (1, uid);
            ps.setString(2, type);
            ps.setDouble(3, amount);
            ps.executeUpdate();
        }

        // 3) keep in memory too (optional, for quick access)
        balance += type.equals("Deposit") ?  amount : -amount;
        addTransaction(type, amount);  // your existing in‑memory list
    } catch (SQLException ex) {
        ex.printStackTrace();
    }
}

    
    
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    public static void main(String[] args)  {
      
       SwingUtilities.invokeLater(() -> {
           
           mainFrame mainFrame = new mainFrame();
            
        });
    }
    
}
