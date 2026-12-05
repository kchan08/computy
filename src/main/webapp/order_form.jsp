<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp"%>
<%
String userID = (String) session.getAttribute("userID");
if (userID == null) {
	out.println("<script>alert('로그인이 필요합니다.'); location.href='login.jsp';</script>");
	return;
}

String eid = request.getParameter("eid");
String price = request.getParameter("price");
String userName = (String) session.getAttribute("userName");

String title = "";
String cpu = "-", mb = "-", ram = "-", vga = "-", ssd = "-", hdd = "-", power = "-";

PreparedStatement pstmt = null;
ResultSet rs = null;
try {
	String sql = "SELECT * FROM ESTIMATE WHERE E_ID = ?";
	pstmt = conn.prepareStatement(sql);
	pstmt.setString(1, eid);
	rs = pstmt.executeQuery();
	if (rs.next()) {
		title = rs.getString("TITLE");
		if (rs.getString("CPU_NAME") != null)
	cpu = rs.getString("CPU_NAME");
		if (rs.getString("MB_NAME") != null)
	mb = rs.getString("MB_NAME"); 
		if (rs.getString("RAM_NAME") != null)
	ram = rs.getString("RAM_NAME");
		if (rs.getString("VGA_NAME") != null)
	vga = rs.getString("VGA_NAME");
		if (rs.getString("SSD_NAME") != null)
	ssd = rs.getString("SSD_NAME");
		if (rs.getString("HDD_NAME") != null)
	hdd = rs.getString("HDD_NAME");
		if (rs.getString("POWER_NAME") != null)
	power = rs.getString("POWER_NAME");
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
<title>주문서 작성 - COMPUTY</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body class="bg-light">
	<jsp:include page="menu.jsp" />

	<div class="container mt-5 mb-5">
		<div class="row justify-content-center">

			<div class="col-md-4 mb-4">
				<div class="card shadow-sm border-primary" style="position: sticky; top: 20px;">
					<div class="card-header bg-primary text-white text-center py-3">
						<h5 class="mb-0 fw-bold">
							<i class="bi bi-cart-check"></i> 주문 상품 정보
						</h5>
					</div>
					<div class="card-body bg-white">
						<h5 class="fw-bold border-bottom pb-2 mb-3"><%=title%></h5>
						<ul class="list-group list-group-flush small">
							<%
							String[] parts = { cpu, mb, ram, vga, ssd, hdd, power };
							String[] labels = { "CPU", "MB", "RAM", "VGA", "SSD", "HDD", "PWR" };

							for (int i = 0; i < parts.length; i++) {
								if (!parts[i].equals("-")) {
									int pPrice = getProductPrice(conn, parts[i]);
							%>
							<li class="list-group-item px-0 d-flex justify-content-between align-items-center">
								<div>
									<span class="fw-bold text-secondary me-1"><%=labels[i]%>:</span>
									<%=parts[i]%>
								</div> <span class="text-muted"><%=String.format("%,d", pPrice)%>원</span>
							</li>
							<%
							}
							}
							%>
						</ul>
						<hr>
						<div class="d-flex justify-content-between align-items-center">
							<span class="fw-bold">결제 예정 금액</span> <span class="fw-bold text-danger fs-4"><%=String.format("%,d", Integer.parseInt(price))%>원</span>
						</div>
					</div>
				</div>
			</div>

			<div class="col-md-7">
				<div class="card shadow-sm border-0">
					<div class="card-header bg-white py-3 border-bottom">
						<h4 class="mb-0 fw-bold">
							<i class="bi bi-truck"></i> 배송 정보 입력
						</h4>
					</div>
					<div class="card-body p-4">
						<form action="order_proc.jsp" method="post">
							<input type="hidden" name="eid" value="<%=eid%>"> <input type="hidden" name="price" value="<%=price%>">

							<h5 class="fw-bold mb-3">수령인 정보</h5>

							<div class="mb-3">
								<label class="form-label fw-bold">받는 분 성함</label> <input type="text" class="form-control" name="r_name" value="<%=userName%>" required>
							</div>

							<div class="mb-3">
								<label class="form-label fw-bold">연락처</label> <input type="text" class="form-control" name="phone" placeholder="010-0000-0000" required>
							</div>

							<hr class="my-4">
							<h5 class="fw-bold mb-3">배송지 주소</h5>

							<div class="mb-3">
								<label class="form-label fw-bold">우편번호</label>
								<div class="input-group" style="max-width: 100px;">
									<input type="text" class="form-control" name="zip_code" placeholder="12345" required>
								</div>
							</div>

							<div class="mb-4">
								<label class="form-label fw-bold">주소</label> <input type="text" class="form-control mb-2" name="address1" placeholder="기본 주소" required> <input
									type="text" class="form-control" name="address2" placeholder="상세 주소 (동, 호수)">
							</div>

							<div class="mb-4">
								<label class="form-label fw-bold">배송 요청사항</label> <select class="form-select" name="memo">
									<option value="">요청사항을 선택하세요</option>
									<option>부재 시 문 앞에 놓아주세요</option>
									<option>배송 전 연락 바랍니다</option>
									<option>경비실에 맡겨주세요</option>
								</select>
							</div>

							<div class="d-grid gap-2 pt-3">
								<button type="submit" class="btn btn-primary btn-lg fw-bold p-3">
									<%=String.format("%,d", Integer.parseInt(price))%>원 결제하기
								</button>
								<button type="button" class="btn btn-light btn-lg" onclick="history.back()">취소</button>
							</div>
						</form>
					</div>
				</div>
			</div>

		</div>
	</div>
	<jsp:include page="footer.jsp" />
	<%!
	public int getProductPrice(Connection conn, String pName) {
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
			if (rs.next()) {
				price = rs.getInt(1);
			}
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
</body>
</html>