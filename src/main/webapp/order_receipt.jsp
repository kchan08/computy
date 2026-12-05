<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    String oid = request.getParameter("oid");
    if(oid == null) { response.sendRedirect("main.jsp"); return; }
    
    String sql = "SELECT * FROM ORDERS O JOIN ESTIMATE E ON O.ESTIMATE_ID = E.E_ID WHERE O.O_ID = ?";
    PreparedStatement pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, oid);
    ResultSet rs = pstmt.executeQuery();
    
    if(!rs.next()) {
        out.println("<script>alert('존재하지 않는 주문입니다.'); location.href='main.jsp';</script>");
        return;
    }
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>주문 영수증 - COMPUTY</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    .receipt-card { border-top: 5px solid #198754; }
</style>
</head>
<body class="bg-light">
    <jsp:include page="menu.jsp" />

    <div class="container mt-5 mb-5" style="max-width: 700px;">
        <div class="text-center mb-4">
            <h2 class="fw-bold text-success"><i class="bi bi-check-circle-fill"></i> 주문이 완료되었습니다!</h2>
            <p class="text-secondary">고객님의 주문 내역을 확인해주세요.</p>
        </div>

        <div class="card shadow receipt-card">
            <div class="card-body p-5">
                <h4 class="fw-bold border-bottom pb-3 mb-4"> 전자 영수증 (Order Receipt)</h4>
                
                <div class="row mb-4">
                    <div class="col-6">
                        <small class="text-muted d-block">주문 번호</small>
                        <span class="fw-bold fs-5"><%= rs.getInt("O_ID") %></span>
                    </div>
                    <div class="col-6 text-end">
                        <small class="text-muted d-block">주문 일자</small>
                        <span><%= rs.getString("O_DATE").substring(0, 16) %></span>
                    </div>
                </div>

                <div class="bg-light p-3 rounded mb-4">
                    <h6 class="fw-bold mb-2">배송지 정보</h6>
                    <p class="mb-0 small">
                        받는 분: <%= rs.getString("RECIPIENT_NAME") %> <br>
                        주소: (<%= rs.getString("ZIP_CODE") %>) <%= rs.getString("ADDRESS") %>
                    </p>
                </div>

<h6 class="fw-bold mb-3">주문 상품 상세</h6>
<table class="table table-bordered small"> <thead class="table-light text-center">
        <tr>
            <th style="width: 15%">구분</th>
            <th>상품명</th>
            <th style="width: 25%">금액</th>
        </tr>
    </thead>
    <tbody>
        <% 
            // DB에서 값 꺼내기
            String[] pNames = {
                rs.getString("CPU_NAME"), rs.getString("MB_NAME"), rs.getString("RAM_NAME"),
                rs.getString("VGA_NAME"), rs.getString("SSD_NAME"), rs.getString("HDD_NAME"),
                rs.getString("POWER_NAME")
            };
            String[] pLabels = {"CPU", "메인보드", "메모리", "그래픽카드", "SSD", "HDD", "파워"};

            for(int i=0; i<pNames.length; i++) {

                if(pNames[i] != null && !pNames[i].equals("-")) {
                    int eachPrice = getProductPrice(conn, pNames[i]);
        %>
        <tr>
            <td class="text-center text-secondary fw-bold"><%= pLabels[i] %></td>
            <td><%= pNames[i] %></td>
            <td class="text-end"><%= String.format("%,d", eachPrice) %>원</td>
        </tr>
        <% 
                }
            } 
        %>
        <tr class="table-secondary border-secondary">
            <td colspan="2" class="text-center fw-bold">합 계</td>
            <td class="text-end fw-bold text-danger fs-6">
                <%= String.format("%,d", rs.getInt("TOTAL_PRICE")) %>원
            </td>
        </tr>
    </tbody>
</table>
                
                <div class="d-flex justify-content-between align-items-center mt-4">
                    <span class="fw-bold fs-5">총 결제 금액</span>
                    <span class="fw-bold text-danger fs-3"><%= String.format("%,d", rs.getInt("TOTAL_PRICE")) %>원</span>
                </div>
            </div>
            <div class="card-footer bg-white text-center py-3">
                <a href="mypage.jsp" class="btn btn-primary fw-bold">마이페이지로 이동</a>
                <button onclick="window.print()" class="btn btn-outline-secondary">영수증 인쇄</button>
            </div>
        </div>
    </div>
    <jsp:include page="footer.jsp" />
    <%!
    public int getProductPrice(Connection conn, String pName) {
        if(pName == null || pName.equals("-") || pName.equals("")) return 0;
        int price = 0;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            String sql = "SELECT PRICE FROM PRODUCT WHERE P_NAME = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, pName);
            rs = pstmt.executeQuery();
            if(rs.next()) price = rs.getInt(1);
        } catch(Exception e) { e.printStackTrace(); } 
        finally { try { if(rs!=null) rs.close(); if(pstmt!=null) pstmt.close(); } catch(Exception e) {} }
        return price;
    }
%>
</body>
</html>
<%
    rs.close(); pstmt.close(); conn.close();
%>