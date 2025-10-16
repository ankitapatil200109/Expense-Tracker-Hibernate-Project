<%@page import="com.entity.Expenses"%>
<%@page import="com.db.HibbernateUtil"%>
<%@page import="com.dao.ExpenseDao"%>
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


<%
int id=Integer.parseInt(request.getParameter("id"));
ExpenseDao dao=new ExpenseDao(HibbernateUtil.getSessionFactory());
Expenses  ex= dao.getExpenseByID(id);
%>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-lg border-0 rounded-4">
                <div class="card-body">
                    <h3 class="text-center mb-4 text-success fw-bold">
                        Edit Expense
                    </h3>
                    
                    <!-- Message Section -->
    <c:if test="${not empty msg}">
        <div class="alert alert-info alert-dismissible fade show mt-4" role="alert" style="max-width: 480px; margin: 50px auto 20px auto;">
            ${msg}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <c:remove var="msg"/>
    </c:if>
                    
                    <form action="../updateExpense" method="post">
    <!-- Hidden field to send expense ID -->
    <input type="hidden" name="id" value="<%=ex.getId()%>">

    <div class="mb-3">
        <label class="form-label">Expense Title</label>
        <input type="text" name="title" value="<%=ex.getTitle()%>" class="form-control" required>
    </div>
    <div class="mb-3">
        <label class="form-label">Date</label>
        <input type="date" name="date" value="<%=ex.getDate()%>" class="form-control" required>
    </div>

   

    <div class="mb-3">
        <label class="form-label">Category</label>
        <select name="category" class="form-select" required>
            <option value="">-- Select Category --</option>
            <option value="Food" <%= ex.getCategory().equals("Food") ? "selected" : "" %>>🍔 Food</option>
            <option value="Travel" <%= ex.getCategory().equals("Travel") ? "selected" : "" %>>✈️ Travel</option>
            <option value="Shopping" <%= ex.getCategory().equals("Shopping") ? "selected" : "" %>>🛍 Shopping</option>
            <option value="Bills" <%= ex.getCategory().equals("Bills") ? "selected" : "" %>>💡 Bills</option>
            <option value="Other" <%= ex.getCategory().equals("Other") ? "selected" : "" %>>📦 Other</option>
        </select>
    </div>

    
 <div class="mb-3">
        <label class="form-label">Amount (₹)</label>
        <input type="number" name="amount" value="<%=ex.getAmount()%>" class="form-control" required>
    </div>
    <div class="mb-3">
        <label class="form-label">Description</label>
        <textarea name="description" class="form-control" rows="3" placeholder="Optional note..."><%=ex.getDescription()%></textarea>
    </div>

    <div class="d-grid">
        <button type="submit" class="btn btn-success btn-lg">
            <i class="bi bi-save"></i> Update Expense
        </button>
    </div>
</form>

                </div>
            </div>

            <div class="text-center mt-3">
                <a href="view_expense.jsp" class="text-decoration-none">
                    <i class="bi bi-arrow-left"></i> Back to Expense List
                </a>
            </div>
        </div>
    </div>
</div>

</body>
</html>