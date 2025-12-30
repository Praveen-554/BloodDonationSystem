<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Login | Blood Donation System</title>

<style>
/* ========== RESET ========== */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}

/* ========== PAGE LAYOUT ========== */
body {
  min-height: 100vh;
  background: linear-gradient(to right, #e63946, #ff6b6b);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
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
  z-index: 1000;
}

.back-btn:hover {
  background: rgba(0,0,0,0.65);
}

/* ========== LOGIN CARD ========== */
.login-container {
  background: #fff;
  padding: 40px 35px;
  border-radius: 12px;
  box-shadow: 0 8px 25px rgba(0,0,0,0.25);
  width: 100%;
  max-width: 400px;
  animation: fadeIn 0.6s ease;
}

@keyframes fadeIn {
  from { opacity: 0; transform: translateY(20px); }
  to   { opacity: 1; transform: translateY(0); }
}

.login-container h2 {
  text-align: center;
  color: #e63946;
  margin-bottom: 25px;
  letter-spacing: 1px;
}

/* ========== FORM ========== */
label {
  font-weight: 500;
  margin-bottom: 6px;
  display: block;
  color: #333;
}

input {
  width: 100%;
  padding: 11px;
  margin-bottom: 16px;
  border: 1px solid #ccc;
  border-radius: 6px;
  outline: none;
  font-size: 14px;
  transition: 0.3s;
}

input:focus {
  border-color: #e63946;
  box-shadow: 0 0 4px rgba(230,57,70,0.6);
}

/* ========== BUTTON ========== */
button {
  width: 100%;
  background: #e63946;
  color: white;
  border: none;
  padding: 12px;
  border-radius: 6px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

button:hover {
  background: #c71c2b;
  transform: translateY(-2px);
}

/* ========== LINKS ========== */
.links {
  text-align: center;
  margin-top: 18px;
  font-size: 14px;
}

.links a {
  color: #e63946;
  text-decoration: none;
  font-weight: 500;
}

.links a:hover {
  text-decoration: underline;
}

/* ========== ERROR MESSAGE ========== */
.error {
  color: #c71c2b;
  text-align: center;
  margin-bottom: 12px;
  font-weight: 600;
  font-size: 14px;
}

/* ========== RESPONSIVE ========== */
@media (max-width: 420px) {
  .login-container {
    padding: 30px 22px;
  }
}
</style>
</head>

<body>

<!-- BACK TO HOME -->
<a href="index.html" class="back-btn">← Back</a>

<div class="login-container">
  <h2>User Login</h2>

  <%-- Error message --%>
  <% 
    String errorMsg = (String) request.getAttribute("errorMsg");
    if (errorMsg != null) { 
  %>
    <div class="error"><%= errorMsg %></div>
  <% } %>

  <form action="user?action=validateUser" method="post">

    <label for="email">Email</label>
    <input type="email" id="email" name="email"
           placeholder="Enter your email" required>

    <label for="password">Password</label>
    <input type="password" id="password" name="password"
           placeholder="Enter your password" required>

    <button type="submit">Login</button>

    <div class="links">
      <p>Don’t have an account?
        <a href="registration.jsp">Register Now</a>
      </p>
    </div>
  </form>
</div>

</body>
</html>
