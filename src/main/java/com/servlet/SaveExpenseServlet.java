package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.ExpenseDao;
import com.db.HibbernateUtil;
import com.entity.Expenses;
import com.entity.Register;

@WebServlet("/saveExpense")
public class SaveExpenseServlet  extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String title=req.getParameter("title");
		String amount=req.getParameter("amount");
		String category=req.getParameter("category");
		String date=req.getParameter("date");
		String description=req.getParameter("description");
		
		
		HttpSession session=req.getSession();
		   
		Register register=(Register)session.getAttribute("loginUser");
		
		
		Expenses ex = new Expenses(title, date, category, amount, description, register);

		ExpenseDao dao=new ExpenseDao(HibbernateUtil.getSessionFactory());
		
		    boolean f=dao.saveExpense(ex);
		    
		    if(f)
		    {
		    	session.setAttribute("msg","Expenses Added Sucessfully");
				resp.sendRedirect("user/add_expense.jsp");
//				System.out.println("Register Sucessfully");
		    }
		    else
		    {
		    	session.setAttribute("msg","Error On Server");
				resp.sendRedirect("user/add_expense.jsp");
//				System.out.println("Error in something");
		    	
		    }
		
	}
	
	
	
 
}
