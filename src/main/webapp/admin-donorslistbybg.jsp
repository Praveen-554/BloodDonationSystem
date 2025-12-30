<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.model.User" %>
<%
    List<User> donors = (List<User>) request.getAttribute("donors");
    String bloodGroup = (String) request.getAttribute("selectedBloodGroup");
    String message = (String) request.getAttribute("message");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Donors | <%= bloodGroup %></title>

<style>
/* ========== RESET ========== */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: "Poppins", Arial, sans-serif;
}

:root {
    --primary: #e63946;
    --secondary: #1d3557;
    --dark: #222;
    --header-height: 70px;
}

/* ========== PAGE LAYOUT ========== */
body {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    background: linear-gradient(120deg, #e63946, #ff758f);
    padding-top: var(--header-height);
}

/* ========== HEADER ========== */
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
    font-size: clamp(18px, 2.5vw, 24px);
    letter-spacing: 1px;
}

/* ========== MAIN ========== */
main {
    flex: 1;
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 30px 15px 40px;
}

/* ========== BACK BUTTON (REAL-WORLD STANDARD) ========== */
.back-btn {
    align-self: flex-start;
    margin-bottom: 16px;
    background: #333;
    color: #fff;
    padding: 8px 18px;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 600;
    font-size: 14px;
    transition: background 0.3s;
}

.back-btn:hover {
    background: #555;
}

/* ========== TITLE ========== */
h2 {
    color: #fff;
    margin-bottom: 15px;
    text-align: center;
    text-shadow: 1px 1px 4px rgba(0,0,0,0.3);
    font-size: clamp(22px, 4vw, 32px);
}

.group-highlight {
    background: linear-gradient(90deg, #1d3557, #457b9d);
    color: #fff;
    padding: 4px 12px;
    border-radius: 7px;
    font-weight: 700;
    margin-left: 7px;
}

/* ========== MESSAGE ========== */
.message {
    margin: 15px 0;
    padding: 12px;
    background: #d7ffd9;
    color: #2e7d32;
    border-radius: 6px;
    border: 1px solid #2e7d32;
    width: min(95%, 900px);
    text-align: center;
    font-weight: 600;
}

/* ========== TABLE ========== */
.table-wrapper {
    width: 100%;
    overflow-x: auto;
    display: flex;
    justify-content: center;
}

table {
    width: min(95%, 1100px);
    border-collapse: collapse;
    background: #fff;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 4px 12px rgba(0,0,0,0.2);
}

th, td {
    padding: 12px 10px;
    border: 1px solid #ddd;
    text-align: center;
    color: var(--dark);
    font-size: 14px;
    white-space: nowrap;
}

th {
    background: var(--primary);
    color: #fff;
}

tr:hover {
    background: rgba(230, 57, 70, 0.08);
}

/* ========== ACTION BUTTON ========== */
button {
    background: var(--primary);
    color: #fff;
    border: none;
    padding: 6px 14px;
    border-radius: 4px;
    cursor: pointer;
    font-weight: 600;
    transition: all 0.3s ease;
}

button:hover {
    background: #c71c2b;
    transform: scale(1.05);
}

p.no-data {
    color: #fff;
    font-weight: bold;
    margin-top: 20px;
}

/* ========== FOOTER ========== */
footer {
    background: #222;
    color: #ccc;
    text-align: center;
    padding: 14px;
    font-size: 14px;
}

/* ========== RESPONSIVE ========== */
@media (max-width: 768px) {
    th, td {
        font-size: 13px;
        padding: 10px;
    }
}
</style>
</head>

<body>

<header>
    <h1>Admin – Donors List</h1>
</header>

<main>

    <!-- BACK NAVIGATION -->
    <a href="adminhomepage.html" class="back-btn">← Back</a>

    <h2>
        Donors For Blood Group:
        <span class="group-highlight"><%= bloodGroup %></span>
    </h2>

    <% if (message != null) { %>
        <div class="message"><%= message %></div>
    <% } %>

    <% if (donors == null || donors.isEmpty()) { %>
        <p class="no-data">No donors found.</p>
    <% } else { %>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>Full Name</th>
                    <th>Age</th>
                    <th>Gender</th>
                    <th>City</th>
                    <th>Phone</th>
                    <th>Email</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
                <% for (User donor : donors) { %>
                <tr>
                    <td><%= donor.getFullName() %></td>
                    <td><%= donor.getAge() %></td>
                    <td><%= donor.getGender() %></td>
                    <td><%= donor.getCity() %></td>
                    <td><%= donor.getPhoneNumber() %></td>
                    <td><%= donor.getEmail() %></td>
                    <td>
                        <form action="user" method="post"
                              onsubmit="return confirm('Are you sure you want to delete this user?');">
                            <input type="hidden" name="action" value="deleteUserByAdmin">
                            <input type="hidden" name="email" value="<%= donor.getEmail() %>">
                            <input type="hidden" name="blood_group" value="<%= bloodGroup %>">
                            <button type="submit">Delete</button>
                        </form>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
    <% } %>

</main>

<footer>
    © 2025 Blood Donation System | Admin Panel
</footer>

</body>
</html>
