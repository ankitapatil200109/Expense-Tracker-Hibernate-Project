package com.dao;

import java.util.ArrayList;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

import com.entity.Expenses;
import com.entity.Register;

import jakarta.persistence.Query;

public class ExpenseDao {
	private SessionFactory factory=null;
	private Session session=null;
	private Transaction tx=null;

	public  ExpenseDao(SessionFactory factory) {
		super();
		this.factory = factory;
	}
	
	public boolean saveExpense(Expenses ex)
	{
		boolean f=false;
		try
		{
			session=factory.openSession();
			tx=session.beginTransaction();
			session.save(ex);
			tx.commit();
			f=true;
			
			
		}
		catch(Exception e)
		{
			if(tx !=null)
			{
				f=false;
				e.printStackTrace();
			}
			
		}
		
		
		return f;
	}
	
	public List<Expenses> getAllExpensesByUser(Register register) {
	    List<Expenses> list = new ArrayList<>();
	    Session session = null;

	    try {
	        session = factory.openSession();
	        Query q = session.createQuery("from Expenses where register = :register", Expenses.class);
	        q.setParameter("register", register);
	        list = q.getResultList();
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        if (session != null) {
	            session.close();
	        }
	    }

	    return list;
	}
	
	public Expenses getExpenseByID(int id)
	{
		Expenses ex=null;
		try {
			session=factory.openSession();
			  Query q = session.createQuery("from Expenses where id = :id", Expenses.class);
		        q.setParameter("id", id);

		        ex = ((org.hibernate.query.Query<Expenses>) q).uniqueResult();
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ex;
	}
	public boolean updateExpense(Expenses ex)
	{
		boolean f=false;
		try
		{
			session=factory.openSession();
			tx=session.beginTransaction();
			session.saveOrUpdate(ex);
			tx.commit();
			f=true;
			
			
		}
		catch(Exception e)
		{
			if(tx !=null)
			{
				f=false;
				e.printStackTrace();
			}
			
		}
		
		
		return f;
	}
	
 public boolean deleteExpnse(int id)
 {
	 boolean f=false;
	 
	 try {
		 
		 session=factory.openSession();
		 tx=session.beginTransaction();
		Expenses ex= session.get(Expenses.class, id);
		session.delete(ex);
		tx.commit();
		f=true;
		
	} catch (Exception e) {
		e.printStackTrace();
	}
	 
	 return f;
	 
 }
  
}
