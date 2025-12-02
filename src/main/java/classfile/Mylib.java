package classfile;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class Mylib {
    Connection con = null;
    Statement stmt = null;
    ResultSet rs = null;

    public void conOpen() {
        try {
            Class.forName("org.postgresql.Driver");
            con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/fyredb", "postgres", "postgres");
        } catch (Exception ex) {
            ex.printStackTrace(); // Added printStackTrace for better debugging
        }
    }

    public void conClose() {
        try {
            if (stmt != null) stmt.close();
            if (con != null) con.close();
        } catch (Exception ex) {
            ex.printStackTrace(); // Added printStackTrace for better debugging
        }
    }

    public void dml(String qry) {
        try {
            conOpen();
            stmt = con.createStatement();
            System.out.println("Executing query: " + qry);
            stmt.executeUpdate(qry);
            conClose();
        } catch (Exception e) {
            conClose();
            e.printStackTrace();
        }
    }

    public Boolean exists(String qry) throws SQLException {
        try {
            conOpen();
            stmt = con.createStatement();
            rs = stmt.executeQuery(qry);
            if (rs.next()) {
                rs.close();
                conClose();
                return true;
            } else {
                rs.close();
                conClose();
                return false;
            }
        } catch (Exception ex) {
            if (rs != null) rs.close();
            conClose();
            return false;
        }
    }

    // New method added to handle SELECT queries
    public ResultSet select(String qry) throws SQLException {
        try {
            conOpen(); // Open the connection
            stmt = con.createStatement();
          //  System.out.println("Executing query: " + qry); // Log the query for debugging
            rs = stmt.executeQuery(qry); // Execute the query and return the ResultSet
            return rs;
        } catch (Exception ex) {
            ex.printStackTrace();
            throw new SQLException("Error while executing query: " + qry, ex);
        }
    }
}
