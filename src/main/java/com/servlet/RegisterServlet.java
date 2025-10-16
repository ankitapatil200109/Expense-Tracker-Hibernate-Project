package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.UserDao;
import com.db.HibbernateUtil;
import com.entity.Register;

@WebServlet("/userRegister")
public class RegisterServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String fullname=req.getParameter("fullname");
		String emailaddress=req.getParameter("emailaddress");
		String password=req.getParameter("password");
		String about=req.getParameter("about");
		
		Register r= new Register(fullname,emailaddress,password,about);
		
		UserDao dao=new UserDao(HibbernateUtil.getSessionFactory());
		boolean f=dao.saveUSer(r);
		HttpSession session=req.getSession();
		if(f)
		{
			session.setAttribute("msg","Register Sucessfully");
			resp.sendRedirect("registration.jsp");
//			System.out.println("Register Sucessfully");
			
		}
		else
		{
			session.setAttribute("msg","Error On Server");
			resp.sendRedirect("registartion.jsp");
//			System.out.println("Error in something");
		}
		
		//System.out.println(r);
	}
	
	 
	
	

}
