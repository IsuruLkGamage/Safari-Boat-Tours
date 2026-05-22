package com.safari;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/toggle-boat-status")
public class ToggleBoatStatusServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String boatId = request.getParameter("id");
        String currentStatus = request.getParameter("status");

        if (boatId != null && currentStatus != null) {
            // Determine the next status based on current status
            String nextStatus = currentStatus.equalsIgnoreCase("Available") ? "Maintenance" : "Available";

            try {
                Connection conn = DBConnection.getConnection();

                // SQL query to update the boat status
                String sql = "UPDATE boats SET status = ? WHERE id = ?";
                PreparedStatement pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, nextStatus);
                pstmt.setInt(2, Integer.parseInt(boatId));

                pstmt.executeUpdate();

                pstmt.close();
                conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // Redirect back to dashboard to see the live status flip
        response.sendRedirect("dashboard.jsp");
    }
}