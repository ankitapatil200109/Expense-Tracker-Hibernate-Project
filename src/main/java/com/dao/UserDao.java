package com.dao;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

import com.entity.Register;

import jakarta.persistence.Query;

public class UserDao {

	private SessionFactory factory=null;
	private Session session=null;
	private Transaction tx=null;

	public UserDao(SessionFactory factory) {
		super();
		this.factory = factory;
	}
	
	public boolean saveUSer(Register  register)
	{
		boolean f=false;
		try
		{
			session=factory.openSession();
			tx=session.beginTransaction();
			
			session.save(register);
			tx.commit();
			f=true;
		}
		catch(Exception e)
		{
			if(tx!=null)
			{
				f=false;
				e.printStackTrace();
			}
			
		}
		return f;
	}
	
	
	public Register login(String email, String password) {
	    Register r = null;
	    Session session = null;

	    try {
	        session = factory.openSession();

	        Query q = session.createQuery(
	            "from Register where emailAddress  = :em and password = :ps",
	            Register.class
	        );
	        q.setParameter("em", email);
	        q.setParameter("ps", password);

	        
	        r = ((org.hibernate.query.Query<Register>) q).uniqueResultOptional().orElse(null);

	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        if (session != null) {
	            session.close();
	        }
	    }

	    return r;
	}

	
	
	

}
