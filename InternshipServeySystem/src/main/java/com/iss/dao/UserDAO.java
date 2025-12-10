package com.iss.dao;

import java.sql.Connection;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.iss.model.Admin;
import com.iss.model.Student;
import com.iss.util.DBUtil;

//SQL Logic is present in this file
public class UserDAO 
{
	//	this is for student registration
	public boolean registerStudent(Student student) {
		String sql = "Insert into student(USN, NAME, EMAIL, PASSWORD, PHONE, DEPARTMENT, GRAD) Values (?,?,?,?,?,?,?)";
		try(Connection conn = DBUtil.getConnection();
			PreparedStatement ps = conn.prepareStatement(sql)){
			
			ps.setString(1, student.getUsn());
			ps.setString(2, student.getName());
			ps.setString(3, student.getEmail());
			ps.setString(4, student.getPassword());
			ps.setLong(5, student.getPhone());
			ps.setString(6, student.getDepartment());
			ps.setInt(7, student.getGrad());
			
			int i = ps.executeUpdate();
			return i > 0;
		
		}
		catch(SQLException e) {
			e.printStackTrace();
			return false;
		}
	}
	
	//this is for student validation - Student Login
	public Student validateStudent(String usn, String password) {
		String sql = "Select * from student where USN = ? AND PASSWORD = ?";
		
		try(Connection conn = DBUtil.getConnection();
			PreparedStatement ps = conn.prepareStatement(sql)){
			
			ps.setString(1, usn);
			ps.setString(2, password);
			
			try(ResultSet rs = ps.executeQuery()){
				if(rs.next()) {
					Student student = new Student();
					student.setUsn(rs.getString("USN"));
					student.setName(rs.getString("NAME"));
					student.setEmail(rs.getString("EMAIL"));
					student.setPassword(rs.getString("PASSWORD"));
					student.setPhone(rs.getLong("PHONE"));
					student.setDepartment(rs.getString("DEPARTMENT"));
					student.setGrad(rs.getInt("GRAD"));
					return student;	
				}
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
		return null;
	}
	
	//this if for admin validation - Admin Login
	public Admin validateAdmin(String adminId, String password) {
        String sql = "SELECT * FROM admin WHERE PERSONID = ? AND PASSWORD = ?";
        
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, adminId);
            ps.setString(2, password); // Also checks plain text
            
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Admin admin = new Admin();
                    admin.setPersonId(rs.getString("PERSONID"));
                    admin.setName(rs.getString("NAME"));
                    return admin;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
	

}
