package com.DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.mysql.cj.xdevapi.Result;
import com.user.Post;

public class PostDAO {

	
	public boolean addBlog(String ti, String co, int ui) throws ClassNotFoundException, SQLException {
	
		boolean f=false;

		Connection con =UserDAO.getConn();
		PreparedStatement pst = con.prepareStatement("Insert into post(title,content,uid) values(?,?,?)");
		pst.setString(1, ti);
		pst.setString(2, co);
		pst.setInt(3, ui);
		
		int i=pst.executeUpdate();
		
		if(i==1) {
			f=true;
		}
		con.close();	
		return f;
	}
	
	
	
	public static List<Post> showBlogs(int id) throws ClassNotFoundException, SQLException{
		
		List<Post> list = new ArrayList<Post>();
	
		Connection con =UserDAO.getConn();
		PreparedStatement pst = con.prepareStatement("select * from post where uid=? order by id DESC");
		pst.setInt(1, id);
		ResultSet rs = pst.executeQuery();
		
		while(rs.next()) {
			
			Post p = new Post();
			p.setId(rs.getInt(1));
			p.setTitle(rs.getString(2));
			p.setContent(rs.getString(2));
			p.setPdate(rs.getTimestamp(4));
			
			list.add(p);
		}
		con.close();
		return list;
	}
	
	
	public static Post getBlogById(int id) throws ClassNotFoundException, SQLException {
		
		Post p = new Post();
		
		Connection con = UserDAO.getConn();
		PreparedStatement pst = con.prepareStatement("select * from post where id=?");
		pst.setInt(1, id);
		ResultSet rs = pst.executeQuery();
		
		while(rs.next()) {
			p.setId(rs.getInt(1));
			p.setTitle(rs.getString(2));
			p.setContent(rs.getString(3));
			p.setPdate(rs.getTimestamp(4));
		}
		con.close();
		
		
		return p;
		
	}
	
	public static boolean updateBlog(String ti, String co, int id) throws ClassNotFoundException, SQLException {
		
		boolean f=false;
		Connection con = UserDAO.getConn();
		PreparedStatement pst = con.prepareStatement("update post SET title=?, content=? where id=?");
		pst.setString(1,ti);
		pst.setString(2, co);
		pst.setInt(3, id);
		int i=pst.executeUpdate();
		
		if(i==1) {
			f=true;
		}
		con.close();	
		return f;
	}
	
	
	public static boolean deleteBlog(int id) throws ClassNotFoundException, SQLException {
	
		boolean f = false;
		
		Connection con = UserDAO.getConn();
		PreparedStatement pst = con.prepareStatement("delete from post where id=?");
		pst.setInt(1, id);
		
		int i=pst.executeUpdate();
		
		if(i==1) {
			f=true;
		}
		con.close();	
		return f;
		
	}

}
