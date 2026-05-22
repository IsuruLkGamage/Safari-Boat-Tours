package com.safari;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/submitInquiry")
public class InquiryServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("cusName");
        String email = request.getParameter("cusEmail");
        String message = request.getParameter("cusMessage");

        try {
            Connection conn = DBConnection.getConnection();
            String sql = "INSERT INTO inquiries (name, email, message) VALUES (?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, email);
            pstmt.setString(3, message);

            pstmt.executeUpdate();
            pstmt.close();
            conn.close();

            // Redirect back to index page with a success trigger
            response.sendRedirect("index.jsp?msgSuccess=true");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=true");
        }
    }
}