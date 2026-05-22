package com.safari;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/add-booking")
public class AddBookingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Catching inputs including updated database properties
        String customerName = request.getParameter("customerName");
        String phone = request.getParameter("phone");
        String bookingDate = request.getParameter("bookingDate");
        String priceStr = request.getParameter("price");
        String boatIdStr = request.getParameter("boatId");

        // New features parameters from Maldives client form
        String tourType = request.getParameter("tourType");
        String passengersStr = request.getParameter("passengers");

        if (customerName != null && phone != null && bookingDate != null && priceStr != null && boatIdStr != null) {
            try {
                Connection conn = DBConnection.getConnection();

                // Updated query supporting custom tour parameters
                String sql = "INSERT INTO bookings (customer_name, phone, booking_date, price, boat_id, tour_type, passengers) VALUES (?, ?, ?, ?, ?, ?, ?)";
                PreparedStatement pstmt = conn.prepareStatement(sql);

                pstmt.setString(1, customerName);
                pstmt.setString(2, phone);
                pstmt.setString(3, bookingDate);
                pstmt.setDouble(4, Double.parseDouble(priceStr));
                pstmt.setInt(5, Integer.parseInt(boatIdStr));
                pstmt.setString(6, tourType != null ? tourType : "Dolphin Cruise");
                pstmt.setInt(7, passengersStr != null ? Integer.parseInt(passengersStr) : 2);

                pstmt.executeUpdate();

                pstmt.close();
                conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // Redirect safely back to home landing grid catalog
        response.sendRedirect("index.jsp");
    }
}