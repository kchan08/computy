<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    String id = request.getParameter("id");

    if (id == null || id.trim().equals("")) {
        out.print("EMPTY");
        return;
    }

    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
        String sql = "SELECT count(*) FROM MEMBER WHERE ID = ?";
        pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, id);
        rs = pstmt.executeQuery();

        if (rs.next()) {
            int count = rs.getInt(1);
            if (count > 0) {
                out.print("NO");
            } else {
                out.print("YES");
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
        out.print("ERROR");
    } finally {
        if(rs!=null) rs.close();
        if(pstmt!=null) pstmt.close();
        if(conn!=null) conn.close();
    }
%>