package com.safari;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/add-boat")
public class AddBoatServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Fetch inputs from the add-boat form
        String bName = request.getParameter("boatName");
        String capStr = request.getParameter("capacity");
        int capacity = Integer.parseInt(capStr);

        try {
            // Establish DB Connection
            Connection conn = DBConnection.getConnection();

            // SQL query to insert new boat details
            String sql = "INSERT INTO boats (boat_name, capacity) VALUES (?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, bName);
            pstmt.setInt(2, capacity);

            int rows = pstmt.executeUpdate();

            if (rows > 0) {
                // Successfully added: Redirect back to dashboard safely
                response.sendRedirect("dashboard.jsp");
            } else {
                response.getWriter().println("<h1>Failed to register boat!</h1>");
            }

            pstmt.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}