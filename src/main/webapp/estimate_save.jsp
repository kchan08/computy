<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    request.setCharacterEncoding("UTF-8");

    String userID = (String) session.getAttribute("userID");
    if (userID == null) {
        out.println("<script>alert('로그인이 필요합니다.'); location.href='login.jsp';</script>");
        return;
    }

    String title = request.getParameter("title");
    String cpu = request.getParameter("cpu");
    String mb = request.getParameter("mb");
    String ram = request.getParameter("ram");
    String vga = request.getParameter("vga");
    String ssd = request.getParameter("ssd");
    String hdd = request.getParameter("hdd");
    String power = request.getParameter("power");
    
    String compatibleYN = request.getParameter("compatible_yn");
    if(compatibleYN == null) compatibleYN = "N";

    String totalPriceStr = request.getParameter("total_price");
    int totalPrice = 0;
    try {
        if(totalPriceStr != null && !totalPriceStr.equals("")) {
            totalPrice = Integer.parseInt(totalPriceStr.replace(",", ""));
        }
    } catch(NumberFormatException e) {
        totalPrice = 0;
    }
    
    PreparedStatement pstmt = null;

    try {
        String sql = "INSERT INTO ESTIMATE (MEMBER_ID, TITLE, CPU_NAME, MB_NAME, RAM_NAME, VGA_NAME, SSD_NAME, HDD_NAME, POWER_NAME, TOTAL_PRICE, COMPATIBLE_YN, REGDATE) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, now())";
        
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, userID);
        pstmt.setString(2, title);
        pstmt.setString(3, cpu);
        pstmt.setString(4, mb);
        pstmt.setString(5, ram);
        pstmt.setString(6, vga);
        pstmt.setString(7, ssd);
        pstmt.setString(8, hdd);
        pstmt.setString(9, power);
        pstmt.setInt(10, totalPrice);
        pstmt.setString(11, compatibleYN);

        pstmt.executeUpdate();
%>
        <script>
            if(confirm("견적이 저장되었습니다!\n마이페이지로 이동해서 확인하시겠습니까?")) {
                location.href = "mypage.jsp";
            } else {
                location.href = "estimate.jsp";
            }
        </script>
<%
    } catch(SQLException e) {
        e.printStackTrace();
%>
        <script>
            alert("저장 실패! 에러: <%= e.getMessage() %>");
            history.back();
        </script>
<%
    } finally {
        if(pstmt != null) pstmt.close();
        if(conn != null) conn.close();
    }
%>