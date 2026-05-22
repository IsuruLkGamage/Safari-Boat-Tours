package com.safari;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/delete-booking")
public class DeleteBookingServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get the booking ID from the URL parameter
        String bookingId = request.getParameter("id");

        if (bookingId != null) {
            try {
                Connection conn = DBConnection.getConnection();
                String sql = "DELETE FROM bookings WHERE id = ?";
                PreparedStatement pstmt = conn.prepareStatement(sql);
                pstmt.setInt(1, Integer.parseInt(bookingId));

                pstmt.executeUpdate();

                pstmt.close();
                conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // Redirect back to dashboard to show updated table instantly
        response.sendRedirect("dashboard.jsp");
    }
}