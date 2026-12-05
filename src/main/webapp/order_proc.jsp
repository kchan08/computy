<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    request.setCharacterEncoding("UTF-8");
    String userID = (String) session.getAttribute("userID");

    String eidStr = request.getParameter("eid");
    String priceStr = request.getParameter("price");
    String rName = request.getParameter("r_name");
    String zipCode = request.getParameter("zip_code");
    String addr1 = request.getParameter("address1");
    String addr2 = request.getParameter("address2");
    String fullAddress = addr1 + " " + addr2;

    int eid = Integer.parseInt(eidStr);
    int price = Integer.parseInt(priceStr);

    PreparedStatement pstmt = null;
    ResultSet rs = null;
    int orderId = 0;

    try {

        String sql = "INSERT INTO ORDERS (MEMBER_ID, ESTIMATE_ID, TOTAL_PRICE, RECIPIENT_NAME, ZIP_CODE, ADDRESS, O_DATE) VALUES (?, ?, ?, ?, ?, ?, now())";
        pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
        pstmt.setString(1, userID);
        pstmt.setInt(2, eid);
        pstmt.setInt(3, price);
        pstmt.setString(4, rName);
        pstmt.setString(5, zipCode);
        pstmt.setString(6, fullAddress);
        pstmt.executeUpdate();


        rs = pstmt.getGeneratedKeys();
        if(rs.next()) {
            orderId = rs.getInt(1);
        }


        response.sendRedirect("order_receipt.jsp?oid=" + orderId);

    } catch(Exception e) {
        e.printStackTrace();
%>
        <script>alert("오류 발생!"); history.back();</script>
<%
    } finally {
        if(rs!=null) rs.close();
        if(pstmt!=null) pstmt.close();
        if(conn!=null) conn.close();
    }
%>