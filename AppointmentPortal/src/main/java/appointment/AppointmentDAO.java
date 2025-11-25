package appointment;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class AppointmentDAO {
    public void saveAppointment(Appointment appointment) throws SQLException {
        String sql = "INSERT INTO appointments (patient_name, doctor_id, date_time) VALUES (?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, appointment.getPatientName());
            stmt.setInt(2, getDoctorIdByName(appointment.getDoctorName()));
            stmt.setTimestamp(3, Timestamp.valueOf(appointment.getDateTime()));
            stmt.executeUpdate();
        }
    }

    public List<Appointment> getAllAppointments() throws SQLException {
        List<Appointment> appointments = new ArrayList<>();
        String sql = "SELECT a.patient_name, d.name AS doctor_name, a.date_time FROM appointments a JOIN doctors d ON a.doctor_id = d.id ORDER BY a.date_time";
        try (Connection conn = DBUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                String patientName = rs.getString("patient_name");
                String doctorName = rs.getString("doctor_name");
                LocalDateTime dateTime = rs.getTimestamp("date_time").toLocalDateTime();
                appointments.add(new Appointment(patientName, doctorName, dateTime));
            }
        }
        return appointments;
    }

    private int getDoctorIdByName(String doctorName) throws SQLException {
        String sql = "SELECT id FROM doctors WHERE name = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, doctorName);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("id");
                }
            }
        }
        throw new SQLException("Doctor not found: " + doctorName);
    }
}