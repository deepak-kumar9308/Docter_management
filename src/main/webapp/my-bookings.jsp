<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>My Bookings | CarePlus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container py-5">
        <h2 class="fw-bold mb-4">My Appointments</h2>
        <div class="card shadow border-0 p-4">
            <table class="table">
                <thead>
                    <tr>
                        <th>Doctor Name</th>
                        <th>Date</th>
                        <th>Time</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="app" items="${appointments}">
                        <tr>
                            <td>Dr. ${app.doctor.user.name}</td>
                            <td>${app.slot.slotDate}</td>
                            <td>${app.slot.startTime} - ${app.slot.endTime}</td>
                            <td><span class="badge bg-success">${app.status}</span></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
            <c:if test="${empty appointments}">
                <p class="text-center text-muted">No appointments booked yet.</p>
            </c:if>
        </div>
        <a href="dashboard.jsp" class="btn btn-link mt-3 text-decoration-none">Back to Dashboard</a>
    </div>
</body>
</html>