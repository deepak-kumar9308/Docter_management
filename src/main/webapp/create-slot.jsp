<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Schedule | CarePlus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card border-0 shadow p-4 rounded-4">
                <h4 class="fw-bold text-primary mb-4">Post New Slot</h4>
                <form action="SlotServlet" method="POST">
                    <div class="mb-3">
                        <label class="form-label small fw-bold">Select Date</label>
                        <input type="date" name="date" class="form-control" required>
                    </div>
                    <div class="row">
                        <div class="col-6 mb-3">
                            <label class="form-label small fw-bold">Start Time</label>
                            <input type="time" name="start" class="form-control" required>
                        </div>
                        <div class="col-6 mb-3">
                            <label class="form-label small fw-bold">End Time</label>
                            <input type="time" name="end" class="form-control" required>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-primary w-100 fw-bold py-2 mt-3">Confirm Availability</button>
                    <a href="dashboard.jsp" class="btn btn-link w-100 text-muted mt-2 text-decoration-none">Cancel</a>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>