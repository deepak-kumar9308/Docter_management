<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment | CarePlus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f4f7f6; }
        .slot-pill { 
            border: 2px solid #0d6efd; 
            border-radius: 50px; 
            transition: 0.3s; 
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .slot-pill:hover { background-color: #0d6efd; color: white !important; }
        .card-header { background-color: #fff; border-bottom: 2px solid #f4f7f6; }
    </style>
</head>
<body>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card border-0 shadow-lg rounded-4">
                <div class="card-header p-4">
                    <h4 class="fw-bold mb-0 text-primary">
                        <i class="fas fa-clock me-2"></i>Available Time Slots
                    </h4>
                </div>
                <div class="card-body p-4 text-center">
                    <p class="text-muted mb-4">Please select a time that suits you best.</p>
                    
                    <div class="row g-3">
                        <c:forEach var="slot" items="${slots}">
                            <div class="col-md-4">
                                <a href="BookAppointmentServlet?slotId=${slot.id}" 
                                   class="slot-pill px-4 py-2 text-primary fw-bold w-100">
                                    ${slot.startTime}
                                </a>
                            </div>
                        </c:forEach>
                    </div>

                    <c:if test="${empty slots}">
                        <div class="py-5">
                            <i class="fas fa-calendar-times fa-3x text-muted mb-3"></i>
                            <h5 class="text-muted">No slots available for this doctor yet.</h5>
                        </div>
                    </c:if>
                </div>
                <div class="card-footer bg-white border-0 p-4">
                    <a href="DoctorListServlet" class="btn btn-link text-decoration-none">
                        <i class="fas fa-arrow-left me-1"></i> Choose another Doctor
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>