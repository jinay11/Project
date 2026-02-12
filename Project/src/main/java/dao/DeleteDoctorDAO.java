package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import connection.DBConnection;

public class DeleteDoctorDAO {
	public static boolean deleteDoctor(int id) {
		boolean status = false;
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "DELETE FROM doctor WHERE id = ?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, id);
			int rows = ps.executeUpdate();
			status = rows > 0;
		}catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}
}