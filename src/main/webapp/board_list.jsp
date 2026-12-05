<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp"%>
<%
String searchCol = request.getParameter("searchCol");
String searchWord = request.getParameter("searchWord");

String sql = "SELECT * FROM BOARD WHERE NOTICE = 'N' ORDER BY NUM DESC";

if (searchWord != null && !searchWord.isEmpty()) {
	if ("subject".equals(searchCol)) {
		sql = "SELECT * FROM BOARD WHERE NOTICE = 'N' AND SUBJECT LIKE '%" + searchWord + "%' ORDER BY NUM DESC";
	} else if ("writer".equals(searchCol)) {
		sql = "SELECT * FROM BOARD WHERE NOTICE = 'N' AND WRITER LIKE '%" + searchWord + "%' ORDER BY NUM DESC";
	}
}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>견적 게시판 - COMPUTY</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<style>
.board-table th {
	background-color: #f8f9fa;
	text-align: center;
}

.board-table td {
	vertical-align: middle;
}

.table-hover tbody tr:hover {
	background-color: #f1f3f5;
	cursor: pointer;
}

.notice-row {
	background-color: #fff5f5 !important;
	border-bottom: 2px solid #dee2e6;
}

.best-row {
	background-color: #fffbe6 !important;
	border-bottom: 1px solid #e9ecef;
}

.best-row:hover {
	background-color: #fff3cd !important;
}
</style>
</head>
<body class="bg-light">

	<jsp:include page="menu.jsp" />

	<div class="container mt-5">

		<div class="d-flex justify-content-between align-items-end mb-3">
			<div>
				<h3 class="fw-bold">
					<i class="bi bi-chat-square-text-fill text-primary"></i> 견적 게시판
				</h3>
				<p class="text-secondary mb-0">서로의 견적을 공유하고 조언을 구해보세요.</p>
			</div>
			<button type="button" class="btn btn-primary fw-bold" onclick="checkLogin()">
				<i class="bi bi-pencil-fill"></i> 글쓰기
			</button>
		</div>

		<div class="card shadow-sm border-0">
			<div class="card-body p-0">
				<table class="table table-hover mb-0 board-table">
					<thead class="border-bottom">
						<tr>
							<th style="width: 8%">번호</th>
							<th style="width: 10%">분류</th>
							<th>제목</th>
							<th style="width: 12%">작성자</th>
							<th style="width: 15%">작성일</th>
							<th style="width: 8%">조회</th>
							<th style="width: 8%">추천</th>
						</tr>
					</thead>
					<tbody>
						<%
						PreparedStatement pstmt = null;
						ResultSet rs = null;
						try {
							String sqlNotice = "SELECT * FROM BOARD WHERE NOTICE = 'Y' ORDER BY NUM DESC LIMIT 1";
							pstmt = conn.prepareStatement(sqlNotice);
							rs = pstmt.executeQuery();

							if (rs.next()) {
								int nNum = rs.getInt("NUM");
								String nSubject = rs.getString("SUBJECT");
								String nWriter = rs.getString("WRITER");
								String nDate = rs.getString("REGDATE").substring(0, 10);
								int nHit = rs.getInt("READCOUNT");
								int nLike = rs.getInt("LIKE_COUNT");
								int nDislike = rs.getInt("DISLIKE_COUNT");
								int nCommentCount = rs.getInt("COMMENT_COUNT");
						%>
						<tr class="notice-row fw-bold" onclick="location.href='board_view.jsp?num=<%=nNum%>'">
							<td class="text-center text-danger"><i class="bi bi-megaphone-fill"></i></td>
							<td class="text-center"><span class="badge bg-danger">공지</span></td>
							<td class="text-danger"><%=nSubject%> <%
 if (nCommentCount > 0) {
 %> <span class="text-danger small ms-1">[<%=nCommentCount%>]
							</span> <%
 }
 %></td>
							<td class="text-center"><%=nWriter%></td>
							<td class="text-center small"><%=nDate%></td>
							<td class="text-center"><%=nHit%></td>
							<td class="text-center"><%=(nLike - nDislike)%></td>
						</tr>
						<%
						}
						rs.close();
						pstmt.close();
						String sqlBest = "SELECT * FROM BOARD WHERE NOTICE = 'N' AND (LIKE_COUNT - DISLIKE_COUNT) > 0 ORDER BY (LIKE_COUNT - DISLIKE_COUNT) DESC, NUM DESC LIMIT 3";
						pstmt = conn.prepareStatement(sqlBest);
						rs = pstmt.executeQuery();

						while (rs.next()) {
						int bNum = rs.getInt("NUM");
						String bSubject = rs.getString("SUBJECT");
						String bWriter = rs.getString("WRITER");
						String bDate = rs.getString("REGDATE").substring(0, 10);
						int bHit = rs.getInt("READCOUNT");
						int bLike = rs.getInt("LIKE_COUNT");
						int bDislike = rs.getInt("DISLIKE_COUNT");
						int bRefEst = rs.getInt("REF_ESTIMATE_ID");
						int bCommentCount = rs.getInt("COMMENT_COUNT");
						String bFile = rs.getString("USER_FILE");

						String bBadge = "<span class='badge bg-secondary text-light'>잡담</span>";
						if (bRefEst > 0)
							bBadge = "<span class='badge bg-success'>견적</span>";
						%>
						<tr class="best-row fw-bold" onclick="location.href='board_view.jsp?num=<%=bNum%>'">
							<td class="text-center text-danger" style="font-size: 1.2rem;"><i class="bi bi-fire"></i></td>
							<td class="text-center"><span class="badge bg-warning text-dark">BEST</span></td>
							<td><%=bSubject%>
								<%
								if (bCommentCount > 0) {
								%> <span class="text-danger small ms-1">[<%=bCommentCount%>]
							</span> <%
 }
 %> <%
 if (bFile != null) {
 %> <i class="bi bi-image text-secondary ms-1"></i> <%
 }
 %></td>
							<td class="text-center"><%=bWriter%></td>
							<td class="text-center small"><%=bDate%></td>
							<td class="text-center"><%=bHit%></td>
							<td class="text-center text-primary">+<%=(bLike - bDislike)%></td>
						</tr>
						<%
						}
						rs.close();
						pstmt.close();
						pstmt = conn.prepareStatement(sql);
						rs = pstmt.executeQuery();
						if (!rs.isBeforeFirst()) {
						%>
						<tr>
							<td colspan="7" class="text-center py-5 text-secondary">등록된 게시글이 없습니다. 첫 번째 글을 작성해보세요!</td>
						</tr>
						<%
						}

						while (rs.next()) {
						int num = rs.getInt("NUM");
						String subject = rs.getString("SUBJECT");
						String writer = rs.getString("WRITER");
						String regdate = rs.getString("REGDATE").substring(0, 10);
						int hit = rs.getInt("READCOUNT");
						int refEst = rs.getInt("REF_ESTIMATE_ID");
						int like = rs.getInt("LIKE_COUNT");
						int dislike = rs.getInt("DISLIKE_COUNT");
						int netVote = like - dislike;

						String categoryBadge = "<span class='badge bg-secondary text-light'>잡담</span>";
						if (refEst > 0) {
							categoryBadge = "<span class='badge bg-success'>견적공유</span>";
						}
						%>
						<tr onclick="location.href='board_view.jsp?num=<%=num%>'">
							<td class="text-center"><%=num%></td>
							<td class="text-center"><%=categoryBadge%></td>
							<td class="fw-bold"><%=subject%> <%
 int commentCount = rs.getInt("COMMENT_COUNT");
 if (commentCount > 0) {
 %> <span class="text-danger small ms-1">[<%=commentCount%>]
							</span> <%
 }
 %> <%
 if (rs.getString("USER_FILE") != null) {
 %> <i class="bi bi-image text-secondary ms-1"></i> <%
 }
 %></td>
							<td class="text-center"><%=writer%></td>
							<td class="text-center small text-secondary"><%=regdate%></td>
							<td class="text-center text-muted"><%=hit%></td>

							<td class="text-center fw-bold">
								<%
								if (netVote > 0) {
								%> <span class="text-primary">+<%=netVote%></span> <%
 } else if (netVote < 0) {
 %> <span class="text-danger"><%=netVote%></span> <%
 } else {
 %> <span class="text-muted fw-normal">0</span> <%
 }
 %>
							</td>
						</tr>
						<%
						}
						} catch (Exception e) {
						e.printStackTrace();
						} finally {
						if (rs != null)
						rs.close();
						if (pstmt != null)
						pstmt.close();
						}
						%>
					</tbody>
				</table>
			</div>
		</div>

		<div class="row justify-content-center mt-4 mb-5">
			<div class="col-md-6">
				<form action="board_list.jsp" method="get" class="input-group">
					<select name="searchCol" class="form-select" style="max-width: 100px;">
						<option value="subject">제목</option>
						<option value="writer">작성자</option>
					</select> <input type="text" name="searchWord" class="form-control" placeholder="검색어를 입력하세요">
					<button class="btn btn-secondary" type="submit">검색</button>
				</form>
			</div>
		</div>

	</div>

	<jsp:include page="footer.jsp" />
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<script>
        function checkLogin() {
            var userID = "<%=session.getAttribute("userID")%>";
			if (userID === "null" || userID === "") {
				if (confirm("로그인이 필요한 서비스입니다.\n로그인 페이지로 이동하시겠습니까?")) {
					location.href = "login.jsp";
				}
			} else {
				location.href = "board_write.jsp";
			}
		}
	</script>
</body>
</html>