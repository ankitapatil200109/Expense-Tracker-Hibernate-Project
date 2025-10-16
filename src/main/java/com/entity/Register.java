package com.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="user_deails")
public class Register {

	@Id
	
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	
	private int id;
	
	private String fullName;
	
	private String emailAddress;
	
	private String password;
	
	private String about;

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getFullName() {
		return fullName;
	}

	public void setFullName(String fullName) {
		this.fullName = fullName;
	}

	public String getEmailAddress() {
		return emailAddress;
	}

	public void setEmailAddress(String emailAddress) {
		this.emailAddress = emailAddress;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}
	
	

	
	
	public String getAbout() {
		return about;
	}

	public void setAbout(String about) {
		this.about = about;
	}

	public Register() {
		super();
		// TODO Auto-generated constructor stub
	}

	public Register(String fullName, String emailAddress, String password,String about) {
		super();
		this.fullName = fullName;
		this.emailAddress = emailAddress;
		this.password = password;
		this.about = about;
	}

	@Override
	public String toString() {
		return "Register [id=" + id + ", fullName=" + fullName + ", emailAddress=" + emailAddress + ", password="
				+ password + ", about=" + about + "]";
	}
	
	
	
	
	
	
	

}
