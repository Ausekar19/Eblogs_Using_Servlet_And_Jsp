package com.user;

import java.sql.Timestamp;


public class Post {
	
	private int id;
	private String title;
	private String content;
	private Timestamp pdate;
	private UserDetails uid;

	public Post() {
		super();
		// TODO Auto-generated constructor stub
	}



	public Post(int id, String title, String content, Timestamp pdate, UserDetails uid) {
		super();
		this.id = id;
		this.title = title;
		this.content = content;
		this.pdate = pdate;
		this.uid = uid;
	}



	public int getId() {
		return id;
	}



	public void setId(int id) {
		this.id = id;
	}



	public String getTitle() {
		return title;
	}



	public void setTitle(String title) {
		this.title = title;
	}



	public String getContent() {
		return content;
	}



	public void setContent(String content) {
		this.content = content;
	}



	public Timestamp getPdate() {
		return pdate;
	}



	public void setPdate(Timestamp pdate) {
		this.pdate = pdate;
	}



	public UserDetails getUid() {
		return uid;
	}



	public void setUid(UserDetails uid) {
		this.uid = uid;
	}

}
