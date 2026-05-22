<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String boatId = request.getParameter("boatId");
    String boatName = request.getParameter("boatName");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Your Safari Tour</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(rgba(0, 0, 0, 0.3), rgba(0, 0, 0, 0.3)), url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=1920') no-repeat center center fixed;
            background-size: cover;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .booking-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.25);
            border: none;
        }
    </style>
</head>
<body class="d-flex align-items-center justify-content-center min-vh-100 py-5">

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card booking-card p-4 p-md-5">
                <div class="text-center mb-4">
                    <h2 class="fw-bold text-dark">📅 Secure Boat Reservation</h2>
                    <p class="text-muted">Select your itinerary packages. Price calculates automatically.</p>
                </div>

                <form action="add-booking" method="POST">
                    <input type="hidden" name="boatId" value="<%= boatId %>">

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Selected Yacht / Boat</label>
                        <input type="text" class="form-control bg-light fw-bold text-primary" value="🚢 <%= boatName %>" readonly>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Your Full Name</label>
                        <input type="text" name="customerName" class="form-control" placeholder="e.g. John Doe" required>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <div class="form-group">
                                <label class="form-label fw-semibold">Contact Phone</label>
                                <input type="text" name="phone" class="form-control" placeholder="e.g. 0771234567" required>
                            </div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <div class="form-group">
                                <label class="form-label fw-semibold">Number of Passengers</label>
                                <input type="number" name="passengers" class="form-control" value="2" min="1" max="100" required>
                            </div>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Select Excursion / Tour Type</label>
                        <select name="tourType" id="tourType" class="form-select fw-semibold text-secondary" onchange="calculatePrice()">
                            <option value="Dolphin Cruise">🐬 Dolphin Cruise Experience (Rs. 75,000)</option>
                            <option value="Snorkeling Safari">🤿 Snorkeling Coral Safari Tour (Rs. 120,000)</option>
                            <option value="Deep Sea Fishing">🎣 Deep Sea Sport Fishing Trip (Rs. 180,000)</option>
                            <option value="Overnight Luxury Stay">🌙 Overnight Luxury Cruise Stay (Rs. 350,000)</option>
                        </select>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <div class="form-group">
                                <label class="form-label fw-semibold">Safari Date</label>
                                <input type="date" name="bookingDate" id="bookingDate" class="form-control" required>
                            </div>
                        </div>
                        <div class="col-md-6 mb-4">
                            <div class="form-group">
                                <label class="form-label fw-semibold">Package Price (Rs.)</label>
                                <input type="number" step="0.01" name="price" id="price" class="form-control fw-bold text-success bg-light" value="75000.00" readonly>
                            </div>
                        </div>
                    </div>

                    <div class="d-flex gap-3">
                        <a href="index.jsp" class="btn btn-outline-secondary w-50 fw-bold py-2">Go Back</a>
                        <button type="submit" class="btn btn-info text-white w-50 fw-bold py-2 shadow-sm">Confirm Booking</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    function calculatePrice() {
        const tourType = document.getElementById("tourType").value;
        const priceField = document.getElementById("price");

        // Fixed price mappings
        if (tourType === "Dolphin Cruise") {
            priceField.value = "75000.00";
        } else if (tourType === "Snorkeling Safari") {
            priceField.value = "120000.00";
        } else if (tourType === "Deep Sea Fishing") {
            priceField.value = "180000.00";
        } else if (tourType === "Overnight Luxury Stay") {
            priceField.value = "350000.00";
        }
    }

    // JavaScript to disable past dates in the Calendar
    document.addEventListener("DOMContentLoaded", function() {
        const dateInput = document.getElementById("bookingDate");
        const today = new Date();

        // Format date to YYYY-MM-DD
        const year = today.getFullYear();
        let month = today.getMonth() + 1;
        let day = today.getDate();

        if (month < 10) month = '0' + month;
        if (day < 10) day = '0' + day;

        const minDate = year + '-' + month + '-' + day;

        // Set the minimum selectable date to today
        dateInput.setAttribute("min", minDate);
    });
</script>

</body>
</html>