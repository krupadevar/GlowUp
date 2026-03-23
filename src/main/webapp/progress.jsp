<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.glowup.DBConnection" %>
<%
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    int userId = (int) session.getAttribute("user_id");
%>
<!DOCTYPE html>
<html>
<head>
    <title>GlowUp - Progress</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f0f0; margin: 0; }
        .navbar { background: #e91e8c; color: white; padding: 15px 30px; display: flex; justify-content: space-between; }
        .navbar h2 { margin: 0; }
        .navbar a { color: white; text-decoration: none; background: rgba(255,255,255,0.2); padding: 8px 15px; border-radius: 20px; }
        .container { padding: 30px; max-width: 700px; margin: auto; }
        .box { background: white; padding: 25px; border-radius: 15px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); margin-bottom: 20px; }
        h3 { color: #e91e8c; }
        input, textarea { width: 100%; padding: 10px; margin: 8px 0; border: 1px solid #ddd; border-radius: 8px; box-sizing: border-box; }
        .btn { background: #e91e8c; color: white; padding: 12px 30px; border: none; border-radius: 25px; font-size: 15px; cursor: pointer; }
        table { width: 100%; border-collapse: collapse; }
        th { background: #e91e8c; color: white; padding: 10px; }
        td { padding: 10px; border-bottom: 1px solid #eee; text-align: center; }
        .back { color: #e91e8c; text-decoration: none; display: inline-block; margin-bottom: 15px; }
    </style>
</head>
<body>
<div class="navbar">
    <h2>💪 GlowUp</h2>
    <a href="dashboard.jsp">Back to Dashboard</a>
</div>
<div class="container">
    <div class="box">
        <h3>📊 Log Today's Progress</h3>
        <form action="ProgressServlet" method="post">
            <input type="number" name="weight" placeholder="Current Weight (kg)" step="0.1" required/>
            <textarea name="notes" placeholder="Notes (how do you feel today?)" rows="3"></textarea>
            <button type="submit" class="btn">Save Progress</button>
        </form>
    </div>
    <div class="box">
        <h3>📅 Progress History</h3>
        <table>
            <tr><th>Date</th><th>Weight (kg)</th><th>Notes</th></tr>
            <%
                try {
                    Connection con = DBConnection.getConnection();
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM progress WHERE user_id=? ORDER BY date DESC");
                    ps.setInt(1, userId);
                    ResultSet rs = ps.executeQuery();
                    while(rs.next()) {
            %>
            <tr>
                <td><%= rs.getString("date") %></td>
                <td><%= rs.getFloat("current_weight") %></td>
                <td><%= rs.getString("notes") %></td>
            </tr>
            <% } con.close(); } catch(Exception e) { out.println("Error: " + e.getMessage()); } %>
        </table>
    </div>
</div>
</body>
</html>