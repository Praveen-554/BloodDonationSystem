<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>User Registration | Blood Donation System</title>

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
    }

    /* ========= BODY ========= */
    body {
      background: linear-gradient(to right, #ff6b6b, #e63946);
      min-height: 100vh;
      padding: 90px 20px 40px;
    }

    /* ========= BACK BUTTON ========= */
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

    /* ========= WRAPPER ========= */
    .register-wrapper {
      display: flex;
      flex-wrap: wrap;
      background: #fff;
      border-radius: 12px;
      box-shadow: 0 6px 20px rgba(0, 0, 0, 0.25);
      max-width: 950px;
      width: 100%;
      margin: auto;
      overflow: hidden;
    }

    .container {
      flex: 1 1 50%;
      padding: 40px 35px;
    }

    .left-container {
      background: #fff;
    }

    .right-container {
      background: #f8f8f8;
      border-left: 2px solid #f1f1f1;
      display: flex;
      flex-direction: column;
      justify-content: center;
    }

    h2 {
      text-align: center;
      color: var(--primary);
      margin-bottom: 25px;
      text-transform: uppercase;
    }

    /* ========= FORM ========= */
    form {
      display: flex;
      width: 100%;
      flex-wrap: wrap;
    }

    label {
      font-weight: 500;
      margin-bottom: 5px;
      display: block;
    }

    input, select {
      width: 100%;
      padding: 10px;
      margin-bottom: 15px;
      border: 1px solid #ccc;
      border-radius: 5px;
      outline: none;
      transition: 0.3s;
    }

    input:focus, select:focus {
      border-color: var(--primary);
      box-shadow: 0 0 3px var(--primary);
    }

    /* ========= BUTTON ========= */
    button {
      background: var(--primary);
      color: white;
      border: none;
      padding: 12px;
      border-radius: 5px;
      font-size: 16px;
      font-weight: 600;
      cursor: pointer;
      transition: 0.3s;
      width: 100%;
      margin-top: 10px;
    }

    button:hover {
      background: #c71c2b;
    }

    /* ========= LINKS ========= */
    .links {
      text-align: center;
      margin-top: 15px;
    }

    .links a {
      color: var(--primary);
      text-decoration: none;
      font-weight: 500;
    }

    .links a:hover {
      text-decoration: underline;
    }

    /* ========= MESSAGE ========= */
    .message {
      text-align: center;
      margin-bottom: 15px;
      font-weight: 500;
      color: var(--primary);
    }

    /* ========= RESPONSIVE ========= */
    @media (max-width: 768px) {
      .register-wrapper {
        flex-direction: column;
      }

      .right-container {
        border-left: none;
        border-top: 2px solid #f1f1f1;
      }
    }
  </style>
</head>

<body>

  <!-- BACK NAVIGATION -->
  <a href="index.html" class="back-btn">← Back</a>

  <div class="register-wrapper">

    <form action="user?action=registerUser" method="POST">

      <!-- LEFT CONTAINER -->
      <div class="container left-container">
        <h2>Personal Details</h2>

        <label for="fullname">Full Name</label>
        <input type="text" id="fullname" name="fullname" placeholder="Enter your full name" required>

        <label for="age">Age</label>
        <input type="number" id="age" name="age" min="18" placeholder="Enter your age" required>

        <label for="gender">Gender</label>
        <select id="gender" name="gender" required>
          <option value="">Select Gender</option>
          <option value="Male">Male</option>
          <option value="Female">Female</option>
          <option value="Other">Other</option>
        </select>

        <label for="blood">Blood Group</label>
        <select id="blood" name="blood_group" required>
          <option value="">Select Blood Group</option>
          <option value="A+">A+</option>
          <option value="A-">A-</option>
          <option value="B+">B+</option>
          <option value="B-">B-</option>
          <option value="O+">O+</option>
          <option value="O-">O-</option>
          <option value="AB+">AB+</option>
          <option value="AB-">AB-</option>
        </select>

        <label for="city">City</label>
        <input type="text" id="city" name="city" placeholder="Enter your city" required>
      </div>

      <!-- RIGHT CONTAINER -->
      <div class="container right-container">
        <h2>Account Details</h2>

        <%
          String message = (String) request.getAttribute("message");
          if (message != null) {
        %>
          <div class="message"><%= message %></div>
        <% } %>

        <label for="phone">Phone Number</label>
        <input type="tel" id="phone" name="phone" placeholder="Enter your mobile number"
               pattern="[0-9]{10}" required>

        <label for="email">Email</label>
        <input type="email" id="email" name="email" placeholder="Enter your email address" required>

        <label for="password">Password</label>
        <input type="password" id="password" name="password" placeholder="Create a password" required>

        <label for="confirm-password">Confirm Password</label>
        <input type="password" id="confirm-password" name="confirm_password"
               placeholder="Re-enter your password" required>

        <button type="submit">Register</button>

        <div class="links">
          <p>Already have an account? <a href="userlogin.jsp">Login here</a></p>
        </div>
      </div>

    </form>
  </div>

</body>
</html>
