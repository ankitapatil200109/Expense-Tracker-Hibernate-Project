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


<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-lg border-0 rounded-4">
                <div class="card-body">
                    <h3 class="text-center mb-4 text-success fw-bold">
                        Edit Expense
                    </h3>

                    <form action="../saveExpense" method="post">
                        <div class="mb-3">
                            <label class="form-label">Expense Title</label>
                            <input type="text" name="title" class="form-control"  placeholder="Enter expense title" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Amount (₹)</label>
                            <input type="number" name="amount" class="form-control" placeholder="Enter amount" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Category</label>
                            <select name="category" class="form-select" required>
                                <option value="">-- Select Category --</option>
                                <option value="Food">🍔 Food</option>
                                <option value="Travel">✈️ Travel</option>
                                <option value="Shopping">🛍 Shopping</option>
                                <option value="Bills">💡 Bills</option>
                                <option value="Other">📦 Other</option>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Date</label>
                            <input type="date" name="date" class="form-control" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Description</label>
                            <textarea name="description" class="form-control" rows="3" placeholder="Optional note about this expense..."></textarea>
                        </div>

                        <div class="d-grid">
                            <button type="submit" class="btn btn-success btn-lg">
                                <i class="bi bi-plus-circle"></i> Add Expense
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <div class="text-center mt-3">
                <a href="view_expenses.jsp" class="text-decoration-none">
                    <i class="bi bi-arrow-left"></i> Back to Expense List
                </a>
            </div>
        </div>
    </div>
</div>

</body>
</html>