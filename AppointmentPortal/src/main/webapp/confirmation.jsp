<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, java.time.*, appointment.Appointment, appointment.AppointmentDAO" %>
<!DOCTYPE html>
<html>
<head>
    <title>Appointment Confirmed</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding: 0; background-color: #f4f4f4; }
        header { background-color: #007bff; color: white; padding: 10px; text-align: center; }
        nav { background-color: #333; color: white; padding: 10px; text-align: center; }
        nav a { color: white; margin: 0 15px; text-decoration: none; }
        .container { max-width: 600px; margin: 20px auto; padding: 20px; background: white; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); text-align: center; }
        .success { color: green; font-size: 18px; }
    </style>
</head>
<body>
    <header>
        <h1>Appointment Confirmed</h1>
    </header>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="bookAppointment.jsp">Book Another</a>
        <a href="viewAppointments.jsp">View Appointments</a>
    </nav>
    <div class="container">
        <%
            String patientName = request.getParameter("patientName");
            String doctorName = request.getParameter("doctor");
            String dateStr = request.getParameter("date");
            String timeStr = request.getParameter("time");

            
            boolean valid = true;
            String errorMsg = "";
            if (patientName == null || patientName.trim().isEmpty()) {
                valid = false;
                errorMsg = "Patient name is required.";
            } else if (doctorName == null || doctorName.trim().isEmpty()) {
                valid = false;
                errorMsg = "Doctor selection is required.";
            } else if (dateStr == null || timeStr == null) {
                valid = false;
                errorMsg = "Date and time are required.";
            }

            if (valid) {
                try {
                    LocalDateTime dateTime = LocalDateTime.of(LocalDate.parse(dateStr), LocalTime.parse(timeStr));
                    Appointment appointment = new Appointment(patientName, doctorName, dateTime);

                   
                    AppointmentDAO dao = new AppointmentDAO();
                    dao.saveAppointment(appointment);
        %>
        <p class="success">Appointment booked successfully!</p>
        <p><strong>Patient:</strong> <%= patientName %></p>
        <p><strong>Doctor:</strong> <%= doctorName %></p>
        <p><strong>Date & Time:</strong> <%= dateTime %></p>
        <%
                } catch (Exception e) {
                    valid = false;
                    errorMsg = "Error saving appointment: " + e.getMessage();
                }
            }

            if (!valid) {
        %>
        <p class="error"><%= errorMsg %></p>
        <a href="bookAppointment.jsp">Go Back</a>
        <%
            }
        %>
    </div>
</body>
</html>