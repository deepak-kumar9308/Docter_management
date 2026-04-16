<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>Schedule | CarePlus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="bg-light">
<div class="container py-5">
    <div class="card border-0 shadow-sm p-4 rounded-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="fw-bold text-primary mb-0">
                <i class="fas fa-calendar-check me-2"></i>
                ${sessionScope.user.role == 'DOCTOR' ? 'Patient Logs' : 'My Bookings'}
            </h3>
            <a href="dashboard.jsp" class="btn btn-outline-secondary btn-sm">Back to Dashboard</a>
        </div>

        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>Date</th>
                        <th>Time Window</th>
                        <th>${sessionScope.user.role == 'DOCTOR' ? 'Patient Name' : 'Doctor Name'}</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="app" items="${appointments}">
                        <tr>
                            <td class="fw-bold">${app.slot.slotDate}</td>
                            <td>${app.slot.startTime} - ${app.slot.endTime}</td>
                            <td>
                                <i class="fas fa-user-circle me-1 text-muted"></i>
                                ${sessionScope.user.role == 'DOCTOR' ? app.patient.name : app.doctor.user.name}
                            </td>
                            <td><span class="badge bg-success rounded-pill px-3">${app.status}</span></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <c:if test="${empty appointments}">
            <div class="text-center py-5">
                <i class="fas fa-inbox fa-3x text-muted mb-3 opacity-25"></i>
                <p class="text-muted">No records found in the system.</p>
            </div>
        </c:if>
    </div>
</div>
</body>
</html>