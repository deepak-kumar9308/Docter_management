<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login | CarePlus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f0f2f5; font-family: 'Segoe UI', sans-serif; }
        .login-card { margin-top: 100px; border: none; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); }
        .btn-login { background-color: #0d6efd; border: none; padding: 10px; font-weight: 600; }
    </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-4">
                <div class="card login-card p-4">
                    <h2 class="text-center mb-4 fw-bold text-primary">Welcome Back</h2>

                    <% String success = (String) request.getAttribute("successMsg");
                       if (success != null) { %>
                        <div class="alert alert-success py-2 small"><%= success %></div>
                    <% } %>
                    
                    <% String error = (String) request.getAttribute("errorMsg");
                       if (error != null) { %>
                        <div class="alert alert-danger py-2 small"><%= error %></div>
                    <% } %>

                    <form action="LoginServlet" method="POST">
                        <div class="mb-3">
                            <label class="form-label">Email Address</label>
                            <input type="email" name="email" class="form-control" placeholder="example@mail.com" required>
                        </div>
                        <div class="mb-4">
                            <label class="form-label">Password</label>
                            <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                        </div>
                        <button type="submit" class="btn btn-primary btn-login w-100 mb-3">Login</button>
                        <p class="text-center small">New user? <a href="register.jsp" class="text-decoration-none">Create Account</a></p>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>