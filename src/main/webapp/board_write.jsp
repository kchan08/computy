<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    String userID = (String) session.getAttribute("userID");
    if (userID == null) {
        out.println("<script>alert('로그인이 필요합니다.'); location.href='login.jsp';</script>");
        return;
    }
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>글쓰기 - COMPUTY</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<style>
    .estimate-card:hover { border-color: #0d6efd; background-color: #f8f9fa; cursor: pointer; }
</style>
<script>
    function selectEstimate(eid, title, price) {
        document.getElementById("ref_estimate_id").value = eid;
        
        const displayBox = document.getElementById("selected-estimate-box");
        displayBox.innerHTML = `
            <div class="alert alert-success d-flex justify-content-between align-items-center mb-0">
                <div>
                    <span class="badge bg-primary me-2">첨부됨</span>
                    <strong>\${title}</strong>
                    <span class="text-muted ms-2">(\${price}원)</span>
                </div>
                <button type="button" class="btn-close" onclick="removeEstimate()"></button>
            </div>
        `;
        
        const modalEl = document.getElementById('estimateModal');
        const modal = bootstrap.Modal.getInstance(modalEl);
        modal.hide();
    }

    function removeEstimate() {
        document.getElementById("ref_estimate_id").value = "0";
        document.getElementById("selected-estimate-box").innerHTML = 
            '<div class="text-secondary small">첨부된 견적이 없습니다.</div>';
    }
</script>
</head>
<body class="bg-light">

    <jsp:include page="menu.jsp" />

    <div class="container mt-5 mb-5" style="max-width: 800px;">
        <div class="card shadow-sm border-0">
            <div class="card-header bg-white py-3">
                <h4 class="mb-0 fw-bold"><i class="bi bi-pencil-square"></i> 게시글 작성</h4>
            </div>
            <div class="card-body p-4">
                
                <form action="board_write_proc.jsp" method="post" enctype="multipart/form-data">
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold">제목</label>
                        <input type="text" name="subject" class="form-control" placeholder="제목을 입력하세요" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold">내 견적 첨부 <span class="badge bg-secondary">선택</span></label>
                        <div class="card bg-light border-0">
                            <div class="card-body">
                                <div id="selected-estimate-box" class="mb-2">
                                    <div class="text-secondary small">첨부된 견적이 없습니다.</div>
                                </div>
                                
                                <button type="button" class="btn btn-outline-primary btn-sm" data-bs-toggle="modal" data-bs-target="#estimateModal">
                                    <i class="bi bi-plus-lg"></i> 견적 불러오기
                                </button>
                            </div>
                        </div>
                        <input type="hidden" name="ref_estimate_id" id="ref_estimate_id" value="0">
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold">내용</label>
                        <textarea name="content" class="form-control" rows="10" placeholder="내용을 입력하세요" required></textarea>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-bold">인증샷 첨부</label>
                        <input type="file" name="uploadFile" class="form-control">
                        <div class="form-text">완성된 PC 사진이나 부품 사진을 올려주세요.</div>
                    </div>

                    <hr>

                    <div class="d-flex justify-content-end gap-2">
                        <a href="board_list.jsp" class="btn btn-light">취소</a>
                        <button type="submit" class="btn btn-primary fw-bold px-4">등록하기</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="modal fade" id="estimateModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">내 견적함 (호환성 검사 완료된 항목만)</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body bg-light" style="max-height: 500px; overflow-y: auto;">
                    <%
                        PreparedStatement pstmt = null;
                        ResultSet rs = null;
                        try {
                            String sql = "SELECT * FROM ESTIMATE WHERE MEMBER_ID = ? AND COMPATIBLE_YN = 'Y' ORDER BY E_ID DESC";
                            pstmt = conn.prepareStatement(sql);
                            pstmt.setString(1, userID);
                            rs = pstmt.executeQuery();
                            
                            if (!rs.isBeforeFirst()) {
                                out.println("<div class='text-center py-4 text-muted'>공유할 수 있는 견적이 없습니다.<br>(호환성 검사를 통과해야 합니다)</div>");
                            }

                            while(rs.next()) {
                                int eid = rs.getInt("E_ID");
                                String title = rs.getString("TITLE");
                                int total = rs.getInt("TOTAL_PRICE");
                                String date = rs.getString("REGDATE").substring(0, 10);
                                String cpu = rs.getString("CPU_NAME");
                                String vga = rs.getString("VGA_NAME");
                    %>
                    <div class="card mb-2 estimate-card" onclick="selectEstimate('<%= eid %>', '<%= title %>', '<%= String.format("%,d", total) %>')">
                        <div class="card-body py-2">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="fw-bold mb-1"><%= title %></h6>
                                    <small class="text-muted"><%= cpu %> / <%= vga %></small>
                                </div>
                                <div class="text-end">
                                    <span class="text-danger fw-bold"><%= String.format("%,d", total) %>원</span><br>
                                    <small class="text-secondary"><%= date %></small>
                                </div>
                            </div>
                        </div>
                    </div>
                    <%
                            }
                        } catch(Exception e) { e.printStackTrace(); } 
                        finally { if(rs!=null) rs.close(); if(pstmt!=null) pstmt.close(); }
                    %>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>