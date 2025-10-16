<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Account - Online Expense Tracker</title>
<%@ include file="component/all_css.jsp" %>
</head>
<body>
<%@ include file="component/navbar.jsp" %>

<div class="container">
    <!-- Message Section -->
    <c:if test="${not empty msg}">
        <div class="alert alert-info alert-dismissible fade show mt-4" role="alert" style="max-width: 480px; margin: 50px auto 20px auto;">
            ${msg}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <c:remove var="msg"/>
    </c:if>

    <!-- Registration Form -->
    <form method="post" action="userRegister"
          class="p-5 bg-white rounded-4 shadow-lg mt-3" 
          style="max-width: 480px; margin: auto; border: 1px solid #e3e6f0;">
      
        <h3 class="mb-4 text-center fw-bold text-success">Create Your Account</h3>
        <p class="text-center text-muted mb-4">Join us today — it’s quick and easy!</p>

        <div class="mb-3">
            <label for="fullname" class="form-label fw-semibold">Full Name</label>
            <input type="text" class="form-control form-control-lg" id="fullname" name="fullname" placeholder="Enter your full name" required>
        </div>

        <div class="mb-3">
            <label for="email" class="form-label fw-semibold">Email Address</label>
            <input type="email" class="form-control form-control-lg" id="email" name="emailaddress" placeholder="you@example.com" required>
        </div>

        <div class="mb-3">
            <label for="password" class="form-label fw-semibold">Password</label>
            <input type="password" class="form-control form-control-lg" id="password" name="password" placeholder="Enter password" required>
        </div>

        <div class="mb-4">
            <label for="about" class="form-label fw-semibold">About</label>
            <textarea class="form-control form-control-lg" id="about" rows="3" name="about" placeholder="Tell us a bit about yourself..."></textarea>
        </div>

        <button type="submit" class="btn btn-success w-100 py-2 fs-5 shadow-sm">
            Register
        </button>

        <p class="text-center text-muted mt-3 mb-0">
            Already have an account? <a href="login.jsp" class="text-decoration-none text-success fw-semibold">Login</a>
        </p>
    </form>
</div>


</body>
</html>
