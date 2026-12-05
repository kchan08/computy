<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    String userID = (String) session.getAttribute("userID");
    if (userID == null) {
        out.println("<script>alert('로그인이 필요합니다.'); location.href='login.jsp';</script>");
        return;
    }

    String numStr = request.getParameter("num");
    
    PreparedStatement pstmt = null;

    try {
    	String checkSql = "SELECT count(*) FROM BOARD WHERE REF_ESTIMATE_ID = ?";
        PreparedStatement pstmtCheck = conn.prepareStatement(checkSql);
        pstmtCheck.setString(1, numStr);
        ResultSet rsCheck = pstmtCheck.executeQuery();
    	
        if(rsCheck.next() && rsCheck.getInt(1) > 0) {
            out.println("<script>alert('삭제 불가!\\n이 견적은 게시판에 공유되어 있습니다.\\n게시글을 먼저 삭제해주세요.'); history.back();</script>");
            return;
        }
        pstmtCheck.close();
        
        String sql = "DELETE FROM ESTIMATE WHERE E_ID = ? AND MEMBER_ID = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, numStr);
        pstmt.setString(2, userID);

        int result = pstmt.executeUpdate();

        if (result > 0) {
%>
            <script>
                alert("견적이 삭제되었습니다.");
                location.href = "mypage.jsp";
            </script>
<%
        } else {
%>
            <script>
                alert("삭제 실패! (존재하지 않거나 권한이 없습니다)");
                history.back();
            </script>
<%
        }
    } catch(java.sql.SQLIntegrityConstraintViolationException e) {
%>
        <script>
            alert("주문한 견적은 삭제할 수 없습니다!");
            history.back();
        </script>
<%
    } catch(Exception e) {
        e.printStackTrace();
%>
        <script>
            alert("에러 발생: <%= e.getMessage() %>");
            history.back();
        </script>
<%
    } finally {
        if(pstmt!=null) pstmt.close();
        if(conn!=null) conn.close();
    }
%>