<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    request.setCharacterEncoding("UTF-8");
    String userID = (String) session.getAttribute("userID");
    String boardNum = request.getParameter("board_num");
    String content = request.getParameter("content");

    if (userID == null) {
        out.println("<script>alert('로그인이 필요합니다.'); location.href='login.jsp';</script>");
        return;
    }

    if (content == null || content.trim().equals("")) {
        out.println("<script>alert('내용을 입력해주세요.'); history.back();</script>");
        return;
    }

    PreparedStatement pstmt = null;

    try {
        String sqlInsert = "INSERT INTO BOARD_COMMENT (BOARD_NUM, WRITER, CONTENT, REGDATE) VALUES (?, ?, ?, now())";
        pstmt = conn.prepareStatement(sqlInsert);
        pstmt.setString(1, boardNum);
        pstmt.setString(2, userID);
        pstmt.setString(3, content);
        pstmt.executeUpdate();
        pstmt.close();

        String sqlUpdate = "UPDATE BOARD SET COMMENT_COUNT = COMMENT_COUNT + 1 WHERE NUM = ?";
        pstmt = conn.prepareStatement(sqlUpdate);
        pstmt.setString(1, boardNum);
        pstmt.executeUpdate();

        response.sendRedirect("board_view.jsp?num=" + boardNum);

    } catch(Exception e) {
        e.printStackTrace();
        out.println("<script>alert('댓글 등록 실패'); history.back();</script>");
    } finally {
        if(pstmt!=null) pstmt.close();
        if(conn!=null) conn.close();
    }
%>