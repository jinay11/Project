package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import connection.DBConnection;
import model.Appointment; // 🔥 correct import

public class AppointmentDAO {

	public static void insertAppointment(Appointment ap) {
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "INSERT INTO appointment (name, email, phone, date, doctor , description) VALUES (?, ?,?, ?, ?, ?)";
			PreparedStatement pt = conn.prepareStatement(sql);
			pt.setString(1, ap.getName());
			pt.setString(2, ap.getEmail());
			pt.setLong(3, ap.getPhone());
			pt.setDate(4, ap.getDate());
			pt.setString(5, ap.getDoctor());
			pt.setString(6, ap.getDescription());
			pt.executeUpdate();
			System.out.println("Appointment Inserted Successfully!");
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public static ArrayList<Appointment> getAllAppointments() {
		ArrayList<Appointment> list = new ArrayList<>();
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "SELECT * FROM appointment ORDER BY id DESC";
			PreparedStatement ps = conn.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Appointment ap = new Appointment();
				ap.setId(rs.getInt("id"));
				ap.setName(rs.getString("name"));
				ap.setEmail(rs.getString("email"));
				ap.setPhone(rs.getLong("phone"));
				ap.setDate(rs.getDate("date"));
				ap.setDoctor(rs.getString("doctor"));
				ap.setDescription(rs.getString("description"));

				list.add(ap);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public static boolean deleteAppointment(int id) {
		boolean status = false;
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "DELETE FROM appointment WHERE id=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, id);

			int rows = ps.executeUpdate();
			status = rows > 0;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;
	}

}