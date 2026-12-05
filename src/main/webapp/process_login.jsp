<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp"%>
<%

request.setCharacterEncoding("UTF-8");
String userID = request.getParameter("id");
String userPW = request.getParameter("pw");

PreparedStatement pstmt = null;
ResultSet rs = null;

try {

	String sql = "SELECT * FROM MEMBER WHERE ID = ? AND PW = ?";
	pstmt = conn.prepareStatement(sql);
	pstmt.setString(1, userID);
	pstmt.setString(2, userPW);


	rs = pstmt.executeQuery();

	if (rs.next()) {

		String name = rs.getString("NAME");

		session.setAttribute("userID", userID);
		session.setAttribute("userName", name);
		
		String saveId = request.getParameter("saveId"); 

	    if (saveId != null && saveId.equals("on")) {

	        Cookie c = new Cookie("savedId", userID);
	        c.setMaxAge(60 * 60 * 24 * 7); 
	        response.addCookie(c);
	    } else {

	        Cookie c = new Cookie("savedId", "");
	        c.setMaxAge(0); 
	        response.addCookie(c);
	    }


		response.sendRedirect("main.jsp");
	} else {

%>
<script>
	alert("아이디 또는 비밀번호를 확인해주세요.");
	history.back();
</script>
<%
}

} catch (SQLException e) {
e.printStackTrace();
out.println("에러 발생: " + e.getMessage());
} finally {
if (rs != null)
rs.close();
if (pstmt != null)
pstmt.close();
if (conn != null)
conn.close();
}
%>