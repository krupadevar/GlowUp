<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.glowup.DBConnection" %>
<%
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String userName = (String) session.getAttribute("user_name");
    String goal = (String) session.getAttribute("goal");
    String skinType = (String) session.getAttribute("skin_type");
%>
<!DOCTYPE html>
<html>
<head>
    <title>GlowUp - Dashboard</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f0f0; margin: 0; }
        .navbar { background: #e91e8c; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar h2 { margin: 0; }
        .navbar a { color: white; text-decoration: none; background: rgba(255,255,255,0.2); padding: 8px 15px; border-radius: 20px; }
        .container { padding: 30px; max-width: 1100px; margin: auto; }
        .welcome { background: white; padding: 20px; border-radius: 15px; margin-bottom: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .cards { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; }
        .card { background: white; padding: 20px; border-radius: 15px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .card h3 { color: #e91e8c; border-bottom: 2px solid #f0f0f0; padding-bottom: 10px; }
        .card p { color: #555; margin: 8px 0; }
        .badge { background: #fce4ec; color: #e91e8c; padding: 4px 10px; border-radius: 20px; font-size: 13px; }
        .progress-btn { display: block; text-align: center; background: #e91e8c; color: white; padding: 12px; border-radius: 25px; text-decoration: none; margin-top: 20px; }
    </style>
</head>
<body>
<div class="navbar">
    <h2>💪 GlowUp</h2>
    <span>Welcome, <%= userName %>!</span>
    <a href="LogoutServlet">Logout</a>
</div>
<div class="container">
    <div class="welcome">
        <h3>Your Goal: <span class="badge"><%= goal %></span> &nbsp; Skin Type: <span class="badge"><%= skinType %></span></h3>
    </div>
    <div class="cards">
        <!-- Workout Card -->
        <div class="card">
            <h3>🏋️ Workout Plan</h3>
            <%
                try {
                    Connection con = DBConnection.getConnection();
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM workout_plans WHERE goal=?");
                    ps.setString(1, goal);
                    ResultSet rs = ps.executeQuery();
                    while(rs.next()) {
            %>
            <p>✅ <%= rs.getString("exercise_name") %> — <%= rs.getString("duration") %></p>
            <% } con.close(); } catch(Exception e) { out.println("Error: " + e.getMessage()); } %>
        </div>
        <!-- Diet Card -->
        <div class="card">
            <h3>🥗 Diet Plan</h3>
            <%
                try {
                    Connection con2 = DBConnection.getConnection();
                    PreparedStatement ps2 = con2.prepareStatement("SELECT * FROM diet_plans WHERE goal=?");
                    ps2.setString(1, goal);
                    ResultSet rs2 = ps2.executeQuery();
                    while(rs2.next()) {
            %>
            <p>🍽️ <%= rs2.getString("meal_type") %>: <%= rs2.getString("food_item") %> (<%= rs2.getInt("calories") %> cal)</p>
            <% } con2.close(); } catch(Exception e) { out.println("Error: " + e.getMessage()); } %>
        </div>
        <!-- Skincare Card -->
        <div class="card">
            <h3>✨ Skincare Tips</h3>
            <%
                try {
                    Connection con3 = DBConnection.getConnection();
                    PreparedStatement ps3 = con3.prepareStatement("SELECT * FROM skincare WHERE skin_type=?");
                    ps3.setString(1, skinType);
                    ResultSet rs3 = ps3.executeQuery();
                    while(rs3.next()) {
            %>
            <p>💧 <%= rs3.getString("concern") %>: <%= rs3.getString("solution") %></p>
            <% } con3.close(); } catch(Exception e) { out.println("Error: " + e.getMessage()); } %>
        </div>
    </div>
    <a href="progress.jsp" class="progress-btn">📊 Track My Progress</a>
</div>
</body>
</html>