<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");
    String category = request.getParameter("category");
    String pName = request.getParameter("pname"); 
    
    if(category != null && pName != null) {
        session.setAttribute("cart_" + category, pName);
    }
    
%>
<script>
    if(confirm("견적함에 담았습니다!\n견적 페이지로 이동하시겠습니까?\n(취소하면 계속 쇼핑)")) {
        location.href = "estimate.jsp";
    } else {
        history.back();
    }
</script>