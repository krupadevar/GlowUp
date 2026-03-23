<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>GlowUp - Register</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f0f0f0; display: flex; justify-content: center; padding: 30px; }
        .form-box { background: white; padding: 30px; border-radius: 15px; width: 400px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        h2 { color: #e91e8c; text-align: center; }
        input, select { width: 100%; padding: 10px; margin: 8px 0; border: 1px solid #ddd; border-radius: 8px; box-sizing: border-box; }
        .btn { background: #e91e8c; color: white; padding: 12px; width: 100%; border: none; border-radius: 25px; font-size: 16px; cursor: pointer; margin-top: 10px; }
        .btn:hover { background: #c2185b; }
        p { text-align: center; }
        a { color: #e91e8c; }
    </style>
</head>
<body>
<div class="form-box">
    <h2>💪 Create Account</h2>
    <form action="RegisterServlet" method="post">
        <input type="text" name="name" placeholder="Full Name" required/>
        <input type="email" name="email" placeholder="Email" required/>
        <input type="password" name="password" placeholder="Password" required/>
        <input type="number" name="age" placeholder="Age" required/>
        <select name="gender">
            <option value="">Select Gender</option>
            <option value="male">Male</option>
            <option value="female">Female</option>
            <option value="other">Other</option>
        </select>
        <input type="number" name="height" placeholder="Height (cm)" step="0.1"/>
        <input type="number" name="weight" placeholder="Weight (kg)" step="0.1"/>
        <select name="goal">
            <option value="">Select Your Goal</option>
            <option value="weight_loss">Weight Loss</option>
            <option value="muscle_gain">Muscle Gain</option>
            <option value="maintenance">Maintenance</option>
        </select>
        <select name="skin_type">
            <option value="">Select Skin Type</option>
            <option value="oily">Oily</option>
            <option value="dry">Dry</option>
            <option value="combination">Combination</option>
            <option value="sensitive">Sensitive</option>
        </select>
        <button type="submit" class="btn">Register</button>
    </form>
    <p>Already have an account? <a href="login.jsp">Login</a></p>
</div>
</body>
</html>