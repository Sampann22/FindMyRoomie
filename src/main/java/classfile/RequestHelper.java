package classfile;
//import java.sql.*;


public class RequestHelper {
    public static void sendRequest(int seekerId, int listerId) {
    	Mylib mylib = new Mylib();
        String query = "INSERT INTO request(seeker_id, lister_id, status) VALUES(" + seekerId + ", " + listerId + ", 'pending')";
        mylib.dml(query);  // This will insert the request into the database
    }
}
