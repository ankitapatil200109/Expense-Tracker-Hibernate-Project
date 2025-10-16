<%@page import="com.entity.Register"%>
<%@page import="com.db.HibbernateUtil"%>
<%@page import="com.dao.ExpenseDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.List, com.entity.Expenses" %>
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
<c:if test="${empty loginUser}">
<c:redirect url="../login.jsp"></c:redirect>

</c:if>
<%@ include file="../component/navbar.jsp" %>


<div class="container mt-5">
    <h2>My Expenses</h2>
    <c:if test="${not empty msg}">
        <div class="alert alert-info alert-dismissible fade show mt-4" role="alert" style="max-width: 480px; margin: 50px auto 20px auto;">
            ${msg}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <c:remove var="msg"/>
    </c:if>
    <%
        List<Expenses> expenseList = (List<Expenses>) request.getAttribute("expenseList");
    %>
    <table class="table table-bordered">
        <thead class="table-dark">
            <tr>
                
                <th>Title</th>
                <th>Amount</th>
                <th>Category</th>
                <th>Date</th>
                <th>Description</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        
        
        <%
        Register register=(Register)session.getAttribute("loginUser");
        
        ExpenseDao dao=new ExpenseDao(HibbernateUtil.getSessionFactory());
        List<Expenses>list=dao.getAllExpensesByUser(register);
        for(Expenses ex:list)
        {
        %>
         <tr>
                <td><%=ex.getTitle()%></td>
                <td><%=ex.getAmount() %></td>
                <td><%=ex.getCategory() %></td>
                <td><%=ex.getDate() %></td>
                <td><%=ex.getDescription() %></td>
                <td>
                <a href="edit_expense.jsp?id=<%=ex.getId() %>" class="btn btn-primary">Edit</a>
                <a href="../deleteExpense?id=<%=ex.getId() %>" class="btn btn-danger">Delete</a>
                </td>
            </tr>
        <%
        }
        %>
        
           
           
           
          
           
        </tbody>
    </table>
</div>


</body>
</html>