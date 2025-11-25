package appointment;

import java.time.LocalDateTime;

public class Appointment {
    private String patientName;
    private String doctorName;
    private LocalDateTime dateTime;

    
    public Appointment(String patientName, String doctorName, LocalDateTime dateTime) {
        this.patientName = patientName;
        this.doctorName = doctorName;
        this.dateTime = dateTime;
    }

    // Getters
    public String getPatientName() { return patientName; }
    public String getDoctorName() { return doctorName; }
    public LocalDateTime getDateTime() { return dateTime; }

    // Setters 
    public void setPatientName(String patientName) { this.patientName = patientName; }
    public void setDoctorName(String doctorName) { this.doctorName = doctorName; }
    public void setDateTime(LocalDateTime dateTime) { this.dateTime = dateTime; }
}