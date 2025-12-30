package com.controller;

import com.DAO.UserDAO;
import com.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/user")
public class UserController extends HttpServlet {

    UserDAO udao = new UserDAO();

    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if (action == null) {
            req.setAttribute("errorMsg", "Action not specified!");
            req.getRequestDispatcher("userlogin.jsp").forward(req, resp);
            return;
        }

        try {
            switch (action) {
                case "registerUser":
                    registerUser(req, resp);
                    break;
                case "deleteAccount":
                    deleteAccount(req, resp);
                    break;
       
                   
                case "deleteUserByAdmin":
                    deleteUserByAdmin(req, resp);
                    break;
          
                case "updateProfile":
                    updateProfile(req, resp);
                    break;
                case "validateUser":
                    validateUser(req, resp);
                    break;
                case "validateAdmin":
                    validateAdmin(req, resp);
                    break;      
                case "findDonorsForUser":
                    findDonorsForUser(req, resp);
                    break;
                    
                case "getAllUsers":
                	getAllUsers(req, resp);
                    break;
                    
                case "findDonorsForAdminbyBG":
                    findDonorsForAdminbyBG(req, resp);
                    break;
                default:
                    req.setAttribute("errorMsg", "Invalid action!");
                    req.getRequestDispatcher("userlogin.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Server error occurred");
        }
    }

    public void validateUser(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        boolean isValid = udao.validateUser(email, password);

        if (isValid) {
            HttpSession session = req.getSession();
            session.setAttribute("userEmail", email);
            resp.sendRedirect("userhomepage.html");
        } else {
            req.setAttribute("errorMsg", "Invalid Email or Password!");
            req.getRequestDispatcher("userlogin.jsp").forward(req, resp);
        }
    }

    public void validateAdmin(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String adminId = req.getParameter("admin-id");
        String adminPass = req.getParameter("admin-password");

        if ("admin".equals(adminId) && "admin@123".equals(adminPass)) {
            HttpSession session = req.getSession();
            session.setAttribute("adminId", adminId);
            resp.sendRedirect("adminhomepage.html");
        } else {
            req.setAttribute("errorMsg", "Invalid Admin ID or Password!");
            req.getRequestDispatcher("adminlogin.jsp").forward(req, resp);
        }
    }

    public void registerUser(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        User user = new User();
        user.setFullName(req.getParameter("fullname"));
        user.setAge(Integer.parseInt(req.getParameter("age")));
        user.setGender(req.getParameter("gender"));
        user.setBloodGroup(req.getParameter("blood_group"));
        user.setCity(req.getParameter("city"));
        user.setPhoneNumber(Long.parseLong(req.getParameter("phone")));
        user.setEmail(req.getParameter("email"));
        user.setPassword(req.getParameter("password"));

        String password = req.getParameter("password");
        String confirm = req.getParameter("confirm_password");

        if (!password.equals(confirm)) {
            req.setAttribute("message", "Passwords do not match!");
            req.getRequestDispatcher("registration.jsp").forward(req, resp);
            return;
        }

        boolean success = udao.registerUser(user);
        if (success) {
            // Show alert and redirect using JSP/HTML script
            resp.setContentType("text/html");
            resp.getWriter().println("<script type='text/javascript'>");
            resp.getWriter().println("alert('Registration successful! Please login.');");
            resp.getWriter().println("window.location.href='userlogin.jsp';");
            resp.getWriter().println("</script>");
        } else {
            req.setAttribute("message", "Account with this email already exists.");
            req.getRequestDispatcher("registration.jsp").forward(req, resp);
        }
    }


    private void updateProfile(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            resp.sendRedirect("userlogin.jsp");
            return;
        }

        String email = (String) session.getAttribute("userEmail");
        User user = new User();

        user.setFullName(req.getParameter("fullname"));
        user.setAge(Integer.parseInt(req.getParameter("age")));
        user.setGender(req.getParameter("gender"));
        user.setBloodGroup(req.getParameter("blood_group"));
        user.setCity(req.getParameter("city"));
        user.setPhoneNumber(Long.parseLong(req.getParameter("phone")));
        user.setEmail(email); // Cannot change email

        boolean updated = udao.updateProfile(user);

        if (updated) {
            resp.setContentType("text/html");
            resp.getWriter().println("<script>"
                + "if(confirm('Profile updated successfully. Click OK to go to homepage!')) { "
                + "window.location='userhomepage.html';"
                + "} else {"
                + "window.location='profile.jsp';"
                + "}"
                + "</script>");
        } else {
            resp.setContentType("text/html");
            resp.getWriter().println("<script>"
                + "alert('Failed to update profile.');"
                + "window.location='profile.jsp';"
                + "</script>");
        }
    }


    private void deleteAccount(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            resp.sendRedirect("userlogin.jsp");
            return;
        }
        String email = (String) session.getAttribute("userEmail");

        boolean deleted = udao.deleteAccount(email);

        if (deleted) {
            session.invalidate();
            resp.sendRedirect("userlogin.jsp");
        } else {
            req.setAttribute("message", "Failed to delete account.");
            req.getRequestDispatcher("profile.jsp").forward(req, resp);
        }
    }
  

 // Called for regular logged-in user searching
    private void findDonorsForUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String bloodGroup = req.getParameter("blood_group");
        HttpSession session = req.getSession(false);
        String userEmail = session != null ? (String) session.getAttribute("userEmail") : null;

        List<User> donors = null;
        try {
            donors = udao.getDonorsByBloodGroup(bloodGroup, userEmail); // exclude self
            req.setAttribute("donors", donors);
            req.setAttribute("selectedBloodGroup", bloodGroup);
        } catch (Exception e) {
            req.setAttribute("message", "Unable to fetch donors.");
        }
        req.getRequestDispatcher("userslist.jsp").forward(req, resp);
    }

    // Called for admin searching donors, no exclusion
    private void findDonorsForAdminbyBG(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String bloodGroup = req.getParameter("blood_group");
        List<User> donors = null;
        try {
            donors = udao.getDonorsByBloodGroup(bloodGroup, null); // no exclusion
            req.setAttribute("donors", donors);
            req.setAttribute("selectedBloodGroup", bloodGroup);
        } catch (Exception e) {
            req.setAttribute("message", "Unable to fetch donors.");
        }
        req.getRequestDispatcher("admin-donorslistbybg.jsp").forward(req, resp);
    }

    private void deleteUserByAdmin(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        String emailToDelete = req.getParameter("email"); // User email to delete from admin page
        String bloodGroup = req.getParameter("blood_group"); // to reload same blood group page

        UserDAO udao = new UserDAO();
        boolean deleted = udao.deleteAccount(emailToDelete);

        if (deleted) {
            req.setAttribute("message", "User deleted successfully.");
        } else {
            req.setAttribute("message", "Failed to delete user.");
        }

        // Reload donors list with updated data
        List<User> donors = udao.getDonorsByBloodGroup(bloodGroup, null);
        req.setAttribute("donors", donors);
        req.setAttribute("selectedBloodGroup", bloodGroup);
        req.getRequestDispatcher("admin-donorslistbybg.jsp").forward(req, resp);
    }

    public void getAllUsers(HttpServletRequest req, HttpServletResponse resp) throws Exception {
        List<User> userList = udao.getAllUsers();
        req.setAttribute("users", userList);
        req.getRequestDispatcher("allUsers.jsp").forward(req, resp);
    }

}
