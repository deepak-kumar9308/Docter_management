<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Find a Doctor | CarePlus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f8f9fa; }
        .doc-card { border: none; border-radius: 15px; transition: 0.3s; }
        .doc-card:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(0,0,0,0.1); }
        .badge-special { background-color: #e3f2fd; color: #0d6efd; border-radius: 5px; }
    </style>
</head>
<body>

<div class="container py-5">
    <div class="d-flex justify-content-between align-items-center mb-5">
        <h2 class="fw-bold text-dark">Our Medical Specialists</h2>
        <a href="dashboard.jsp" class="btn btn-outline-secondary btn-sm"><i class="fas fa-arrow-left"></i> Dashboard</a>
    </div>

    <div class="row g-4">
        <c:forEach var="doc" items="${doctors}">
            <div class="col-md-4">
                <div class="card doc-card p-4 h-100">
                    <div class="text-center mb-3">
                        <img src="https://cdn-icons-png.flaticon.com/512/3774/3774299.png" width="80" class="mb-3">
                        <h5 class="fw-bold mb-1">Dr. ${doc.user.name}</h5>
                        <span class="badge badge-special px-3 py-2 small mb-3">${doc.specialization}</span>
                    </div>
                    
                    <div class="small text-muted mb-3 text-center">
                        <i class="fas fa-graduation-cap me-1"></i> ${doc.qualification}
                    </div>

                    <div class="d-flex justify-content-between align-items-center mt-auto border-top pt-3">
                        <div class="text-success fw-bold">₹${doc.fees}</div>
                       <a href="ViewSlotsServlet?doctorId=${doc.id}" class="btn btn-primary rounded-pill">View Slots</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

</body>
</html>