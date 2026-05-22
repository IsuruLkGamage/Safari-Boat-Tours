package com.safari;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Fetch login credentials from the JSP form
        String uname = request.getParameter("username");
        String pass = request.getParameter("password");

        try {
            // Establish connection using the DBConnection utility class
            Connection conn = DBConnection.getConnection();

            // SQL query to validate user credentials
            String sql = "SELECT * FROM users WHERE username = ? AND password = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, uname);
            pstmt.setString(2, pass);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                // Authentication Successful: Create user session
                HttpSession session = request.getSession();
                session.setAttribute("user", uname);

                // Redirect user to the main system dashboard
                response.sendRedirect("dashboard.jsp");
            } else {
                // Authentication Failed: Redirect back to login with error message
                request.setAttribute("errorMessage", "Invalid Username or Password!");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

            // Close database resources
            rs.close();
            pstmt.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}