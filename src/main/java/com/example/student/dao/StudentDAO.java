package com.example.student.dao;

import com.example.student.model.Student;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
    private static final String JDBC_URL = "jdbc:h2:~/studentdb;AUTO_SERVER=TRUE";
    private static final String JDBC_USER = "sa";
    private static final String JDBC_PASSWORD = "";

    public StudentDAO() {
        initializeDatabase();
    }

    private void initializeDatabase() {
        try (Connection connection = getConnection();
             Statement statement = connection.createStatement()) {
            statement.executeUpdate("CREATE TABLE IF NOT EXISTS students ("
                    + "id IDENTITY PRIMARY KEY,"
                    + "name VARCHAR(100),"
                    + "email VARCHAR(150),"
                    + "department VARCHAR(100),"
                    + "age INT"
                    + ")");
        } catch (SQLException e) {
            throw new RuntimeException("Unable to initialize database", e);
        }
    }

    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD);
    }

    public void addStudent(Student student) {
        String sql = "INSERT INTO students (name, email, department, age) VALUES (?, ?, ?, ?)";
        try (Connection connection = getConnection(); PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, student.getName());
            statement.setString(2, student.getEmail());
            statement.setString(3, student.getDepartment());
            statement.setInt(4, student.getAge());
            statement.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Failed to add student", e);
        }
    }

    public List<Student> getAllStudents() {
        List<Student> list = new ArrayList<>();
        String sql = "SELECT id, name, email, department, age FROM students ORDER BY id";
        try (Connection connection = getConnection(); PreparedStatement statement = connection.prepareStatement(sql); ResultSet resultSet = statement.executeQuery()) {
            while (resultSet.next()) {
                list.add(mapRow(resultSet));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Failed to retrieve students", e);
        }
        return list;
    }

    public List<Student> searchStudents(String query) {
        List<Student> list = new ArrayList<>();
        String sql = "SELECT id, name, email, department, age FROM students WHERE LOWER(name) LIKE ? OR email LIKE ? ORDER BY id";
        try (Connection connection = getConnection(); PreparedStatement statement = connection.prepareStatement(sql)) {
            String searchTerm = "%" + query.trim().toLowerCase() + "%";
            statement.setString(1, searchTerm);
            statement.setString(2, searchTerm);
            try (ResultSet resultSet = statement.executeQuery()) {
                while (resultSet.next()) {
                    list.add(mapRow(resultSet));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Failed to search students", e);
        }
        return list;
    }

    private Student mapRow(ResultSet resultSet) throws SQLException {
        return new Student(
                resultSet.getInt("id"),
                resultSet.getString("name"),
                resultSet.getString("email"),
                resultSet.getString("department"),
                resultSet.getInt("age")
        );
    }
}
