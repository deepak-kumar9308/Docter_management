<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Setup Professional Profile | CarePlus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card border-0 shadow-sm p-4 rounded-4">
                <h3 class="fw-bold text-primary mb-3">Complete Your Profile</h3>
                <p class="text-muted small">Please provide your professional details to start receiving appointments.</p>
                <hr>
                <form action="DoctorProfileServlet" method="POST">
                    <div class="mb-3">
                        <label class="form-label fw-bold">Specialization</label>
                        <input type="text" name="specialization" class="form-control" placeholder="e.g. Cardiologist" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Qualification</label>
                        <input type="text" name="qualification" class="form-control" placeholder="e.g. MBBS, MD" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Consultation Fees (₹)</label>
                        <input type="number" name="fees" class="form-control" placeholder="500" required>
                    </div>
                    <button type="submit" class="btn btn-primary w-100 py-2 fw-bold">Save Professional Details</button>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>