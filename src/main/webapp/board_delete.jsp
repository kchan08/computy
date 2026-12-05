<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    String userID = (String) session.getAttribute("userID");
    if(userID == null) {
        out.println("<script>alert('권한이 없습니다.'); location.href='login.jsp';</script>");
        return;
    }

    String num = request.getParameter("num");
    
    PreparedStatement pstmt = null;
    try {
        String sql = "DELETE FROM BOARD WHERE NUM = ? AND WRITER = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, num);
        pstmt.setString(2, userID);
        
        int result = pstmt.executeUpdate();
        
        if(result > 0) {
            response.sendRedirect("board_list.jsp");
        } else {
            out.println("<script>alert('삭제 실패 (본인 글이 아닙니다)'); history.back();</script>");
        }
    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        if(pstmt!=null) pstmt.close();
        if(conn!=null) conn.close();
    }
%>