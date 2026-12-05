<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    String eid = request.getParameter("eid");
    if(eid == null) { response.sendRedirect("main.jsp"); return; }

    PreparedStatement pstmt = null;
    ResultSet rs = null;
    
    String title="", cpu="-", mb="-", ram="-", vga="-", ssd="-", hdd="-", power="-", date="";
    int total = 0;
    String compatible = "N";

    try {
        String sql = "SELECT * FROM ESTIMATE WHERE E_ID = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, eid);
        rs = pstmt.executeQuery();

        if(rs.next()) {
            title = rs.getString("TITLE");
            total = rs.getInt("TOTAL_PRICE");
            date = rs.getString("REGDATE").substring(0, 10);
            compatible = rs.getString("COMPATIBLE_YN");
            
            cpu = rs.getString("CPU_NAME"); if(cpu==null) cpu="-";
            mb = rs.getString("MB_NAME"); if(mb==null) mb="-";
            ram = rs.getString("RAM_NAME"); if(ram==null) ram="-";
            vga = rs.getString("VGA_NAME"); if(vga==null) vga="-";
            ssd = rs.getString("SSD_NAME"); if(ssd==null) ssd="-";
            hdd = rs.getString("HDD_NAME"); if(hdd==null) hdd="-";
            power = rs.getString("POWER_NAME"); if(power==null) power="-";
        } else {
            out.println("<script>alert('존재하지 않는 견적입니다.'); history.back();</script>");
            return;
        }
    } catch(Exception e) { e.printStackTrace(); } 
    finally { if(rs!=null) rs.close(); if(pstmt!=null) pstmt.close(); }
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title><%= title %> - 상세정보</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body class="bg-light">
    <jsp:include page="menu.jsp" />

    <div class="container mt-5 mb-5" style="max-width: 800px;">
        
        <div class="card shadow-sm border-primary">
            <div class="card-header bg-primary text-white py-3 d-flex justify-content-between align-items-center">
                <h4 class="mb-0 fw-bold"><i class="bi bi-pc-display"></i> 견적 상세 정보</h4>
                <small><%= date %></small>
            </div>
            <div class="card-body p-5">
                
                <h2 class="fw-bold mb-3"><%= title %></h2>
                
                <div class="mb-4">
                    <% if("Y".equals(compatible)) { %>
                        <span class="badge bg-success"><i class="bi bi-check-circle"></i> 호환성 확인됨</span>
                    <% } else { %>
                        <span class="badge bg-secondary"><i class="bi bi-exclamation-circle"></i> 미검증 견적</span>
                    <% } %>
                </div>

                <table class="table table-bordered align-middle">
                    <thead class="table-light text-center">
                        <tr>
                            <th style="width:20%">구분</th>
                            <th>부품명</th>
                            <th style="width:25%">금액</th> </tr>
                    </thead>
                    <tbody>
                        <%
                            String[] labels = {"CPU", "메인보드", "메모리", "그래픽카드", "SSD", "HDD", "파워"};
                            String[] parts = {cpu, mb, ram, vga, ssd, hdd, power};
                            
                            for(int i=0; i<parts.length; i++) {
                                int pPrice = getProductPrice(conn, parts[i]);
                        %>
                        <tr>
                            <td class="text-center fw-bold text-secondary"><%= labels[i] %></td>
                            <td><%= parts[i] %></td>
                            <td class="text-end">
                                <% if(pPrice > 0) { %>
                                    <%= String.format("%,d", pPrice) %>원
                                <% } else { %>
                                    -
                                <% } %>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>

                <hr class="my-4">

                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <span class="fs-5 text-secondary fw-bold me-2">총 견적 금액</span>
                        <span class="fs-2 text-danger fw-bold"><%= String.format("%,d", total) %>원</span>
                    </div>
                    
                    <button class="btn btn-primary btn-lg fw-bold px-4" 
                            onclick="if(confirm('이 견적을 내 보관함으로 가져오시겠습니까?')) location.href='estimate_import.jsp?eid=<%= eid %>'">
                        <i class="bi bi-box-arrow-in-down"></i> 내 견적함에 저장
                    </button>
                </div>

            </div>
        </div>
        
        <div class="text-center mt-4">
            <button class="btn btn-secondary" onclick="history.back()">뒤로가기</button>
        </div>

    </div>

    <jsp:include page="footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%!
    public int getProductPrice(Connection conn, String pName) {
        if(pName == null || pName.equals("-") || pName.equals("")) return 0;
        int price = 0;
        PreparedStatement pstmt = null; ResultSet rs = null;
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
<%
    if(conn != null) conn.close();
%>