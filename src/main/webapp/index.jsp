<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="com.safari.DBConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Safari Island Boat Tours - Sri Lanka</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .hero-section {
            background: linear-gradient(rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.4)), url('https://images.unsplash.com/photo-1544551763-46a013bb70d5?q=80&w=1920') no-repeat center center/cover;
            height: 60vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            text-align: center;
        }
        .boat-card {
            border: none;
            border-radius: 12px;
            overflow: hidden;
            transition: 0.3s;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .boat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }
        .boat-img {
            height: 230px;
            object-fit: cover;
        }
        .navbar-brand {
            font-weight: bold;
            letter-spacing: 1px;
        }
        .review-card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            transition: 0.3s;
        }
        .review-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
    <div class="container">
        <a class="navbar-brand text-info" href="index.jsp">🏝️ SAFARI ISLAND BOAT TOURS</a>
    </div>
</nav>

<div class="hero-section">
    <div>
        <h1 class="display-3 fw-bold">Private Safari Boat Experience</h1>
        <p class="fs-4 text-light opacity-90">Luxurious Traditional Local Dhoani Cruise in Maldives</p>
        <a href="#fleet" class="btn btn-info text-white fw-bold px-4 py-2 mt-3 shadow">Explore Our Fleet</a>
    </div>
</div>

<div class="container my-5" id="fleet">
    <div class="text-center mb-5">
        <h2 class="fw-bold text-dark">Our Luxury Safari Fleet</h2>
        <p class="text-muted">Enjoy full day or overnight trips equipped with abundant facilities such as AC Bedrooms, Sun Deck, and Kitchen.</p>
    </div>

    <div class="row">
        <%
            try {
                Connection conn = DBConnection.getConnection();
                // Fetch all registered boats to show customers
                String sql = "SELECT * FROM boats";
                PreparedStatement pstmt = conn.prepareStatement(sql);
                ResultSet rs = pstmt.executeQuery();

                while(rs.next()) {
                    int boatId = rs.getInt("id");
                    String name = rs.getString("boat_name");
                    int capacity = rs.getInt("capacity");
                    String status = rs.getString("status");
                    String desc = rs.getString("description");
                    String img = rs.getString("image_url");

                    // Only allow booking if the status is strictly 'Available'
                    boolean isAvailable = status.equalsIgnoreCase("Available");
        %>
        <div class="col-md-4 mb-4">
            <div class="card boat-card h-100 bg-white">
                <img src="<%= img %>" class="card-img-top boat-img" alt="Luxury Boat">
                <div class="card-body d-flex flex-column">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <h4 class="card-title fw-bold text-dark mb-0"><%= name %></h4>
                        <span class="badge <%= isAvailable ? "bg-success" : "bg-warning text-dark" %> fw-bold py-2 px-3">
                            ● <%= status %>
                        </span>
                    </div>
                    <p class="text-muted small flex-grow-1"><%= desc %></p>
                    <hr class="text-muted opacity-25">
                    <div class="d-flex justify-content-between align-items-center mt-auto">
                        <span class="fw-semibold text-secondary">👥 Max <%= capacity %> Pax</span>

                        <% if(isAvailable) { %>
                        <a href="customer-booking.jsp?boatId=<%= boatId %>&boatName=<%= name %>" class="btn btn-info text-white fw-bold px-4">Book Now</a>
                        <% } else { %>
                        <button class="btn btn-secondary fw-bold px-3 text-white" disabled>Under Service</button>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
        <%
                }
                rs.close(); pstmt.close(); conn.close();
            } catch(Exception e) { e.printStackTrace(); }
        %>
    </div>
</div>

<div class="container my-5 py-4">
    <div class="text-center mb-5">
        <h2 class="fw-bold text-dark">⭐ What Our Guests Say</h2>
        <p class="text-muted">Read real experiences from luxury travelers around the world.</p>
    </div>
    <div class="row">
        <div class="col-md-4 mb-4">
            <div class="card review-card p-4 h-100 bg-white">
                <div class="text-warning mb-2">⭐⭐⭐⭐⭐</div>
                <p class="text-muted small flex-grow-1">"An absolute dream! The Blue Whale yacht was spectacular. The crew managed everything perfectly. Highly recommended for private family tours!"</p>
                <h6 class="fw-bold text-info mb-0 mt-3">— John Doe (United Kingdom)</h6>
            </div>
        </div>
        <div class="col-md-4 mb-4">
            <div class="card review-card p-4 h-100 bg-white">
                <div class="text-warning mb-2">⭐⭐⭐⭐⭐</div>
                <p class="text-muted small flex-grow-1">"The Catamaran trip on Sea Dolphin was smooth and beautiful. We spotted over 20 dolphins! Booking online was super easy and fast."</p>
                <h6 class="fw-bold text-info mb-0 mt-3">— Sarah Jenkins (Australia)</h6>
            </div>
        </div>
        <div class="col-md-4 mb-4">
            <div class="card review-card p-4 h-100 bg-white">
                <div class="text-warning mb-2">⭐⭐⭐⭐⭐</div>
                <p class="text-muted small flex-grow-1">"Unmatched service. Traditional look with ultimate luxury inside. Spending the night in the Maldives ocean was the highlight of our honeymoon."</p>
                <h6 class="fw-bold text-info mb-0 mt-3">— Yuki Tanaka (Japan)</h6>
            </div>
        </div>
    </div>
</div>

<div class="bg-white border-top border-bottom py-5">
    <div class="container" style="max-width: 600px;">
        <div class="text-center mb-4">
            <h3 class="fw-bold text-dark">📩 Let Us Reach You</h3>
            <p class="text-muted">Have specific luxury preferences or questions? Send us an inquiry message.</p>
        </div>

        <%-- Success Message Notification --%>
        <% if (request.getParameter("msgSuccess") != null) { %>
        <div class="alert alert-success text-center fw-bold py-2 border-0 shadow-sm mb-4" role="alert">
            🎉 Message Sent Successfully! Our reception desk will contact you soon.
        </div>
        <% } %>

        <%-- Error Message Notification --%>
        <% if (request.getParameter("error") != null) { %>
        <div class="alert alert-danger text-center fw-bold py-2 border-0 shadow-sm mb-4" role="alert">
            ❌ Something went wrong. Please try again later.
        </div>
        <% } %>

        <form action="submitInquiry" method="POST">
            <div class="mb-3">
                <input type="text" name="cusName" class="form-control" placeholder="Your Full Name" required>
            </div>
            <div class="mb-3">
                <input type="email" name="cusEmail" class="form-control" placeholder="Email Address" required>
            </div>
            <div class="mb-3">
                <textarea name="cusMessage" class="form-control" rows="3" placeholder="Write your specific tour request details here..." required></textarea>
            </div>
            <button type="submit" class="btn btn-dark w-100 fw-bold py-2">Submit General Inquiry</button>
        </form>
    </div>
</div>

<footer class="bg-dark text-white text-center py-4">
    <p class="mb-1 opacity-75">Phone: +94 77 123 4567 | Email: reservations.safariisland@gmail.com</p>
    <p class="small opacity-50 mb-0">© 2026 Safari Island Boat Tours Sri Lanka - Developed for Safari Assignment</p>
</footer>

</body>
</html>