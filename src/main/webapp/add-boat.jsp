<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Security Check: Prevent guest access
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Safari Boat - Add Boat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="dashboard.jsp">🚢 Boat Safari Management System</a>
        <a href="dashboard.jsp" class="btn btn-outline-light btn-sm">Back to Dashboard</a>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card p-4 shadow-sm">
                <h3 class="fw-bold text-dark mb-4">Register New Boat</h3>

                <form action="add-boat" method="POST">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Boat Name / Model</label>
                        <input type="text" name="boatName" class="form-control" placeholder="e.g., Ocean Wave XL" required>
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-semibold">Maximum Passenger Capacity</label>
                        <input type="number" name="capacity" class="form-control" placeholder="e.g., 12" required>
                    </div>
                    <button type="submit" class="btn btn-primary w-100 fw-bold">Save Boat to Fleet</button>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>