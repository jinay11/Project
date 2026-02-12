package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import connection.DBConnection;
import model.Doctor;

public class DoctorDAO {
	public static Doctor loginDoctor(String email, String password) {
		Doctor d = null;

		try {
			Connection conn = DBConnection.createConnection();
			String sql = "SELECT * FROM doctor WHERE email=? AND password=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, email);
			ps.setString(2, password);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				d = new Doctor();
				d.setId(rs.getInt("id"));
				d.setName(rs.getString("name"));
				d.setEmail(rs.getString("email"));
				d.setPassword(rs.getString("password"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return d;
	}

	public static ArrayList<Doctor> getAllDoctors() {
		ArrayList<Doctor> list = new ArrayList<>();
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "SELECT * FROM doctor ORDER BY id DESC";
			PreparedStatement ps = conn.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Doctor dr = new Doctor();
				dr.setId(rs.getInt("id"));
				dr.setName(rs.getString("name"));
				dr.setEmail(rs.getString("email"));
				dr.setPassword(rs.getString("password"));

				list.add(dr);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public static int insertDoctor(Doctor d) {
		int status = 0;
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "INSERT INTO doctor (name, email, password) VALUES (?, ?, ?)";

			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, d.getName());
			pst.setString(2, d.getEmail());
			pst.setString(3, d.getPassword());

			status = pst.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;
	}

	public static boolean updateDoctor(Doctor d) {
	    boolean status = false;

	    try {
	        Connection conn = DBConnection.createConnection();
	        String sql = "UPDATE doctor SET name=?, email=?, password=? WHERE id=?";

	        PreparedStatement pst = conn.prepareStatement(sql);
	        pst.setString(1, d.getName());
	        pst.setString(2, d.getEmail());
	        pst.setString(3, d.getPassword());
	        pst.setInt(4, d.getId());

	        int rows = pst.executeUpdate();
	        if (rows > 0) {
	            status = true;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return status;
	}

	
}