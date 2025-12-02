package classfile;  // Adjust the package as per your setup

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MessageLib {
    private Connection con;
    private Statement stmt;
    private ResultSet rs;

    // Establishing Connection
    public void conOpen() {
        try {
            Class.forName("org.postgresql.Driver");
            con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/fyredb", "postgres", "postgres");
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    // Closing Connection
    public void conClose() {
        try {
            if (stmt != null) stmt.close();
            if (con != null) con.close();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    // Send Message
    public boolean sendMessage(int senderId, int receiverId, String message) {
        try {
            conOpen();
            String query = "INSERT INTO messages(sender_id, receiver_id, message) VALUES (?, ?, ?)";
            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setInt(1, senderId);
            pstmt.setInt(2, receiverId);
            pstmt.setString(3, message);
            pstmt.executeUpdate();
            conClose();
            return true;
        } catch (SQLException ex) {
            ex.printStackTrace();
            return false;
        }
    }

    // Get Messages for a User
    public List<String[]> getMessages(int userId) {
        List<String[]> messages = new ArrayList<>();
        try {
            conOpen();
            String query = "SELECT m.id, s.sname AS sender_name, m.message, m.timestamp " +
                    "FROM messages m " +
                    "JOIN seeker s ON m.sender_id = s.sid " +
                    "WHERE m.receiver_id = ? " +
                    "UNION " +
                    "SELECT m.id, l.lname AS sender_name, m.message, m.timestamp " +
                    "FROM messages m " +
                    "JOIN lister l ON m.sender_id = l.lid " +
                    "WHERE m.receiver_id = ? " +
                    "ORDER BY timestamp";

            PreparedStatement pstmt = con.prepareStatement(query);
            pstmt.setInt(1, userId);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                String[] message = new String[4];
                message[0] = rs.getString("name");
                message[1] = rs.getString("message");
                message[2] = rs.getString("timestamp");
                message[3] = rs.getString("id");
                messages.add(message);
            }
            conClose();
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return messages;
    }
}
