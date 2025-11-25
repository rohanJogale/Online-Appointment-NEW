<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, appointment.DoctorDAO" %>
<!DOCTYPE html>
<html>
<head>
    <title>Online Appointment Portal</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding: 0; background-color: #f4f4f4; }
        header { background-color: #007bff; color: white; padding: 10px; text-align: center; }
        nav { background-color: #333; color: white; padding: 10px; text-align: center; }
        nav a { color: white; margin: 0 15px; text-decoration: none; }
        .container { max-width: 800px; margin: 20px auto; padding: 20px; background: white; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        .doctor-card { border: 1px solid #ddd; padding: 15px; margin: 10px 0; border-radius: 5px; display: flex; justify-content: space-between; }
        .doctor-card h3 { margin: 0; }
        button { background-color: #28a745; color: white; border: none; padding: 10px; cursor: pointer; border-radius: 5px; }
        button:hover { background-color: #218838; }
    </style>
</head>
<body>
    <header>
        <h1>Online Appointment Management Portal</h1>
    </header>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="bookAppointment.jsp">Book Appointment</a>
        <a href="viewAppointments.jsp">View Appointments</a>
    </nav>
    <div class="container">
        <h2>Available Doctors</h2>
        <%
            DoctorDAO doctorDAO = new DoctorDAO();
            List<String[]> doctors = doctorDAO.getAllDoctors();
            for (String[] doctor : doctors) {
        %>
        <div class="doctor-card">
            <div>
                <h3><%= doctor[0] %></h3>
                <p>Specialization: <%= doctor[1] %></p>
                <p>Consultation Fee: <%= doctor[2] %></p>
            </div>
            <a href="bookAppointment.jsp?doctor=<%= java.net.URLEncoder.encode(doctor[0], "UTF-8") %>">
                <button>Book Appointment</button>
            </a>
        </div>
        <% } %>
    </div>
</body>
</html>