<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@ include file="component/all_css.jsp" %>
</head>
<body>
<%@ include file="component/navbar.jsp" %>

  <c:if test="${not empty msg}">
        <div class="alert alert-info alert-dismissible fade show mt-4" role="alert" style="max-width: 480px; margin: 50px auto 20px auto;">
            ${msg}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <c:remove var="msg"/>
    </c:if>

<form action="login" method="post"
class="p-5 bg-white rounded-4 shadow-lg mt-5"
      style="max-width: 420px; margin: 60px auto; border: 1px solid #e3e6f0;">
      
  <h3 class="mb-4 text-center fw-bold text-success">Welcome Back!</h3>
  <p class="text-center text-muted mb-4">Login to continue to your account</p>

  <div class="mb-3">
    <label for="email" class="form-label fw-semibold">Email Address</label>
    <input type="email" class="form-control form-control-lg" id="email" name="email" placeholder="you@example.com">
  </div>

  <div class="mb-3">
    <label for="password" class="form-label fw-semibold">Password</label>
    <input type="password" class="form-control form-control-lg" id="password" name="password" placeholder="Enter password">
  </div>

  <div class="d-flex justify-content-between align-items-center mb-4">
    <div class="form-check">
      <input class="form-check-input" type="checkbox" id="remember">
      <label class="form-check-label text-muted" for="remember">Remember me</label>
    </div>
    <a href="#" class="text-decoration-none text-primary fw-semibold">Forgot Password?</a>
  </div>

  <button type="submit" class="btn btn-success w-100 py-2 fs-5 shadow-sm">
    Login
  </button>

  <p class="text-center text-muted mt-3 mb-0">
    Don’t have an account? 
    <a href="registration.jsp" class="text-decoration-none text-success fw-semibold">Register</a>
  </p>
</form>









</body>
</html>