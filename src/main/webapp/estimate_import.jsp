<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    String userID = (String) session.getAttribute("userID");
    if(userID == null) {
        out.println("<script>alert('로그인이 필요합니다.'); location.href='login.jsp';</script>");
        return;
    }

    String eid = request.getParameter("eid");
    
    PreparedStatement pstmt = null;
    try {
        String sql = "INSERT INTO ESTIMATE "
                   + "(MEMBER_ID, TITLE, CPU_NAME, MB_NAME, RAM_NAME, VGA_NAME, SSD_NAME, HDD_NAME, POWER_NAME, TOTAL_PRICE, COMPATIBLE_YN, REGDATE) "
                   + "SELECT ?, CONCAT('[스크랩] ', TITLE), CPU_NAME, MB_NAME, RAM_NAME, VGA_NAME, SSD_NAME, HDD_NAME, POWER_NAME, TOTAL_PRICE, COMPATIBLE_YN, now() "
                   + "FROM ESTIMATE WHERE E_ID = ?";
                   
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, userID); 
        pstmt.setString(2, eid);    
        
        int result = pstmt.executeUpdate();
        
        if(result > 0) {
%>
            <script>
                if(confirm("내 견적함에 저장되었습니다!\n마이페이지에서 확인하시겠습니까?")) {
                    location.href = "mypage.jsp";
                } else {
                    history.back();
                }
            </script>
<%
        }
    } catch(Exception e) {
        e.printStackTrace();
%>
        <script>alert("담기 실패! (오류: <%= e.getMessage() %>)"); history.back();</script>
<%
    } finally {
        if(pstmt!=null) pstmt.close();
        if(conn!=null) conn.close();
    }
%>