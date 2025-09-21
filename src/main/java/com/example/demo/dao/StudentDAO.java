package com.example.demo.dao;

import com.example.demo.model.Student;
import com.example.demo.util.DBUtil;
import java.sql.*;
import java.util.*;

public class StudentDAO {
   
	public List<Student> findAll() throws SQLException {
        String sql = "SELECT id, full_name, email FROM students ORDER BY id";
        List<Student> studentList = new ArrayList<>();
        try (Connection con = DBUtil.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                studentList.add(new Student(
                    rs.getInt("id"),
                    rs.getString("full_name"),
                    rs.getString("email")));
            }
        }
        return studentList;
    }

    public void insert(Student s) throws SQLException {
        String sql = "INSERT INTO students(full_name, email) VALUES (?, ?)";
        try (Connection con = DBUtil.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, s.getFullName());
            ps.setString(2, s.getEmail());
            ps.executeUpdate();
        }
    }
}
