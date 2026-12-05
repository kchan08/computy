<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    String userID = (String) session.getAttribute("userID");
    String cId = request.getParameter("c_id");
    String boardNum = request.getParameter("board_num");

    if (userID == null) return;

    PreparedStatement pstmt = null;
    try {
        String sqlDelete = "DELETE FROM BOARD_COMMENT WHERE C_ID = ? AND WRITER = ?";
        pstmt = conn.prepareStatement(sqlDelete);
        pstmt.setString(1, cId);
        pstmt.setString(2, userID);
        int result = pstmt.executeUpdate();
        pstmt.close();

        if (result > 0) {
            String sqlUpdate = "UPDATE BOARD SET COMMENT_COUNT = COMMENT_COUNT - 1 WHERE NUM = ?";
            pstmt = conn.prepareStatement(sqlUpdate);
            pstmt.setString(1, boardNum);
            pstmt.executeUpdate();
        }

        response.sendRedirect("board_view.jsp?num=" + boardNum);

    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        if(pstmt!=null) pstmt.close();
        if(conn!=null) conn.close();
    }
%>