<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    String userID = (String) session.getAttribute("userID");
    if (userID == null) {
        out.println("<script>alert('로그인이 필요합니다.'); location.href='login.jsp';</script>");
        return;
    }

    String num = request.getParameter("num");
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    
    String subject = "", content = "", userFile = "";
    int refEstId = 0;

    try {
        String sql = "SELECT * FROM BOARD WHERE NUM = ? AND WRITER = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, num);
        pstmt.setString(2, userID);
        rs = pstmt.executeQuery();

        if (rs.next()) {
            subject = rs.getString("SUBJECT");
            content = rs.getString("CONTENT");
            userFile = rs.getString("USER_FILE");
            refEstId = rs.getInt("REF_ESTIMATE_ID");
        } else {
            out.println("<script>alert('권한이 없거나 없는 게시글입니다.'); history.back();</script>");
            return;
        }
    } catch (Exception e) { e.printStackTrace(); } 
    finally { if(rs!=null) rs.close(); if(pstmt!=null) pstmt.close(); }
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>글 수정 - COMPUTY</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body class="bg-light">

    <jsp:include page="menu.jsp" />

    <div class="container mt-5 mb-5" style="max-width: 800px;">
        <div class="card shadow-sm border-0">
            <div class="card-header bg-white py-3">
                <h4 class="mb-0 fw-bold"><i class="bi bi-pencil-square"></i> 게시글 수정</h4>
            </div>
            <div class="card-body p-4">
                
                <form action="board_update_proc.jsp" method="post" enctype="multipart/form-data">
                    <input type="hidden" name="num" value="<%= num %>">
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold">제목</label>
                        <input type="text" name="subject" class="form-control" value="<%= subject %>" required>
                    </div>

                    <% if(refEstId > 0) { %>
                        <div class="alert alert-primary py-2 mb-3 small">
                            <i class="bi bi-info-circle"></i> 첨부된 견적은 수정할 수 없습니다. (삭제만 가능)
                        </div>
                    <% } %>

                    <div class="mb-3">
                        <label class="form-label fw-bold">내용</label>
                        <textarea name="content" class="form-control" rows="10" required><%= content %></textarea>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold">이미지 수정</label>
                        <% if(userFile != null) { %>
                            <div class="mb-2 p-2 border rounded bg-light text-secondary small">
                                현재 파일: <strong><%= userFile %></strong><br>
                                (새 파일을 선택하면 기존 파일은 삭제됩니다.)
                            </div>
                            <input type="hidden" name="oldFile" value="<%= userFile %>">
                        <% } %>
                        <input type="file" name="uploadFile" class="form-control">
                    </div>

                    <hr>

                    <div class="d-flex justify-content-end gap-2">
                        <button type="button" class="btn btn-light" onclick="history.back()">취소</button>
                        <button type="submit" class="btn btn-primary fw-bold px-4">수정 완료</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <jsp:include page="footer.jsp" />
</body>
</html>