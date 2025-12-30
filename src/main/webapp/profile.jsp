<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.DAO.UserDAO, com.model.User" %>

<%
    String userEmail = (String) session.getAttribute("userEmail");
    if (userEmail == null) {
        response.sendRedirect("userlogin.jsp");
        return;
    }

    UserDAO udao = new UserDAO();
    User user = null;
    try {
        user = udao.getUserByEmail(userEmail);
    } catch (Exception ex) {
        ex.printStackTrace();
    }

    if (user == null) {
        out.println("User not found!");
        return;
    }

    String message = (String) request.getAttribute("message");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>My Profile | Blood Donation System</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
/* ========= RESET ========= */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Poppins", sans-serif;
}

:root {
    --primary: #e63946;
    --header-height: 70px;
}

/* ========= BODY ========= */
body {
    min-height: 100vh;
    background: linear-gradient(135deg, #ff4b2b, #ff416c);
    padding-top: var(--header-height);
    display: flex;
    flex-direction: column;
}

/* ========= HEADER ========= */
header {
    position: fixed;
    top: 0;
    width: 100%;
    height: var(--header-height);
    background: var(--primary);
    color: #fff;
    display: flex;
    align-items: center;
    justify-content: center;
    z-index: 1000;
}

header h1 {
    font-size: 22px;
    letter-spacing: 1px;
}

/* ========= MAIN ========= */
main {
    flex: 1;
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 30px 15px 40px;
}

/* ========= BACK BUTTON (REAL-WORLD STANDARD) ========= */
.back-btn {
    align-self: flex-start;
    margin-bottom: 16px;
    background: rgba(0,0,0,0.35);
    color: #fff;
    padding: 8px 18px;
    border-radius: 8px;
    text-decoration: none;
    font-size: 14px;
    font-weight: 600;
    transition: background 0.3s;
}

.back-btn:hover {
    background: rgba(0,0,0,0.6);
}

/* ========= PROFILE CARD ========= */
.profile-container {
    background: rgba(255,255,255,0.18);
    backdrop-filter: blur(14px);
    border-radius: 20px;
    padding: 35px 28px;
    width: 100%;
    max-width: 520px;
    color: #fff;
    box-shadow: 0 12px 30px rgba(0,0,0,0.25);
    animation: fadeIn 0.6s ease;
}

/* ========= TITLES ========= */
h2 {
    text-align: center;
    margin-bottom: 14px;
    letter-spacing: 1px;
}

/* ========= MESSAGE ========= */
.message {
    text-align: center;
    margin-bottom: 10px;
    color: #00ffb3;
    font-weight: 600;
}

/* ========= FORM ========= */
label {
    display: block;
    margin-top: 12px;
    font-weight: 600;
}

input, select {
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    border-radius: 8px;
    border: none;
    outline: none;
    font-size: 14px;
}

input:focus, select:focus {
    background: #f3f3f3;
}

/* ========= BUTTONS ========= */
.btn-row {
    display: flex;
    gap: 12px;
    margin-top: 18px;
}

button {
    flex: 1;
    padding: 10px;
    border-radius: 8px;
    border: none;
    cursor: pointer;
    font-size: 15px;
    font-weight: 600;
    transition: transform 0.2s;
}

button:hover {
    transform: scale(1.05);
}

.update-btn {
    background: #28a745;
    color: #fff;
}

.delete-btn {
    background: #c71c2b;
    color: #fff;
}

/* ========= FOOTER ========= */
footer {
    background: #111;
    color: #ccc;
    text-align: center;
    padding: 14px;
}

/* ========= ANIMATION ========= */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}

/* ========= RESPONSIVE ========= */
@media (max-width: 500px) {
    .profile-container {
        padding: 30px 20px;
    }
}
</style>

<script>
function confirmDelete() {
    if (confirm("Are you sure you want to delete your account? This action cannot be undone.")) {
        document.getElementById("profile-form").action = "user?action=deleteAccount";
        document.getElementById("profile-form").submit();
    }
}
</script>
</head>

<body>

<header>
    <h1>Blood Donation System</h1>
</header>

<main>

    <!-- BACK NAVIGATION -->
    <a href="userhomepage.html" class="back-btn">← Back</a>

    <div class="profile-container">

        <h2>My Profile</h2>

        <% if (message != null) { %>
            <div class="message"><%= message %></div>
        <% } %>

        <form id="profile-form" method="post" action="user?action=updateProfile">

            <label>Full Name</label>
            <input type="text" name="fullname" value="<%= user.getFullName() %>" required>

            <label>Age</label>
            <input type="number" name="age" min="18" value="<%= user.getAge() %>" required>

            <label>Gender</label>
            <select name="gender" required>
                <option value="Male" <%= "Male".equals(user.getGender()) ? "selected" : "" %>>Male</option>
                <option value="Female" <%= "Female".equals(user.getGender()) ? "selected" : "" %>>Female</option>
                <option value="Other" <%= "Other".equals(user.getGender()) ? "selected" : "" %>>Other</option>
            </select>

            <label>Blood Group</label>
            <select name="blood_group" required>
                <option value="O+" <%= "O+".equals(user.getBloodGroup()) ? "selected" : "" %>>O+</option>
                <option value="O-" <%= "O-".equals(user.getBloodGroup()) ? "selected" : "" %>>O-</option>
                <option value="A+" <%= "A+".equals(user.getBloodGroup()) ? "selected" : "" %>>A+</option>
                <option value="A-" <%= "A-".equals(user.getBloodGroup()) ? "selected" : "" %>>A-</option>
                <option value="B+" <%= "B+".equals(user.getBloodGroup()) ? "selected" : "" %>>B+</option>
                <option value="B-" <%= "B-".equals(user.getBloodGroup()) ? "selected" : "" %>>B-</option>
                <option value="AB+" <%= "AB+".equals(user.getBloodGroup()) ? "selected" : "" %>>AB+</option>
                <option value="AB-" <%= "AB-".equals(user.getBloodGroup()) ? "selected" : "" %>>AB-</option>
            </select>

            <label>City</label>
            <input type="text" name="city" value="<%= user.getCity() %>" required>

            <label>Phone Number</label>
            <input type="tel" name="phone" value="<%= user.getPhoneNumber() %>" pattern="[0-9]{10}" required>

            <label>Email (cannot be changed)</label>
            <input type="email" value="<%= user.getEmail() %>" readonly>

            <div class="btn-row">
                <button type="submit" class="update-btn">Update Profile</button>
                <button type="button" class="delete-btn" onclick="confirmDelete()">Delete Account</button>
            </div>
        </form>

    </div>
</main>

<footer>
    © 2025 Blood Donation System
</footer>

</body>
</html>
