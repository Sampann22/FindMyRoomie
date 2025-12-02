<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.*" %>
<%@ page import="classfile.Mylib" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="classfile.Mylib" %>

<%public void sendRequest(int seekerId, int listerId) {
    String query = "INSERT INTO request(seeker_id, lister_id, status) VALUES(" + seekerId + ", " + listerId + ", 'pending')";
    Mylib.dml(query);  // This will insert the request into the database
} %>
