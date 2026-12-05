<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // 1. 세션 초기화 (모든 저장된 정보 삭제) -> 로그아웃 처리
    session.invalidate();

    // 2. 사용자에게 알림 후 메인으로 이동
%>
<script>
    alert("정상적으로 로그아웃 되었습니다.");
    location.href = "main.jsp";
</script>