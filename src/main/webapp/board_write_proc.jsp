<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%@ page import="com.oreilly.servlet.MultipartRequest" %>
<%@ page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy" %>
<%
    request.setCharacterEncoding("UTF-8");

    String saveFolder = "uploads"; 
    String realFolder = request.getServletContext().getRealPath(saveFolder);
    int maxSize = 10 * 1024 * 1024;
    String encType = "UTF-8";

    MultipartRequest multi = null;

    try {
        multi = new MultipartRequest(request, realFolder, maxSize, encType, new DefaultFileRenamePolicy());

        String userID = (String) session.getAttribute("userID");
        String subject = multi.getParameter("subject");
        String content = multi.getParameter("content");
        String fileName = multi.getFilesystemName("uploadFile");
        
        String refEstStr = multi.getParameter("ref_estimate_id");
        int refEstId = 0;
        if(refEstStr != null && !refEstStr.equals("")) {
            refEstId = Integer.parseInt(refEstStr);
        }

        PreparedStatement pstmt = null;
        String sql = "INSERT INTO BOARD (WRITER, SUBJECT, CONTENT, USER_FILE, REF_ESTIMATE_ID, REGDATE, READCOUNT) VALUES (?, ?, ?, ?, ?, now(), 0)";
        
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, userID);
        pstmt.setString(2, subject);
        pstmt.setString(3, content);
        pstmt.setString(4, fileName);
        
        if(refEstId > 0) {
            pstmt.setInt(5, refEstId);
        } else {
            pstmt.setNull(5, java.sql.Types.INTEGER);
        }

        pstmt.executeUpdate();
%>
        <script>
            alert("게시글이 등록되었습니다.");
            location.href = "board_list.jsp";
        </script>
<%
    } catch(Exception e) {
        e.printStackTrace();
%>
        <script>
            alert("등록 실패! (파일 용량 초과 또는 시스템 오류)\n<%= e.getMessage() %>");
            history.back();
        </script>
<%
    } finally {
        if(conn != null) conn.close();
    }
%>