<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp"%>
<%
String numStr = request.getParameter("num");
if (numStr == null) {
	response.sendRedirect("board_list.jsp");
	return;
}
int num = Integer.parseInt(numStr);

String userID = (String) session.getAttribute("userID");

PreparedStatement pstmt = null;
ResultSet rs = null;

String subject = "", writer = "", content = "", regdate = "", userFile = "";
int hit = 0, refEstId = 0, likeCount = 0, dislikeCount = 0;

try {
	String sqlHit = "UPDATE BOARD SET READCOUNT = READCOUNT + 1 WHERE NUM = ?";
	pstmt = conn.prepareStatement(sqlHit);
	pstmt.setInt(1, num);
	pstmt.executeUpdate();
	pstmt.close();

	String sql = "SELECT * FROM BOARD WHERE NUM = ?";
	pstmt = conn.prepareStatement(sql);
	pstmt.setInt(1, num);
	rs = pstmt.executeQuery();

	if (rs.next()) {
		subject = rs.getString("SUBJECT");
		writer = rs.getString("WRITER");
		content = rs.getString("CONTENT");
		regdate = rs.getString("REGDATE").substring(0, 16);
		hit = rs.getInt("READCOUNT");
		userFile = rs.getString("USER_FILE");
		refEstId = rs.getInt("REF_ESTIMATE_ID");

		likeCount = rs.getInt("LIKE_COUNT");
		dislikeCount = rs.getInt("DISLIKE_COUNT");
	} else {
		out.println("<script>alert('없는 게시글입니다.'); location.href='board_list.jsp';</script>");
		return;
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
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title><%=subject%> - COMPUTY</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<style>
.vote-btn {
	min-width: 80px;
	transition: 0.2s;
}

.vote-btn:hover {
	transform: scale(1.1);
}
</style>
<script>
    function deletePost() {
        if(confirm("정말 이 게시글을 삭제하시겠습니까?")) {
            location.href = "board_delete.jsp?num=<%=num%>";
        }
    }

    function vote(type) {
        fetch('board_vote.jsp?num=<%=num%>&type=' + type)
        .then(res => res.json())
        .then(data => {
            if(data.result === 'NOLOGIN') {
                alert('로그인이 필요합니다.');
                location.href = 'login.jsp';
            } else if(data.result === 'ERROR') {
                alert('오류가 발생했습니다.');
            } else {
                document.getElementById('like-cnt').innerText = data.like;
                document.getElementById('dislike-cnt').innerText = data.dislike;
            }
        })
        .catch(err => {
            console.error(err);
            alert("시스템 통신 오류");
        });
    }
</script>
</head>
<body class="bg-light">

	<jsp:include page="menu.jsp" />

	<div class="container mt-5 mb-5" style="max-width: 900px;">

		<div class="border-bottom pb-3 mb-4">
			<h4 class="fw-bold mb-3"><%=subject%></h4>
			<div class="d-flex justify-content-between text-secondary small">
				<div>
					<span class="me-3"><i class="bi bi-person"></i> <%=writer%></span> <span class="me-3"><i class="bi bi-clock"></i> <%=regdate%></span>
				</div>
				<div>
					<span><i class="bi bi-eye"></i> <%=hit%></span>
				</div>
			</div>
		</div>

		<div class="mb-5" style="min-height: 200px; white-space: pre-line;">
			<%
			if (userFile != null) {
			%>
			<div class="mb-4">
				<img src="uploads/<%=userFile%>" class="img-fluid rounded shadow-sm" style="max-width: 100%;">
			</div>
			<%
			}
			%>
			<%=content%>
		</div>

		<div class="text-center mb-5">
			<button class="btn btn-outline-primary rounded-pill vote-btn me-3 px-4 py-2" onclick="vote('good')">
				<i class="bi bi-hand-thumbs-up-fill"></i> 추천 <span id="like-cnt" class="fw-bold ms-1"><%=likeCount%></span>
			</button>
			<button class="btn btn-outline-secondary rounded-pill vote-btn px-4 py-2" onclick="vote('bad')">
				<i class="bi bi-hand-thumbs-down-fill"></i> 비추천 <span id="dislike-cnt" class="fw-bold ms-1"><%=dislikeCount%></span>
			</button>
		</div>

		<%
		if (refEstId > 0) {
			PreparedStatement pstmtEst = null;
			ResultSet rsEst = null;
			try {
				String sqlEst = "SELECT * FROM ESTIMATE WHERE E_ID = ?";
				pstmtEst = conn.prepareStatement(sqlEst);
				pstmtEst.setInt(1, refEstId);
				rsEst = pstmtEst.executeQuery();

				if (rsEst.next()) {
			String eTitle = rsEst.getString("TITLE");
			int total = rsEst.getInt("TOTAL_PRICE");

			String[] parts = { rsEst.getString("CPU_NAME"), rsEst.getString("MB_NAME"), rsEst.getString("RAM_NAME"),
					rsEst.getString("VGA_NAME"), rsEst.getString("SSD_NAME"), rsEst.getString("HDD_NAME"),
					rsEst.getString("POWER_NAME") };
			String[] labels = { "CPU", "메인보드", "RAM", "VGA", "SSD", "HDD", "파워" };
		%>
		<div class="card border-primary mb-5">
			<div class="card-header bg-primary text-white fw-bold">
				<i class="bi bi-pc-display"></i> 첨부된 견적서:
				<%=eTitle%>
			</div>
			<div class="card-body">
				<div class="row small">
					<%
					for (int i = 0; i < parts.length; i++) {
						if (parts[i] != null && !parts[i].equals("-")) {
							int pPrice = getProductPrice(conn, parts[i]);
					%>
					<div class="col-md-6 mb-2">
						<div class="d-flex justify-content-between border-bottom pb-1">
							<div>
								<span class="fw-bold text-secondary me-2" style="width: 60px; display: inline-block;"><%=labels[i]%></span>
								<%=parts[i]%>
							</div>
							<span class="text-muted"><%=String.format("%,d", pPrice)%>원</span>
						</div>
					</div>
					<%
					}
					}
					%>
				</div>
				<hr>
				<div class="d-flex justify-content-between align-items-center">
					<h5 class="fw-bold text-danger mb-0">
						총 견적가:
						<%=String.format("%,d", total)%>원
					</h5>
					<button class="btn btn-primary fw-bold" onclick="if(confirm('이 견적을 내 보관함으로 가져오시겠습니까?')) location.href='estimate_import.jsp?eid=<%=refEstId%>'">
						<i class="bi bi-box-arrow-in-down"></i> 내 견적함에 담기
					</button>
				</div>
			</div>
		</div>
		<%
		}
		} catch (Exception e) {
		e.printStackTrace();
		} finally {
		if (rsEst != null)
		rsEst.close();
		if (pstmtEst != null)
		pstmtEst.close();
		}
		}
		%>

		<div class="mt-5">
			<h5 class="fw-bold border-bottom pb-2 mb-3">
				<i class="bi bi-chat-dots"></i> 댓글
			</h5>

			<ul class="list-group list-group-flush mb-4">
				<%
				PreparedStatement pstmtC = null;
				ResultSet rsC = null;
				try {
					String sqlC = "SELECT * FROM BOARD_COMMENT WHERE BOARD_NUM = ? ORDER BY C_ID ASC";
					pstmtC = conn.prepareStatement(sqlC);
					pstmtC.setInt(1, num);
					rsC = pstmtC.executeQuery();

					while (rsC.next()) {
						int cId = rsC.getInt("C_ID");
						String cWriter = rsC.getString("WRITER");
						String cContent = rsC.getString("CONTENT");
						String cDate = rsC.getString("REGDATE").substring(0, 16);
				%>
				<li class="list-group-item px-3 py-3 bg-white border-0 border-bottom">
					<div class="d-flex justify-content-between align-items-center mb-1">
						<div>
							<span class="fw-bold me-2"><%=cWriter%></span> <small class="text-secondary"><%=cDate%></small>
						</div>
						<%
						if (userID != null && userID.equals(cWriter)) {
						%>
						<a href="comment_delete.jsp?c_id=<%=cId%>&board_num=<%=num%>" class="btn-close btn-sm" onclick="return confirm('삭제하시겠습니까?')" aria-label="Delete"></a>
						<%
						}
						%>
					</div>
					<div class="text-break"><%=cContent%></div>
				</li>
				<%
				}
				} catch (Exception e) {
				e.printStackTrace();
				} finally {
				if (rsC != null)
				rsC.close();
				if (pstmtC != null)
				pstmtC.close();
				}
				%>
			</ul>

			<div class="card bg-light border-0">
				<div class="card-body">
					<form action="comment_proc.jsp" method="post">
						<input type="hidden" name="board_num" value="<%=num%>">
						<div class="d-flex gap-2">
							<textarea name="content" class="form-control" rows="2" placeholder="<%=(userID == null) ? "로그인 후 작성 가능합니다." : "댓글을 입력하세요."%>"
								<%=(userID == null) ? "disabled" : ""%> required></textarea>
							<button type="submit" class="btn btn-secondary" <%=(userID == null) ? "disabled" : ""%>>등록</button>
						</div>
					</form>
				</div>
			</div>
		</div>

		<div class="d-flex justify-content-between border-top pt-4">
			<a href="board_list.jsp" class="btn btn-secondary">목록으로</a>
			<div>
				<%
				if (userID != null && userID.equals(writer)) {
				%>
				<a href="board_update.jsp?num=<%=num%>" class="btn btn-outline-primary">수정</a>
				<button class="btn btn-outline-danger" onclick="deletePost()">삭제</button>
				<%
				}
				%>
			</div>
		</div>

	</div>

	<jsp:include page="footer.jsp" />
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%!public int getProductPrice(Connection conn, String pName) {
		if (pName == null || pName.equals("-") || pName.equals(""))
			return 0;
		int price = 0;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		try {
			String sql = "SELECT PRICE FROM PRODUCT WHERE P_NAME = ?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, pName);
			rs = pstmt.executeQuery();
			if (rs.next())
				price = rs.getInt(1);
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				if (rs != null)
					rs.close();
				if (pstmt != null)
					pstmt.close();
			} catch (Exception e) {
			}
		}
		return price;
	}%>
<%
if (conn != null)
	conn.close();
%>