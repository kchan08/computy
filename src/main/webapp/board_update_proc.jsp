<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%@ page import="com.oreilly.servlet.MultipartRequest" %>
<%@ page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy" %>
<%@ page import="java.io.File" %>
<%
    request.setCharacterEncoding("UTF-8");

    String saveFolder = "uploads";
    String realFolder = request.getServletContext().getRealPath(saveFolder);
    int maxSize = 10 * 1024 * 1024;
    String encType = "UTF-8";

    MultipartRequest multi = null;

    try {
        multi = new MultipartRequest(request, realFolder, maxSize, encType, new DefaultFileRenamePolicy());

        String num = multi.getParameter("num");
        String subject = multi.getParameter("subject");
        String content = multi.getParameter("content");
        
        String newFile = multi.getFilesystemName("uploadFile");
        String oldFile = multi.getParameter("oldFile");
        String finalFile = oldFile;

        if (newFile != null) {
            finalFile = newFile;
            
            if (oldFile != null) {
                File delFile = new File(realFolder + "/" + oldFile);
                if(delFile.exists()) delFile.delete();
            }
        }

        PreparedStatement pstmt = null;
        String sql = "UPDATE BOARD SET SUBJECT=?, CONTENT=?, USER_FILE=? WHERE NUM=?";
        
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, subject);
        pstmt.setString(2, content);
        pstmt.setString(3, finalFile);
        pstmt.setString(4, num);

        pstmt.executeUpdate();

%>
        <script>
            alert("게시글이 수정되었습니다.");
            location.href = "board_view.jsp?num=<%= num %>";
        </script>
<%
    } catch(Exception e) {
        e.printStackTrace();
%>
        <script>
            alert("수정 실패! <%= e.getMessage() %>");
            history.back();
        </script>
<%
    } finally {
        if(conn != null) conn.close();
    }
%>