<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Safari Boat - Partner Registration</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: url('https://images.unsplash.com/photo-1544551763-46a013bb70d5?q=80&w=1920') no-repeat center center fixed;
            background-size: cover;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .register-container {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.25);
            border-radius: 16px;
            padding: 40px;
            width: 100%;
            max-width: 400px;
            box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.3);
            color: #ffffff;
        }
        .form-control {
            background: rgba(255, 255, 255, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.3);
            color: #fff;
            border-radius: 8px;
        }
        .form-control:focus {
            background: rgba(255, 255, 255, 0.25);
            color: #fff;
            border-color: #fff;
            box-shadow: none;
        }
        .form-control::placeholder {
            color: #e0e0e0;
        }
        .btn-custom {
            background: #20c997;
            color: white;
            font-weight: bold;
            border-radius: 8px;
            transition: 0.3s;
        }
        .btn-custom:hover {
            background: #198754;
            color: white;
            transform: translateY(-2px);
        }
        a {
            color: #00ffff;
            text-decoration: none;
        }
    </style>
</head>
<body>

<div class="register-container text-center">
    <h2 class="fw-bold mb-2">🤝 Partner Sign-Up</h2>
    <p class="text-light opacity-75 mb-4">Create a new co-owner admin account</p>

    <form action="register" method="POST">
        <div class="mb-3 text-start">
            <label class="form-label fw-semibold">Username</label>
            <input type="text" name="username" class="form-control" placeholder="Choose admin username" required>
        </div>
        <div class="mb-4 text-start">
            <label class="form-label fw-semibold">Password</label>
            <input type="password" name="password" class="form-control" placeholder="Create strong password" required>
        </div>
        <button type="submit" class="btn btn-custom w-100 py-2 mb-3">Register Partner</button>
    </form>

    <div class="mt-3 opacity-75">
        Already have an account? <a href="login.jsp">Login Here</a>
    </div>
</div>

</body>
</html>