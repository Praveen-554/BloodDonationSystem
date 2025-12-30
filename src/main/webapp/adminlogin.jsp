<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Admin Login | Blood Donation System</title>

  <style>
    /* ========== RESET ========== */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: "Poppins", sans-serif;
    }

    :root {
      --primary: #8e0e00;
      --secondary: #e63946;
      --light: #fff;
      --dark: #222;
    }

    /* ========== PAGE LAYOUT (LOGIN) ========== */
    body {
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      background: linear-gradient(to right, #8e0e00, #e63946);
      padding: 20px;
    }

    /* ========== LOGIN CARD ========== */
    .login-container {
      position: relative;
      background: var(--light);
      padding: 40px 35px;
      border-radius: 12px;
      box-shadow: 0 8px 25px rgba(0,0,0,0.25);
      width: 100%;
      max-width: 400px;
      animation: fadeIn 0.6s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    /* ========== BACK BUTTON (LOGIN STANDARD) ========== */
    .back-btn {
      position: absolute;
      top: 14px;
      left: 14px;
      background: #f1f1f1;
      color: #333;
      padding: 6px 12px;
      border-radius: 6px;
      text-decoration: none;
      font-size: 13px;
      font-weight: 600;
      transition: background 0.3s;
    }

    .back-btn:hover {
      background: #ddd;
    }

    h2 {
      text-align: center;
      color: var(--primary);
      margin-bottom: 25px;
      text-transform: uppercase;
      letter-spacing: 1px;
      font-size: 22px;
    }

    /* ========== ERROR MESSAGE ========== */
    #error-message {
      text-align: center;
      margin-bottom: 12px;
      min-height: 20px;
      font-size: 14px;
      color: #c71c2b;
      font-weight: 500;
    }

    /* ========== FORM ========== */
    label {
      font-weight: 500;
      margin-bottom: 6px;
      display: block;
      color: var(--dark);
      font-size: 14px;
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
      border-color: var(--primary);
      box-shadow: 0 0 4px rgba(142, 14, 0, 0.6);
    }

    button {
      width: 100%;
      background: var(--primary);
      color: #fff;
      border: none;
      padding: 12px;
      border-radius: 6px;
      font-size: 15px;
      cursor: pointer;
      transition: all 0.3s ease;
      text-transform: uppercase;
      font-weight: 600;
      letter-spacing: 0.5px;
    }

    button:hover {
      background: var(--secondary);
      transform: translateY(-2px);
      box-shadow: 0 6px 15px rgba(0,0,0,0.2);
    }

    /* ========== RESPONSIVE ========== */
    @media (max-width: 480px) {
      .login-container {
        padding: 30px 22px;
      }

      h2 {
        font-size: 20px;
      }
    }
  </style>
</head>

<body>

  <div class="login-container">

    <!-- BACK NAVIGATION -->
    <a href="index.html" class="back-btn">← Back</a>

    <h2>Admin Login</h2>

    <div id="error-message">
      <%
        String errorMsg = (String) request.getAttribute("errorMsg");
        if (errorMsg != null) {
          out.print(errorMsg);
        }
      %>
    </div>

    <form action="user?action=validateAdmin" method="post">
      <label for="admin-id">Admin ID</label>
      <input type="text" id="admin-id" name="admin-id"
             placeholder="Enter your admin ID" required />

      <label for="admin-password">Password</label>
      <input type="password" id="admin-password" name="admin-password"
             placeholder="Enter your password" required />

      <button type="submit">Login</button>
    </form>

  </div>

</body>
</html>
