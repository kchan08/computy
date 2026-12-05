<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    String keyword = request.getParameter("keyword");
    if(keyword == null) keyword = "";
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>'<%= keyword %>' 검색 결과 - COMPUTY</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body class="bg-light">
    <jsp:include page="menu.jsp" />

    <div class="container mt-5">
        <h4 class="fw-bold mb-4">
            <i class="bi bi-search"></i> '<%= keyword %>' 검색 결과
        </h4>

        <div class="row g-4">
            <%
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                try {
                    String sql = "SELECT * FROM PRODUCT WHERE P_NAME LIKE ? ORDER BY PRICE ASC";
                    pstmt = conn.prepareStatement(sql);
                    pstmt.setString(1, "%" + keyword + "%");
                    rs = pstmt.executeQuery();

                    if (!rs.isBeforeFirst()) {
            %>
                        <div class="col-12 text-center py-5">
                            <i class="bi bi-emoji-frown display-1 text-secondary"></i>
                            <p class="mt-3 text-secondary">검색 결과가 없습니다.</p>
                        </div>
            <%
                    }

                    while(rs.next()) {
                        int pCode = rs.getInt("p_code");
                        String pName = rs.getString("p_name");
                        int price = rs.getInt("price");
                        String img = rs.getString("img_file");
                        String cat = rs.getString("category");
                        String desc = rs.getString("description");
                        if(desc == null) desc = "";
            %>
            <div class="col-md-6 col-lg-4">
                <div class="card h-100 shadow-sm border-0" onclick="location.href='product_detail.jsp?id=<%= pCode %>'" style="cursor: pointer;">
                    <div class="row g-0 h-100 align-items-center">
                        <div class="col-4 text-center p-2">
                            <% if(img != null) { %>
                                <img src="uploads/<%= img %>" class="img-fluid rounded">
                            <% } else { %>
                                <div class="bg-light rounded py-4 text-muted small">No Image</div>
                            <% } %>
                        </div>
                        <div class="col-8">
                            <div class="card-body py-2 pe-3">
                                <span class="badge bg-secondary mb-1"><%= cat.toUpperCase() %></span>
                                <h6 class="card-title fw-bold text-truncate"><%= pName %></h6>
                                <p class="card-text text-danger fw-bold mb-1"><%= String.format("%,d", price) %>원</p>
                                <small class="text-muted d-block text-truncate"><%= desc %></small>
                            </div>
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

    <jsp:include page="footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>