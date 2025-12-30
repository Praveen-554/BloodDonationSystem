<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.model.User" %>

<%
    List<User> donors = (List<User>) request.getAttribute("donors");
    String bloodGroup = (String) request.getAttribute("selectedBloodGroup");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Available Donors | Blood Donation System</title>

<style>
/* ========== RESET ========== */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

:root {
  --primary: #e63946;
  --secondary: #1d3557;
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

/* ========== BACK BUTTON ========== */
.back-btn {
  position: fixed;
  top: 20px;
  left: 20px;
  background: rgba(0,0,0,0.4);
  color: #fff;
  padding: 8px 18px;
  border-radius: 8px;
  text-decoration: none;
  font-size: 14px;
  font-weight: 600;
  transition: background 0.3s;
  z-index: 1100;
}

.back-btn:hover {
  background: rgba(0,0,0,0.65);
}

/* ========== HEADER ========== */
header {
  position: fixed;
  top: 0;
  left: 0;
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
  padding: 40px 15px;
}

/* ========== TITLE ========== */
h2 {
  color: #fff;
  font-size: clamp(22px, 4vw, 32px);
  text-align: center;
  margin-bottom: 15px;
}

.group-highlight {
  background: linear-gradient(90deg, #1d3557, #457b9d);
  padding: 4px 12px;
  border-radius: 7px;
  font-weight: 700;
  margin-left: 6px;
}

/* ========== COUNT ========== */
.count {
  color: #ffecec;
  margin-bottom: 20px;
  font-weight: 500;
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
  border-radius: 14px;
  overflow: hidden;
  box-shadow: 0 10px 25px rgba(0,0,0,0.2);
}

th, td {
  padding: 14px;
  text-align: center;
  font-size: 14px;
  border-bottom: 1px solid #ddd;
  white-space: nowrap;
}

th {
  background: var(--primary);
  color: #fff;
}

tr:hover {
  background: rgba(230, 57, 70, 0.08);
}

/* ========== NO DATA ========== */
.no-data {
  color: #fff;
  background: rgba(255,255,255,0.25);
  padding: 12px 25px;
  border-radius: 10px;
  font-weight: 500;
}

/* ========== FOOTER ========== */
footer {
  background: #222;
  color: #ccc;
  text-align: center;
  padding: 14px;
}

/* ========== RESPONSIVE ========== */
@media (max-width: 768px) {
  body {
    padding-top: 95px;
  }
}
</style>
</head>

<body>

<!-- BACK NAVIGATION -->
<a href="usermainpage.html" class="back-btn">← Back</a>

<!-- HEADER -->
<header>
  <h1>Blood Donation System</h1>
</header>

<!-- MAIN -->
<main>

  <h2>
    Available Donors
    <% if (bloodGroup != null) { %>
      for <span class="group-highlight"><%= bloodGroup %></span>
    <% } %>
  </h2>

  <% if (donors == null || donors.isEmpty()) { %>
    <p class="no-data">No donors found for the selected blood group.</p>
  <% } else { %>

    <div class="count">Total Donors Found: <%= donors.size() %></div>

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
          </tr>
          <% } %>
        </tbody>
      </table>
    </div>

  <% } %>

</main>

<!-- FOOTER -->
<footer>
  © 2025 Blood Donation System
</footer>

</body>
</html>
