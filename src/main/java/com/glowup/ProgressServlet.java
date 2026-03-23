package com.glowup;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;

public class ProgressServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        int userId = (int) session.getAttribute("user_id");
        float weight = Float.parseFloat(request.getParameter("weight"));
        String notes = request.getParameter("notes");
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO progress (user_id, date, current_weight, notes) VALUES (?, CURDATE(), ?, ?)");
            ps.setInt(1, userId);
            ps.setFloat(2, weight);
            ps.setString(3, notes);
            ps.executeUpdate();
            con.close();
            response.sendRedirect("progress.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("progress.jsp");
        }
    }
}