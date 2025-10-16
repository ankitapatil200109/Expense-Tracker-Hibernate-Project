<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@ include file="../component/all_css.jsp" %>
</head>
<body>
<%@ include file="../component/navbar.jsp" %>

<c:if test="${empty loginUser}">
<c:redirect url="../login.jsp"></c:redirect>

</c:if>

<div id="heroCarousel" class="carousel slide mt-4" data-bs-ride="carousel">

  <!-- Indicators -->
  <div class="carousel-indicators">
    <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active"></button>
    <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1"></button>
    <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="2"></button>
  </div>

  <!-- Slides -->
  <div class="carousel-inner rounded-4 shadow-lg">
    <div class="carousel-item active">
      <img src="../img/expense1.jpg" class="d-block w-100" alt="Banner 1" height="500px">
      <div class="carousel-caption d-none d-md-block">
          <h5 class="fw-bold text-light display-6">Track Your Daily Expenses</h5>
        <p class="lead">Stay on top of your spending with real-time expense tracking and smart insights.</p>
      </div>
    </div>

    <div class="carousel-item">
      <img src="../img/expense2.jpeg" class="d-block w-100" alt="Banner 2" height="500px">
      <div class="carousel-caption d-none d-md-block">
                <h5 class="fw-bold text-light display-6">Manage Your Budget Easily</h5>
        <p class="lead">Set monthly goals and monitor your progress — take full control of your finances.</p>
      </div>
    </div>

    <div class="carousel-item">
      <img src="../img/expense5.jpg" class="d-block w-100" alt="Banner 3" height="500px">
      <div class="carousel-caption d-none d-md-block">
             <h5 class="fw-bold text-light display-6">Visualize Financial Insights</h5>
        <p class="lead">Analyze your spending habits through charts and reports for smarter decisions.</p>
      </div>
    </div>
  </div>

  <!-- Controls -->
  <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
    <span class="carousel-control-prev-icon"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
    <span class="carousel-control-next-icon"></span>
    <span class="visually-hidden">Next</span>
  </button>

</div>






</body>
</html>