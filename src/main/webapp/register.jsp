<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Register | Doctor Management</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body { background-color: #f0f2f5; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
            .register-card { margin-top: 80px; border: none; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); }
            .btn-register { background-color: #0d6efd; border: none; padding: 10px; font-weight: 600; }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-5">
                    <div class="card register-card p-4">
                        <h2 class="text-center mb-4 fw-bold text-primary">Join CarePlus</h2>

                        <% String error = (String) request.getAttribute("errorMsg");
                           if (error != null) { %>
                            <div class="alert alert-danger py-2 small"><%= error %></div>
                        <% } %>

                        <form action="RegisterServlet" method="POST">
                            <div class="mb-3">
                                <label class="form-label">Full Name</label>
                                <input type="text" name="name" class="form-control" placeholder="Enter your name" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Email Address</label>
                                <input type="email" name="email" class="form-control" placeholder="example@mail.com" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Password</label>
                                <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                            </div>
                            <div class="mb-4">
                                <label class="form-label">Account Type</label>
                                <select name="role" class="form-select" required>
                                    <option value="" disabled selected>Select Role</option>
                                    <option value="PATIENT">Patient</option>
                                    <option value="DOCTOR">Doctor</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary btn-register w-100 mb-3">Create Account</button>
                            <p class="text-center small">Already have an account? <a href="login.jsp" class="text-decoration-none">Login Here</a></p>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>