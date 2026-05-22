<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="com.safari.DBConnection" %>
<%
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
    <title>Safari Boat - Book Safari</title>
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
                <h3 class="fw-bold text-dark mb-4">Create New Booking</h3>

                <form action="add-booking" method="POST">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Customer Name</label>
                        <input type="text" name="customerName" class="form-control" placeholder="e.g., Kasun Perera" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Contact Number</label>
                        <input type="text" name="phone" class="form-control" placeholder="e.g., 0712345678" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Select Safari Boat</label>
                        <select name="boatId" class="form-select" required>
                            <option value="">-- Choose an Available Boat --</option>
                            <%
                                try {
                                    Connection conn = DBConnection.getConnection();
                                    String sql = "SELECT id, boat_name FROM boats WHERE status='Available'";
                                    PreparedStatement pstmt = conn.prepareStatement(sql);
                                    ResultSet rs = pstmt.executeQuery();

                                    while(rs.next()) {
                            %>
                            <option value="<%= rs.getInt("id") %>"><%= rs.getString("boat_name") %></option>
                            <%
                                    }
                                    rs.close(); pstmt.close(); conn.close();
                                } catch(Exception e) { e.printStackTrace(); }
                            %>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Safari Price (Rs.)</label>
                        <input type="number" step="0.01" name="price" class="form-control" placeholder="e.g., 5000.00" required>
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-semibold">Safari Date</label>
                        <input type="date" name="bookingDate" class="form-control" required>
                    </div>
                    <button type="submit" class="btn btn-success w-100 fw-bold">Confirm Safari Reservation</button>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>