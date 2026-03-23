package com.glowup;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.*;
import java.sql.*;

public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        int age = Integer.parseInt(request.getParameter("age"));
        String gender = request.getParameter("gender");
        float height = Float.parseFloat(request.getParameter("height"));
        float weight = Float.parseFloat(request.getParameter("weight"));
        String goal = request.getParameter("goal");
        String skinType = request.getParameter("skin_type");
        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO users (name,email,password,age,gender,height,weight,goal,skin_type) VALUES (?,?,?,?,?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setInt(4, age);
            ps.setString(5, gender);
            ps.setFloat(6, height);
            ps.setFloat(7, weight);
            ps.setString(8, goal);
            ps.setString(9, skinType);
            ps.executeUpdate();
            con.close();
            response.sendRedirect("login.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp");
        }
    }
}