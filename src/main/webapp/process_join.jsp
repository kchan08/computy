<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>

<%
    request.setCharacterEncoding("UTF-8");

    String id = request.getParameter("id");
    String pw = request.getParameter("pw");
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    
    PreparedStatement pstmt = null;

    try {

        String sql = "INSERT INTO MEMBER (ID, PW, NAME, EMAIL, REGDATE) VALUES (?, ?, ?, ?, now())";
        
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, id);
        pstmt.setString(2, pw);
        pstmt.setString(3, name);
        pstmt.setString(4, email);

        pstmt.executeUpdate();

%>
        <script>
            alert("<%= name %>님, 회원가입이 완료되었습니다!\n로그인 해주세요.");
            location.href = "login.jsp";
        </script>
<%
    } catch(SQLException e) {
        e.printStackTrace();
%>
        <script>
            alert("회원가입 실패!\n이미 사용 중인 아이디이거나 시스템 오류입니다.");
            history.back();
        </script>
<%
    } finally {
        if(pstmt != null) pstmt.close();
        if(conn != null) conn.close();
    }
%>