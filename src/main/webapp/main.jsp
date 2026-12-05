<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>COMPUTY - 컴퓨터 견적의 모든 것</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<style>
.sidebar-menu .list-group-item {
	border: none;
	padding: 12px 20px;
	font-weight: 500;
	transition: all 0.2s;
}

.sidebar-menu .list-group-item:hover {
	background-color: #0d6efd;
	color: white;
	padding-left: 25px;
}

.search-input {
	border-radius: 20px 0 0 20px;
	border: 1px solid #ced4da;
}

.search-btn {
	border-radius: 0 20px 20px 0;
	padding-left: 20px;
	padding-right: 20px;
}

.main-banner {
	background: linear-gradient(45deg, #343a40, #495057);
	border-radius: 10px;
	padding: 40px;
	margin-bottom: 30px;
}
</style>
</head>
<body>

	<jsp:include page="menu.jsp" />

	<div class="container mt-4">
		<div class="row">

			<div class="col-md-2 d-none d-md-block">
				<div class="list-group sidebar-menu shadow-sm">
					<div class="list-group-item bg-dark text-white fw-bold border-bottom">
						<i class="bi bi-list"></i> 전체 카테고리
					</div>
					<a href="estimate.jsp?category=cpu" class="list-group-item list-group-item-action">CPU</a> <a href="estimate.jsp?category=mb"
						class="list-group-item list-group-item-action">메인보드</a> <a href="estimate.jsp?category=ram" class="list-group-item list-group-item-action">RAM (메모리)</a> <a
						href="estimate.jsp?category=vga" class="list-group-item list-group-item-action">그래픽카드</a> <a href="estimate.jsp?category=ssd"
						class="list-group-item list-group-item-action">SSD</a> <a href="estimate.jsp?category=hdd" class="list-group-item list-group-item-action">HDD</a> <a
						href="estimate.jsp?category=power" class="list-group-item list-group-item-action">파워서플라이</a>
				</div>

				<div class="card mt-3 border-0 bg-primary text-white text-center p-3">
					<small>조립이 어렵다면?</small>
					<div class="fw-bold">프리미엄 조립 서비스</div>
				</div>
			</div>

			<div class="col-md-10">

				<div class="main-banner text-white d-flex justify-content-between align-items-center">
					<div>
						<h2 class="fw-bold">조립 PC 견적 만들기</h2>
						<p class="mb-4 text-white-50">
							RTX 50 시리즈 출시! <br>최고의 게이밍 셋업을 만들어보세요.
						</p>
						<a href="estimate.jsp" class="btn btn-primary btn-lg">지금 바로 견적내기</a>
					</div>
					<div class="d-none d-lg-block">
						<i class="bi bi-cpu" style="font-size: 5rem; opacity: 0.5;"></i>
					</div>
				</div>

				<h4 class="fw-bold mb-3">
					<i class="bi bi-trophy text-warning"></i> MD 추천 견적
				</h4>
				<div class="row g-3 mb-5">
					<div class="col-md-4">
						<div class="card h-100 shadow-sm border-0">
							<div class="card-body">
								<span class="badge bg-danger mb-2">BEST</span>
								<h5 class="card-title fw-bold">120만원대 게이밍</h5>
								<p class="card-text small text-secondary">라이젠5 7500F + RTX5060 조합</p>
								<hr>
								<div class="d-flex justify-content-between align-items-center fw-bold">
									<span class="fs-5 text-danger">1,280,000원</span> <a href="estimate_view.jsp?eid=1" class="btn btn-sm btn-outline-primary px-4">구성 보기</a>
								</div>
							</div>
						</div>
					</div>
					<div class="col-md-4">
						<div class="card h-100 shadow-sm border-0">
							<div class="card-body">
								<span class="badge bg-success mb-2">가성비</span>
								<h5 class="card-title fw-bold">사무/인강용 추천</h5>
								<p class="card-text small text-secondary">라이젠 5500GT + 16GB 조합</p>
								<hr>
								<div class="d-flex justify-content-between align-items-center fw-bold">
									<span class="fs-5 text-danger">645,000원</span> <a href="estimate_view.jsp?eid=2" class="btn btn-sm btn-outline-primary px-4">구성 보기</a>
								</div>
							</div>
						</div>
					</div>
					<div class="col-md-4">
						<div class="card h-100 shadow-sm border-0">
							<div class="card-body">
								<span class="badge bg-primary mb-2">하이엔드</span>
								<h5 class="card-title fw-bold">4K 풀옵션 최강자</h5>
								<p class="card-text small text-secondary">라이젠 9800X3D + RTX5090 조합</p>
								<hr>
								<div class="d-flex justify-content-between align-items-center fw-bold">
									<span class="fs-5 text-danger">7,350,000원</span> <a href="estimate_view.jsp?eid=3" class="btn btn-sm btn-outline-primary px-4">구성 보기</a>
								</div>
							</div>
						</div>
					</div>
				</div>

				<div class="row mt-5">
					<div class="col-12">
						<div class="d-flex justify-content-between align-items-center mb-3">
							<h4 class="fw-bold m-0">
								<i class="bi bi-fire text-danger"></i> 실시간 인기 견적글
							</h4>
							<a href="board_list.jsp" class="text-decoration-none small">더보기 +</a>
						</div>

						<div class="card shadow-sm border-0">
							<div class="card-body p-0">
								<table class="table table-hover text-center mb-0 align-middle">
									<thead class="table-light">
										<tr>
											<th style="width: 10%">분류</th>
											<th>제목</th>
											<th style="width: 15%">작성자</th>
											<th style="width: 10%">추천</th>
											<th style="width: 10%">조회</th>
										</tr>
									</thead>
									<tbody>
										<%
										PreparedStatement pstmtMain = null;
										ResultSet rsMain = null;
										try {
											// 인기글 5개 가져오기 (순 추천수 높은 순)
											String sqlMain = "SELECT * FROM BOARD WHERE (LIKE_COUNT - DISLIKE_COUNT) > 0 ORDER BY (LIKE_COUNT - DISLIKE_COUNT) DESC, READCOUNT DESC LIMIT 3";
											pstmtMain = conn.prepareStatement(sqlMain);
											rsMain = pstmtMain.executeQuery();

											// 데이터가 없을 때
											if (!rsMain.isBeforeFirst()) {
										%>
										<tr>
											<td colspan="5" class="py-4 text-muted">아직 인기글이 없습니다.</td>
										</tr>
										<%
										}

										while (rsMain.next()) {
										int bNum = rsMain.getInt("NUM");
										String bSubject = rsMain.getString("SUBJECT");
										String bWriter = rsMain.getString("WRITER");
										int bHit = rsMain.getInt("READCOUNT");
										int bRefEst = rsMain.getInt("REF_ESTIMATE_ID");
										int bNetVote = rsMain.getInt("LIKE_COUNT") - rsMain.getInt("DISLIKE_COUNT");

										// 뱃지 설정
										String bBadge = "<span class='badge bg-secondary text-light'>잡담</span>";
										if (bRefEst > 0) {
											bBadge = "<span class='badge bg-success'>견적</span>";
										}
										%>
										<tr onclick="location.href='board_view.jsp?num=<%=bNum%>'" style="cursor: pointer;">
											<td><%=bBadge%></td>
											<td class="text-start fw-bold"><%=bSubject%> <%
 int bCommentCount = rsMain.getInt("COMMENT_COUNT");
 if (bCommentCount > 0) {
 %> <span class="text-danger small ms-1">[<%=bCommentCount%>]
											</span> <%
 }
 %> <%
 if (rsMain.getString("USER_FILE") != null) {
 %> <i class="bi bi-image text-secondary ms-1"></i> <%
 }
 %></td>
											<td><%=bWriter%></td>
											<td class="text-danger fw-bold">+<%=bNetVote%></td>
											<td class="text-muted"><%=bHit%></td>
										</tr>
										<%
										}
										} catch (Exception e) {
										e.printStackTrace();
										} finally {
										if (rsMain != null)
										rsMain.close();
										if (pstmtMain != null)
										pstmtMain.close();
										// conn은 닫지 않음 (다른 곳에서 쓸 수 있으니)
										}
										%>
									</tbody>
								</table>
							</div>
						</div>
					</div>
				</div>
			</div>

		</div>
	</div>
	</div>
	<jsp:include page="footer.jsp" />

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>