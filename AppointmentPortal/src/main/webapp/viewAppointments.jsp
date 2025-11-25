<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, appointment.Appointment  , appointment.AppointmentDAO" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Appointments</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding: 0; background-color: #f4f4f4; }
        header { background-color: #007bff; color: white; padding: 10px; text-align: center; }
        nav { background-color: #333; color: white; padding: 10px; text-align: center; }
        nav a { color: white; margin: 0 15px; text-decoration: none; }
        .container { max-width: 800px; margin: 20px auto; padding: 20px; background: white; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
        th { background-color: #f2f2f2; }
        .no-appointments { text-align: center; color: #666; font-style: italic; }
    </style>
</head>
<body>
    <header>
        <h1>View Appointments</h1>
    </header>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="bookAppointment.jsp">Book Appointment</a>
        <a href="viewAppointments.jsp">View Appointments</a>
    </nav>
    <div class="container">
        <h2>All Booked Appointments</h2>
        <%
        AppointmentDAO dao = new AppointmentDAO();
        List<Appointment> appointments = dao.getAllAppointments();
;
            if (appointments == null || appointments.isEmpty()) {
        %>
        <p class="no-appointments">No appointments booked yet.</p>
        <%
            } else {
        %>
        <table>
            <thead>
                <tr>
                    <th>Patient Name</th>
                    <th>Doctor</th>
                    <th>Date & Time</th>
                </tr>
            </thead>
            <tbody>
                <%
                    for (Appointment appt : appointments) {
                %>
                <tr>
                    <td><%= appt.getPatientName() %></td>
                    <td><%= appt.getDoctorName() %></td>
                    <td><%= appt.getDateTime() %></td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
        <%
            }
        %>
    </div>
</body>
</html>