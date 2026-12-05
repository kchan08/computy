<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    String num = request.getParameter("num");
    String type = request.getParameter("type");
    String userID = (String) session.getAttribute("userID");

    if (userID == null) {
        out.print("{\"result\": \"NOLOGIN\"}");
        return;
    }

    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
        String sqlCheck = "SELECT VOTE_TYPE FROM BOARD_VOTE WHERE BOARD_NUM = ? AND MEMBER_ID = ?";
        pstmt = conn.prepareStatement(sqlCheck);
        pstmt.setString(1, num);
        pstmt.setString(2, userID);
        rs = pstmt.executeQuery();

        String currentVote = null;
        if (rs.next()) {
            currentVote = rs.getString("VOTE_TYPE");
        }
        rs.close(); pstmt.close();

        if (currentVote == null) {
            String sqlInsert = "INSERT INTO BOARD_VOTE (BOARD_NUM, MEMBER_ID, VOTE_TYPE) VALUES (?, ?, ?)";
            pstmt = conn.prepareStatement(sqlInsert);
            pstmt.setString(1, num);
            pstmt.setString(2, userID);
            pstmt.setString(3, type);
            pstmt.executeUpdate();
            pstmt.close();
            
            String col = type.equals("good") ? "LIKE_COUNT" : "DISLIKE_COUNT";
            String sqlUp = "UPDATE BOARD SET " + col + " = " + col + " + 1 WHERE NUM = ?";
            pstmt = conn.prepareStatement(sqlUp);
            pstmt.setString(1, num);
            pstmt.executeUpdate();
            pstmt.close();

        } else if (currentVote.equals(type)) {
            String sqlDelete = "DELETE FROM BOARD_VOTE WHERE BOARD_NUM = ? AND MEMBER_ID = ?";
            pstmt = conn.prepareStatement(sqlDelete);
            pstmt.setString(1, num);
            pstmt.setString(2, userID);
            pstmt.executeUpdate();
            pstmt.close();
            
            String col = type.equals("good") ? "LIKE_COUNT" : "DISLIKE_COUNT";
            String sqlDown = "UPDATE BOARD SET " + col + " = " + col + " - 1 WHERE NUM = ?";
            pstmt = conn.prepareStatement(sqlDown);
            pstmt.setString(1, num);
            pstmt.executeUpdate();
            pstmt.close();

        } else {
            String sqlUpdate = "UPDATE BOARD_VOTE SET VOTE_TYPE = ? WHERE BOARD_NUM = ? AND MEMBER_ID = ?";
            pstmt = conn.prepareStatement(sqlUpdate);
            pstmt.setString(1, type);
            pstmt.setString(2, num);
            pstmt.setString(3, userID);
            pstmt.executeUpdate();
            pstmt.close();
            
            String oldCol = currentVote.equals("good") ? "LIKE_COUNT" : "DISLIKE_COUNT";
            String newCol = type.equals("good") ? "LIKE_COUNT" : "DISLIKE_COUNT";
            String sqlChange = "UPDATE BOARD SET " + oldCol + " = " + oldCol + " - 1, " + newCol + " = " + newCol + " + 1 WHERE NUM = ?";
            pstmt = conn.prepareStatement(sqlChange);
            pstmt.setString(1, num);
            pstmt.executeUpdate();
            pstmt.close();
        }

        String sqlFinal = "SELECT LIKE_COUNT, DISLIKE_COUNT FROM BOARD WHERE NUM = ?";
        pstmt = conn.prepareStatement(sqlFinal);
        pstmt.setString(1, num);
        rs = pstmt.executeQuery();
        
        if(rs.next()) {
            out.print("{\"result\": \"SUCCESS\", \"like\": " + rs.getInt(1) + ", \"dislike\": " + rs.getInt(2) + "}");
        }

    } catch(Exception e) {
        e.printStackTrace();
        out.print("{\"result\": \"ERROR\"}");
    } finally {
        if(rs!=null) rs.close();
        if(pstmt!=null) pstmt.close();
        if(conn!=null) conn.close();
    }
%>