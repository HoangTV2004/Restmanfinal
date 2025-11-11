package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DAO {
	private static final String URL="jdbc:mysql://localhost:3306/restman";
	private static final String username = "root";
	private static final String password = "123456";
	public Connection conn;
	public void connect() throws ClassNotFoundException, SQLException {
		 if (conn == null || conn.isClosed()) {
	            try {
	                Class.forName("com.mysql.jdbc.Driver");
	            } catch (ClassNotFoundException e) {
	                throw new SQLException(e);
	            }
	            conn = DriverManager.getConnection(URL,username,password);
		 }
	}
	public static Connection getConnection() throws SQLException {
            return DriverManager.getConnection(URL,username,password);
	}
	public void disconnect() throws SQLException {
		if(conn != null || !conn.isClosed()) {
			conn.close();
		}
	}
}
