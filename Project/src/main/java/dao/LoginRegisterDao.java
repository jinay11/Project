package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import connection.DBConnection;
import model.PatientModel;

public class LoginRegisterDao {
	public static void insertPatient(PatientModel p) {
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "insert into patient (name,email,phone,password,cpassword) values (?,?,?,?,?)";
			PreparedStatement pt = conn.prepareStatement(sql);
			pt.setString(1, p.getName());
			pt.setString(2, p.getEmail());
			pt.setLong(3, p.getPhone());
			pt.setString(4, p.getPassword());
			pt.setString(5, p.getCpassword());
			pt.executeUpdate();
			System.out.println("data inserted :) ");
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public static PatientModel patientLogin(String email, String password) {
		PatientModel d = null;
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "select * from patient where email=? and password=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, email);
			ps.setString(2, password);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				d = new PatientModel();
				d.setId(rs.getInt("id"));
				d.setName(rs.getString("name"));
				d.setEmail(rs.getString("email"));
				d.setPhone(rs.getLong("phone"));
				d.setPassword(rs.getString("password"));
				d.setCpassword(rs.getString("cpassword"));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return d;
	}

	public static void updatePatient(PatientModel p) {
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "update patient set name=?, email=?, phone=? where id=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, p.getName());
			ps.setString(2, p.getEmail());
			ps.setLong(3, p.getPhone());
			ps.setInt(4, p.getId());
			//ps.setString(4, p.getPassword());
			//ps.setString(5, p.getCpassword());
			ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public static void updatePassword(int id, String newPassword) {
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "update patient set password=? , cpassword=? where id=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, newPassword);
			ps.setString(2, newPassword);
			ps.setInt(3, id);
			ps.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public static PatientModel getPatientById(int id) {
		PatientModel p = null;

		try {
			Connection conn = DBConnection.createConnection();
			String sql = "SELECT * FROM patient WHERE id = ?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				p = new PatientModel();
				p.setId(rs.getInt("id"));
				p.setName(rs.getString("name"));
				p.setEmail(rs.getString("email"));
				p.setPhone(rs.getLong("phone"));
				p.setPassword(rs.getString("password"));
				p.setCpassword(rs.getString("cpassword"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return p;
	}

	public static ArrayList<PatientModel> getAllPatient(){
		ArrayList<PatientModel> list = new ArrayList<>();
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "SELECT * FROM patient ORDER BY id DESC";
			PreparedStatement ps = conn.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				PatientModel pt = new PatientModel();
				pt.setId(rs.getInt("id"));
				pt.setName(rs.getString("name"));
				pt.setEmail(rs.getString("email"));
				pt.setPhone(rs.getLong("phone"));
				pt.setPassword(rs.getString("password"));
				pt.setCpassword(rs.getString("cpassword"));
				
				list.add(pt);
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}
}