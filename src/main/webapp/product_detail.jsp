<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp"%>
<%@ page import="dto.Product"%>
<%@ page import="dao.ProductRepository"%>

<%

String idStr = request.getParameter("id");
int pCode = 0;

if (idStr != null && !idStr.equals("")) {
	pCode = Integer.parseInt(idStr);
}

ProductRepository dao = ProductRepository.getInstance();
Product product = dao.getProductById(conn, pCode);

if (product == null) {
%>
<script>
	alert("존재하지 않는 상품입니다.");
	location.href = "main.jsp";
</script>
<%
return;
}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title><%=product.getP_name()%> - 상세정보</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body class="bg-light">

	<jsp:include page="menu.jsp" />

	<div class="container mt-5 mb-5">
		<div class="row justify-content-center">
			<div class="col-md-10">
				<div class="card shadow-sm border-0">
					<div class="row g-0">
						<div class="col-md-5 bg-white d-flex align-items-center justify-content-center p-4">
							<%
							if (product.getImg_file() != null) {
							%>
							<img src="uploads/<%=product.getImg_file()%>" class="img-fluid rounded" style="max-height: 400px;">
							<%
							} else {
							%>
							<div class="text-secondary p-5 border rounded">이미지 없음</div>
							<%
							}
							%>
						</div>

<div class="col-md-7">
    <div class="card-body p-5">
        <span class="badge bg-secondary mb-2"><%= product.getCategory().toUpperCase() %></span>
        
        <% 
            String socket = product.getSocket_type();
            if(socket != null && !socket.equals("")) { 
        %>
            <span class="badge bg-info text-dark mb-2 border"><%= socket %></span>
        <% } %>

        <h2 class="fw-bold mb-3"><%= product.getP_name() %></h2>
        
        <h3 class="text-primary fw-bold mb-4"><%= String.format("%,d", product.getPrice()) %>원</h3>
        
        <div class="p-3 bg-light rounded mb-4 text-secondary">
            <% 
                String desc = product.getDescription();
                if(desc == null) desc = "상세 설명이 없습니다.";
            %>
            <i class="bi bi-info-circle-fill me-1"></i> <strong>스펙 요약</strong><br>
            <%= desc %>
        </div>
        
        <p class="mb-4 small text-muted">
            * 제조사의 사정에 따라 스펙이 변경될 수 있습니다.<br>
        </p>

        <hr class="my-4">

        <div class="d-grid gap-2 d-md-flex">
            <button class="btn btn-primary btn-lg flex-grow-1" 
                    onclick="location.href='add_cart_proc.jsp?category=<%= product.getCategory() %>&pname=<%= product.getP_name() %>'">
                <i class="bi bi-cart-plus"></i> 견적함에 담기
            </button>
        </div>
    </div>
</div>
					</div>
				</div>

				<div class="text-center mt-4">
					<a href="estimate.jsp" class="btn btn-secondary">목록으로 돌아가기</a>
				</div>
			</div>
		</div>
	</div>

	<jsp:include page="footer.jsp" />
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>