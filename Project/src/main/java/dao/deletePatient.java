package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import connection.DBConnection;

public class deletePatient {

    public static boolean deletePatient(int id) {
        boolean status = false;

        try {
            Connection con = DBConnection.createConnection();
            String sql = "DELETE FROM patient WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            int i = ps.executeUpdate();
            if (i > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}
