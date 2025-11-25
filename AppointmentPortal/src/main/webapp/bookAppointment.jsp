<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, java.time.*, appointment.DoctorDAO" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; padding: 0; background-color: #f4f4f4; }
        header { background-color: #007bff; color: white; padding: 10px; text-align: center; }
        nav { background-color: #333; color: white; padding: 10px; text-align: center; }
        nav a { color: white; margin: 0 15px; text-decoration: none; }
        .container { max-width: 600px; margin: 20px auto; padding: 20px; background: white; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        form { display: flex; flex-direction: column; }
        label { margin-top: 10px; }
        input, select { padding: 10px; margin-top: 5px; border: 1px solid #ddd; border-radius: 5px; }
        button { background-color: #28a745; color: white; border: none; padding: 10px; margin-top: 20px; cursor: pointer; border-radius: 5px; }
        button:hover { background-color: #218838; }
        .error { color: red; font-size: 14px; }
    </style>
    <script>
        function validateForm() {
            const patientName = document.getElementById('patientName').value;
            const date = document.getElementById('date').value;
            const time = document.getElementById('time').value;
            if (!patientName || !date || !time) {
                alert('All fields are required!');
                return false;
            }
            return true;
        }
    </script>
</head>
<body>
    <header>
        <h1>Book an Appointment</h1>
    </header>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="bookAppointment.jsp">Book Appointment</a>
        <a href="viewAppointments.jsp">View Appointments</a>
    </nav>
    <div class="container">
        <%
            String selectedDoctor = request.getParameter("doctor");
            if (selectedDoctor == null) selectedDoctor = "";
            
            DoctorDAO doctorDAO = new DoctorDAO();
            List<String[]> doctors = doctorDAO.getAllDoctors();
        %>
        <form action="confirmation.jsp" method="post" onsubmit="return validateForm()">
            <label for="patientName">Patient Name:</label>
            <input type="text" id="patientName" name="patientName" required>

            <label for="doctor">Doctor:</label>
            <select id="doctor" name="doctor" required>
                <option value="">Select Doctor</option>
                <%
                    for (String[] doctor : doctors) {
                        String selected = doctor[0].equals(selectedDoctor) ? "selected" : "";
                %>
                <option value="<%= doctor[0] %>" <%= selected %>><%= doctor[0] %> (<%= doctor[1] %>)</option>
                <% } %>
            </select>

            <label for="date">Date:</label>
            <input type="date" id="date" name="date" min="<%= LocalDate.now() %>" required>

            <label for="time">Time:</label>
            <input type="time" id="time" name="time" required>

            <button type="submit">Book Appointment</button>
        </form>
    </div>
</body>
</html>