<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="com.safari.DBConnection" %>
<%
    // Session Security Validation
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Initialize counters
    int totalBoatsCount = 0;
    int totalBookingsCount = 0;
    int totalInquiriesCount = 0; // New inquiry counter
    double totalPendingPayments = 0.0;

    // Counters for Chart (Available vs Maintenance)
    int availableBoats = 0;
    int maintenanceBoats = 0;

    // Get search query parameter for filtering bookings
    String searchQuery = request.getParameter("search");
    if (searchQuery == null) {
        searchQuery = "";
    }

    try {
        Connection conn = DBConnection.getConnection();

        // 1. Count total boats
        String boatCountSql = "SELECT COUNT(*) AS total FROM boats";
        PreparedStatement boatPstmt = conn.prepareStatement(boatCountSql);
        ResultSet boatRs = boatPstmt.executeQuery();
        if (boatRs.next()) {
            totalBoatsCount = boatRs.getInt("total");
        }
        boatRs.close(); boatPstmt.close();

        // 2. Count boats by status for the Pie Chart
        String statusCountSql = "SELECT status, COUNT(*) AS count FROM boats GROUP BY status";
        PreparedStatement statusPstmt = conn.prepareStatement(statusCountSql);
        ResultSet statusRs = statusPstmt.executeQuery();
        while (statusRs.next()) {
            String status = statusRs.getString("status");
            if (status.equalsIgnoreCase("Available")) {
                availableBoats = statusRs.getInt("count");
            } else if (status.equalsIgnoreCase("Maintenance")) {
                maintenanceBoats = statusRs.getInt("count");
            }
        }
        statusRs.close(); statusPstmt.close();

        // 3. Count total bookings
        String bookingCountSql = "SELECT COUNT(*) AS total FROM bookings";
        PreparedStatement bookingPstmt = conn.prepareStatement(bookingCountSql);
        ResultSet bookingRs = bookingPstmt.executeQuery();
        if (bookingRs.next()) {
            totalBookingsCount = bookingRs.getInt("total");
        }
        bookingRs.close(); bookingPstmt.close();

        // 4. Calculate total payments
        String sqlSum = "SELECT SUM(price) AS total_sales FROM bookings";
        PreparedStatement sumPstmt = conn.prepareStatement(sqlSum);
        ResultSet sumRs = sumPstmt.executeQuery();
        if (sumRs.next()) {
            totalPendingPayments = sumRs.getDouble("total_sales");
        }
        sumRs.close(); sumPstmt.close();

        // 5. Count Total Customer Inquiries (New Feature)
        String inquiryCountSql = "SELECT COUNT(*) AS total FROM inquiries";
        PreparedStatement inquiryPstmt = conn.prepareStatement(inquiryCountSql);
        ResultSet inquiryRs = inquiryPstmt.executeQuery();
        if (inquiryRs.next()) {
            totalInquiriesCount = inquiryRs.getInt("total");
        }
        inquiryRs.close(); inquiryPstmt.close();

        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Safari Boat - Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="#">🚢 Boat Safari Management System</a>
        <span class="navbar-text text-white fw-semibold">
            Welcome, <%= (session.getAttribute("user") != null) ? session.getAttribute("user") : "Guest" %>!
        </span>
    </div>
</nav>

<div class="container mt-5">

    <div class="row">
        <div class="col-md-3 col-sm-6 mb-4">
            <div class="card text-white bg-primary mb-3 shadow-sm h-100">
                <div class="card-body">
                    <h5 class="card-title">Total Bookings</h5>
                    <p class="card-text fs-2 fw-bold"><%= totalBookingsCount %></p>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-sm-6 mb-4">
            <div class="card text-white bg-success mb-3 shadow-sm h-100">
                <div class="card-body">
                    <h5 class="card-title">Active Boats</h5>
                    <p class="card-text fs-2 fw-bold"><%= totalBoatsCount %></p>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-sm-6 mb-4">
            <div class="card text-white bg-warning mb-3 shadow-sm h-100">
                <div class="card-body">
                    <h5 class="card-title">Total Revenue</h5>
                    <p class="card-text fs-2 fw-bold">Rs. <%= String.format("%,.2f", totalPendingPayments) %></p>
                </div>
            </div>
        </div>
        <div class="col-md-3 col-sm-6 mb-4">
            <div class="card text-white bg-danger mb-3 shadow-sm h-100">
                <div class="card-body">
                    <h5 class="card-title">Customer Inquiries</h5>
                    <p class="card-text fs-2 fw-bold"><%= totalInquiriesCount %></p>
                </div>
            </div>
        </div>
    </div>

    <div class="row mt-2">
        <div class="col-md-4 mb-4">
            <div class="bg-white p-4 rounded-3 shadow-sm border mb-4">
                <h4 class="fw-bold mb-3 text-dark">🚢 Boat Fleet</h4>
                <p class="text-muted">Register new safari boats and manage availability status.</p>
                <a href="add-boat.jsp" class="btn btn-dark fw-bold px-4 w-100">Add New Boat</a>
            </div>

            <div class="bg-white p-4 rounded-3 shadow-sm border mb-4">
                <h4 class="fw-bold mb-3 text-dark">📅 Safari Bookings</h4>
                <p class="text-muted">Create new customer reservations and manage active boat schedules.</p>
                <a href="add-booking.jsp" class="btn btn-primary fw-bold px-4 w-100">Book a Safari</a>
            </div>

            <div class="bg-white p-4 rounded-3 shadow-sm border">
                <h5 class="fw-bold mb-3 text-dark">📊 Fleet Status Chart</h5>
                <div style="max-width: 250px; margin: auto;">
                    <canvas id="boatStatusChart"></canvas>
                </div>
            </div>
        </div>

        <div class="col-md-8 mb-4">

            <div class="bg-white p-4 rounded-3 shadow-sm border mb-4">
                <h4 class="fw-bold mb-3 text-dark">📋 Registered Boats List</h4>
                <div class="table-responsive">
                    <table class="table table-striped table-hover align-middle">
                        <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Boat Name / Model</th>
                            <th>Capacity</th>
                            <th>Status (Click to Switch)</th>
                            <th class="text-center">Action</th>
                        </tr>
                        </thead>
                        <tbody>
                        <%
                            try {
                                Connection conn = DBConnection.getConnection();
                                String sql = "SELECT * FROM boats";
                                PreparedStatement pstmt = conn.prepareStatement(sql);
                                ResultSet rs = pstmt.executeQuery();

                                while(rs.next()) {
                                    int boatId = rs.getInt("id");
                                    String currentStatus = rs.getString("status");
                                    String badgeClass = currentStatus.equalsIgnoreCase("Available") ? "bg-success" : "bg-warning text-dark";
                        %>
                        <tr>
                            <td><%= boatId %></td>
                            <td class="fw-semibold"><%= rs.getString("boat_name") %></td>
                            <td><%= rs.getInt("capacity") %> Passengers</td>
                            <td>
                                <a href="toggle-boat-status?id=<%= boatId %>&status=<%= currentStatus %>"
                                   class="badge <%= badgeClass %> text-decoration-none fw-bold p-2"
                                   title="Click to switch status">
                                    ● <%= currentStatus %>
                                </a>
                            </td>
                            <td class="text-center">
                                <a href="delete-boat?id=<%= boatId %>"
                                   class="btn btn-danger btn-sm fw-bold px-3"
                                   onclick="return confirm('Are you sure you want to remove this boat from the fleet?');">
                                    Remove
                                </a>
                            </td>
                        </tr>
                        <%
                                }
                                rs.close(); pstmt.close(); conn.close();
                            } catch(Exception e) { e.printStackTrace(); }
                        %>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="bg-white p-4 rounded-3 shadow-sm border mb-4">
                <div class="d-flex flex-column flex-sm-row justify-content-between align-items-sm-center mb-3 gap-2">
                    <h4 class="fw-bold text-primary mb-0">📅 Active Safari Bookings</h4>

                    <form action="dashboard.jsp" method="GET" class="d-flex gap-2" style="max-width: 300px;">
                        <input type="text" name="search" class="form-control form-control-sm"
                               placeholder="Search Customer Name..." value="<%= searchQuery %>">
                        <button type="submit" class="btn btn-primary btn-sm fw-bold px-3">Search</button>
                        <% if(!searchQuery.equals("")) { %>
                        <a href="dashboard.jsp" class="btn btn-outline-secondary btn-sm">Clear</a>
                        <% } %>
                    </form>
                </div>

                <div class="table-responsive">
                    <table class="table table-striped table-hover align-middle">
                        <thead class="table-primary">
                        <tr>
                            <th>B_ID</th>
                            <th>Customer Name</th>
                            <th>Phone</th>
                            <th>Assigned Boat</th>
                            <th>Price (Rs.)</th>
                            <th>Safari Date</th>
                            <th class="text-center">Action</th>
                        </tr>
                        </thead>
                        <tbody>
                        <%
                            try {
                                Connection conn = DBConnection.getConnection();

                                String sql = "SELECT b.id, b.customer_name, b.phone, b.booking_date, b.price, bo.boat_name " +
                                        "FROM bookings b INNER JOIN boats bo ON b.boat_id = bo.id " +
                                        "WHERE b.customer_name LIKE ? " +
                                        "ORDER BY b.id DESC";

                                PreparedStatement pstmt = conn.prepareStatement(sql);
                                pstmt.setString(1, "%" + searchQuery + "%");
                                ResultSet rs = pstmt.executeQuery();

                                boolean hasBookings = false;
                                while(rs.next()) {
                                    hasBookings = true;
                                    int bId = rs.getInt("id");
                        %>
                        <tr>
                            <td>#<%= bId %></td>
                            <td class="fw-semibold"><%= rs.getString("customer_name") %></td>
                            <td><%= rs.getString("phone") %></td>
                            <td><span class="badge bg-dark">🚢 <%= rs.getString("boat_name") %></span></td>
                            <td class="fw-bold text-dark"><%= String.format("%,.2f", rs.getDouble("price")) %></td>
                            <td class="text-success fw-bold"><%= rs.getString("booking_date") %></td>
                            <td class="text-center">
                                <a href="delete-booking?id=<%= bId %>"
                                   class="btn btn-danger btn-sm fw-bold px-3"
                                   onclick="return confirm('Are you sure you want to cancel this safari booking?');">
                                    Cancel
                                </a>
                            </td>
                        </tr>
                        <%
                            }
                            if(!hasBookings) {
                        %>
                        <tr>
                            <td colspan="7" class="text-center text-muted py-3">No matching safari reservations found.</td>
                        </tr>
                        <%
                                }
                                rs.close(); pstmt.close(); conn.close();
                            } catch(Exception e) { e.printStackTrace(); }
                        %>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="bg-white p-4 rounded-3 shadow-sm border">
                <h4 class="fw-bold text-danger mb-3">📩 Customer Inquiry Messages</h4>
                <div class="table-responsive">
                    <table class="table table-striped table-hover align-middle">
                        <thead class="table-danger">
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email Address</th>
                            <th>Message Details</th>
                            <th>Received Date</th>
                        </tr>
                        </thead>
                        <tbody>
                        <%
                            try {
                                Connection conn = DBConnection.getConnection();
                                String sqlInq = "SELECT * FROM inquiries ORDER BY id DESC";
                                PreparedStatement inqPstmt = conn.prepareStatement(sqlInq);
                                ResultSet inqRs = inqPstmt.executeQuery();

                                boolean hasInquiries = false;
                                while(inqRs.next()) {
                                    hasInquiries = true;
                                    int inqId = inqRs.getInt("id");
                                    String inqName = inqRs.getString("name");
                                    String inqEmail = inqRs.getString("email");
                                    String inqMsg = inqRs.getString("message");
                                    String inqTime = inqRs.getString("submitted_at");
                        %>
                        <tr>
                            <td>#<%= inqId %></td>
                            <td class="fw-semibold"><%= inqName %></td>
                            <td><a href="mailto:<%= inqEmail %>" class="text-decoration-none"><%= inqEmail %></a></td>
                            <td class="small text-muted text-wrap" style="max-width: 250px;"><%= inqMsg %></td>
                            <td class="text-secondary small fw-medium"><%= inqTime %></td>
                        </tr>
                        <%
                            }
                            if(!hasInquiries) {
                        %>
                        <tr>
                            <td colspan="5" class="text-center text-muted py-3">No customer inquiries received yet.</td>
                        </tr>
                        <%
                                }
                                inqRs.close(); inqPstmt.close(); conn.close();
                            } catch(Exception e) { e.printStackTrace(); }
                        %>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </div>

    <div class="bg-white p-4 rounded-3 shadow-sm mt-2 mb-5">
        <h4 class="fw-bold mb-3">System Status Overview</h4>
        <p class="text-muted">The Boat Safari Authentication module is running successfully with MySQL backend connectivity.</p>
        <a href="login.jsp" class="btn btn-danger fw-bold px-4 mt-2">Logout</a>
    </div>
</div>

<script>
    const ctx = document.getElementById('boatStatusChart').getContext('2d');
    new Chart(ctx, {
        type: 'pie',
        data: {
            labels: ['Available', 'Maintenance'],
            datasets: [{
                data: [<%= availableBoats %>, <%= maintenanceBoats %>],
                backgroundColor: ['#198754', '#ffc107'], // Success Green and Warning Yellow
                borderWidth: 1
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { position: 'bottom' }
            }
        }
    });
</script>

</body>
</html>