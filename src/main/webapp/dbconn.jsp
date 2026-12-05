<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    Connection conn = null;

    String driver = "com.mysql.cj.jdbc.Driver";

    String url = "jdbc:mysql://localhost:3306/computercommunity?serverTimezone=Asia/Seoul&useUnicode=true&characterEncoding=utf8"; 
    String db_id = "root";  
    String db_pw = "YOUR_DB_PASSWORD"; 

    try {
        Class.forName(driver);
        conn = DriverManager.getConnection(url, db_id, db_pw);
    } catch(Exception e) {
        e.printStackTrace();
        out.println("<h3>DB 연결 실패..</h3>");
        out.println(e.getMessage());
    }
%>
