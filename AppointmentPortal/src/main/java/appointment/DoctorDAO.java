package appointment;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DoctorDAO {
    public List<String[]> getAllDoctors() throws SQLException {
        List<String[]> doctors = new ArrayList<>();
        String sql = "SELECT name, specialization, fee FROM doctors";
        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                doctors.add(new String[]{rs.getString("name"), rs.getString("specialization"), "$" + rs.getBigDecimal("fee")});
            }
        }
        return doctors;
    }
}