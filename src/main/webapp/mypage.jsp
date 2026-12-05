<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp"%>

<%
String userID = (String) session.getAttribute("userID");
String userName = (String) session.getAttribute("userName");

if (userID == null) {
%>
<script>
        alert("로그인이 필요한 서비스입니다.");
        location.href = "login.jsp";
    </script>
<%
return;
}

int myCount = 0;
PreparedStatement pstmtCount = null;
ResultSet rsCount = null;
try {
String sqlCount = "SELECT count(*) FROM ESTIMATE WHERE MEMBER_ID = ?";
pstmtCount = conn.prepareStatement(sqlCount);
pstmtCount.setString(1, userID);
rsCount = pstmtCount.executeQuery();
if (rsCount.next()) {
	myCount = rsCount.getInt(1);
}
} catch (Exception e) {
e.printStackTrace();
} finally {
if (rsCount != null)
	rsCount.close();
if (pstmtCount != null)
	pstmtCount.close();
}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>마이페이지 - COMPUTY</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<style>
.profile-card {
	border-top: 4px solid #0d6efd;
}

.profile-img {
	width: 100px;
	height: 100px;
	background-color: #e9ecef;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 3rem;
	color: #adb5bd;
	margin: 0 auto 1rem;
}

.estimate-item {
	transition: 0.2s;
	border-left: 4px solid transparent;
}

.estimate-item:hover {
	background-color: #f8f9fa;
	border-left: 4px solid #0d6efd;
}
</style>
<script>
    function deleteEst(eid) {
        if(confirm("정말 이 견적을 삭제하시겠습니까?")) {
            location.href = "estimate_delete.jsp?num=" + eid;
        }
    }
</script>
</head>
<body class="bg-light">

	<jsp:include page="menu.jsp" />

	<div class="container mt-5 mb-5">
		<div class="row">

			<div class="col-md-3 mb-4">
				<div class="card shadow-sm border-0 profile-card text-center p-3">
					<div class="card-body">
						<div class="profile-img">
							<i class="bi bi-person-fill"></i>
						</div>
						<h5 class="fw-bold mb-0"><%=userName%>
							님
						</h5>
						<small class="text-secondary d-block mb-3"><%=userID%></small>

						<div class="d-grid gap-2">
							<a href="logout.jsp" class="btn btn-outline-secondary btn-sm">로그아웃</a>
						</div>

						<hr>
						<div class="text-start small">
							<div class="d-flex justify-content-between mb-2">
								<span class="text-secondary">가입일</span> <span>2025.11.27</span>
							</div>
							<div class="d-flex justify-content-between">
								<span class="text-secondary">저장한 견적</span> <span class="fw-bold text-primary"><%=myCount%>개</span>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="col-md-9">
				<div class="card shadow-sm border-0">
					<div class="card-header bg-white border-bottom-0 pt-3 px-4">
						<ul class="nav nav-tabs card-header-tabs" id="myTab" role="tablist">
							<li class="nav-item">
								<button class="nav-link active fw-bold" id="est-tab" data-bs-toggle="tab" data-bs-target="#est-pane" type="button">
									<i class="bi bi-pc-display"></i> 내 견적함
								</button>
							</li>
							<li class="nav-item">
								<button class="nav-link fw-bold" id="order-tab" data-bs-toggle="tab" data-bs-target="#order-pane" type="button">
									<i class="bi bi-box-seam"></i> 주문 내역
								</button>
							</li>
						</ul>
					</div>

					<div class="card-body p-4">
						<div class="tab-content" id="myTabContent">

							<div class="tab-pane fade show active" id="est-pane">
								<h5 class="fw-bold mb-3"><i class="bi bi-pc-display-horizontal text-primary"></i> 저장된 견적 리스트</h5>

								<%
								PreparedStatement pstmt = null;
								ResultSet rs = null;
								try {
									String sql = "SELECT * FROM ESTIMATE WHERE MEMBER_ID = ? ORDER BY E_ID DESC";
									pstmt = conn.prepareStatement(sql);
									pstmt.setString(1, userID);
									rs = pstmt.executeQuery();

									if (!rs.isBeforeFirst()) {
								%>
								<div class="text-center py-5 text-secondary">
									<i class="bi bi-folder-x" style="font-size: 2rem;"></i>
									<p class="mt-2">
										아직 저장된 견적이 없습니다.<br>견적을 만들어보세요!
									</p>
									<a href="estimate.jsp" class="btn btn-primary btn-sm">견적 짜러 가기</a>
								</div>
								<%
								}

								while (rs.next()) {
								int eId = rs.getInt("E_ID");
								String title = rs.getString("TITLE");
								int total = rs.getInt("TOTAL_PRICE");
								String date = rs.getString("REGDATE").substring(0, 16);

								String cpu = rs.getString("CPU_NAME");
								if (cpu == null)
									cpu = "-";
								String mb = rs.getString("MB_NAME");
								if (mb == null)
									mb = "-";
								String ram = rs.getString("RAM_NAME");
								if (ram == null)
									ram = "-";
								String vga = rs.getString("VGA_NAME");
								if (vga == null)
									vga = "-";
								String ssd = rs.getString("SSD_NAME");
								if (ssd == null)
									ssd = "-";
								String hdd = rs.getString("HDD_NAME");
								if (hdd == null)
									hdd = "-";
								String power = rs.getString("POWER_NAME");
								if (power == null)
									power = "-";

								String yn = rs.getString("COMPATIBLE_YN");
								String badge = "";
								String checkBtn = "";
								if ("Y".equals(yn)) {
									badge = "<span class='badge bg-success rounded-pill'><i class='bi bi-check-circle'></i> 호환성 확인됨</span>";
								} else {
									badge = "<span class='badge bg-secondary rounded-pill'><i class='bi bi-exclamation-circle'></i> 호환성 미검증</span>";
									checkBtn = "<a href='estimate_check_proc.jsp?eid=" + eId + "' class='btn btn-sm btn-warning ms-2 py-0' style='font-size:0.8rem;'>검사</a>";
								}
								%>
								<div class="card mb-3 estimate-item border shadow-sm">
									<div class="card-body">
										<div class="d-flex justify-content-between align-items-start mb-2">
											<div>
												<h5 class="card-title fw-bold d-inline-block me-2"><%=title%></h5>
												<%=badge%>
												<%= checkBtn %>
											</div>
											<small class="text-muted"><%=date%></small>
										</div>

										<div class="bg-light p-3 rounded mb-3">
											<div class="row small">
												<div class="col-md-6">
													<div class="d-flex mb-1">
														<span class="fw-bold text-secondary me-2" style="width: 40px;">CPU</span> <span><%=cpu%></span>
													</div>
													<div class="d-flex mb-1">
														<span class="fw-bold text-secondary me-2" style="width: 40px;">MB</span> <span><%=mb%></span>
													</div>
													<div class="d-flex mb-1">
														<span class="fw-bold text-secondary me-2" style="width: 40px;">RAM</span> <span><%=ram%></span>
													</div>
													<div class="d-flex mb-1">
														<span class="fw-bold text-secondary me-2" style="width: 40px;">VGA</span> <span><%=vga%></span>
													</div>
												</div>
												<div class="col-md-6">
													<div class="d-flex mb-1">
														<span class="fw-bold text-secondary me-2" style="width: 40px;">SSD</span> <span><%=ssd%></span>
													</div>
													<div class="d-flex mb-1">
														<span class="fw-bold text-secondary me-2" style="width: 40px;">HDD</span> <span><%=hdd%></span>
													</div>
													<div class="d-flex mb-1">
														<span class="fw-bold text-secondary me-2" style="width: 40px;">PWR</span> <span><%=power%></span>
													</div>
												</div>
											</div>
										</div>

										<div class="d-flex justify-content-between align-items-center">
											<h5 class="fw-bold text-danger mb-0">
												총
												<%=String.format("%,d", total)%>원
											</h5>
											<div>
												<button class="btn btn-sm btn-primary fw-bold" onclick="location.href='order_form.jsp?eid=<%=eId%>&price=<%=total%>'">
													<i class="bi bi-credit-card-fill"></i> 구매하기
												</button>
												<button class="btn btn-sm btn-outline-danger" onclick="deleteEst(<%=eId%>)">
													<i class="bi bi-trash"></i> 삭제
												</button>
											</div>
										</div>
									</div>
								</div>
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
							</div>
							<div class="tab-pane fade" id="order-pane">
								<h5 class="fw-bold mb-3"><i class="bi bi-archive-fill"></i> 내 주문 내역</h5>
								<table class="table table-hover text-center align-middle">
									<thead class="table-light">
										<tr>
											<th>주문번호</th>
											<th>견적제목</th>
											<th>결제금액</th>
											<th>주문일자</th>
											<th>영수증</th>
										</tr>
									</thead>
									<tbody>
										<%
										PreparedStatement pstmtO = null;
										ResultSet rsO = null;
										try {

											String sqlO = "SELECT O.O_ID, E.TITLE, O.TOTAL_PRICE, O.O_DATE FROM ORDERS O JOIN ESTIMATE E ON O.ESTIMATE_ID = E.E_ID WHERE O.MEMBER_ID = ? ORDER BY O.O_ID DESC";
											pstmtO = conn.prepareStatement(sqlO);
											pstmtO.setString(1, userID);
											rsO = pstmtO.executeQuery();
											while (rsO.next()) {
										%>
										<tr>
											<td><%=rsO.getInt("O_ID")%></td>
											<td><%=rsO.getString("TITLE")%></td>
											<td class="fw-bold"><%=String.format("%,d", rsO.getInt("TOTAL_PRICE"))%>원</td>
											<td class="small"><%=rsO.getString("O_DATE").substring(0, 10)%></td>
											<td><a href="order_receipt.jsp?oid=<%=rsO.getInt("O_ID")%>" class="btn btn-sm btn-outline-success"> <i class="bi bi-receipt"></i> 보기
											</a></td>
										</tr>
										<%
										}
										} catch (Exception e) {
										e.printStackTrace();
										} finally {
										if (rsO != null)
										rsO.close();
										if (pstmtO != null)
										pstmtO.close();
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

	<jsp:include page="footer.jsp" />
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>