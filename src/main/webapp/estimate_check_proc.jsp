<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<%
    String eid = request.getParameter("eid");
    String userID = (String) session.getAttribute("userID");

    if(userID == null || eid == null) {
        out.println("<script>history.back();</script>");
        return;
    }

    PreparedStatement pstmt = null;
    ResultSet rs = null;

    try {
        String sqlEst = "SELECT CPU_NAME, MB_NAME FROM ESTIMATE WHERE E_ID = ? AND MEMBER_ID = ?";
        pstmt = conn.prepareStatement(sqlEst);
        pstmt.setString(1, eid);
        pstmt.setString(2, userID);
        rs = pstmt.executeQuery();

        String cpuName = null;
        String mbName = null;

        if(rs.next()) {
            cpuName = rs.getString("CPU_NAME");
            mbName = rs.getString("MB_NAME");
        }
        rs.close(); pstmt.close();

        if(cpuName == null || mbName == null) {
            out.println("<script>alert('CPU 또는 메인보드가 없는 견적입니다.'); location.href='mypage.jsp';</script>");
            return;
        }

        String cpuSocket = "";
        String mbSocket = "";

        String sqlSocket = "SELECT SOCKET_TYPE FROM PRODUCT WHERE P_NAME = ?";
        pstmt = conn.prepareStatement(sqlSocket);
        pstmt.setString(1, cpuName);
        rs = pstmt.executeQuery();
        if(rs.next()) cpuSocket = rs.getString(1);
        rs.close(); pstmt.close();

        pstmt = conn.prepareStatement(sqlSocket);
        pstmt.setString(1, mbName);
        rs = pstmt.executeQuery();
        if(rs.next()) mbSocket = rs.getString(1);
        rs.close(); pstmt.close();

        if(cpuSocket != null && cpuSocket.equals(mbSocket) && !cpuSocket.equals("")) {
            String sqlUpdate = "UPDATE ESTIMATE SET COMPATIBLE_YN = 'Y' WHERE E_ID = ?";
            pstmt = conn.prepareStatement(sqlUpdate);
            pstmt.setString(1, eid);
            pstmt.executeUpdate();
            
            out.println("<script>alert('호환성 검사 통과!'); location.href='mypage.jsp';</script>");
        } else {
            out.println("<script>alert('호환 실패!\\nCPU와 메인보드 소켓이 다릅니다.\\n(" + cpuSocket + " vs " + mbSocket + ")'); location.href='mypage.jsp';</script>");
        }

    } catch(Exception e) {
        e.printStackTrace();
        out.println("<script>alert('오류 발생'); history.back();</script>");
    } finally {
        if(rs!=null) rs.close();
        if(pstmt!=null) pstmt.close();
        if(conn!=null) conn.close();
    }
%>