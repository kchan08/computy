<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String userID = (String) session.getAttribute("userID");
String userName = (String) session.getAttribute("userName");
%>
<nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom py-3">
	<div class="container">
		<a class="navbar-brand fw-bold fs-3 text-primary" href="main.jsp">COMPUTY</a>

		<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent">
			<span class="navbar-toggler-icon"></span>
		</button>

		<div class="collapse navbar-collapse" id="navbarContent">
			<form class="d-flex mx-auto col-md-5" action="product_search.jsp" method="get">
				<input class="form-control search-input" type="search" name="keyword" placeholder="부품 검색 (예: RTX 4060)" required>
				<button class="btn btn-primary search-btn" type="submit">
					<i class="bi bi-search"></i>
				</button>
			</form>

			<ul class="navbar-nav ms-auto mb-2 mb-lg-0 gap-2 align-items-center">
				<li class="nav-item"><a class="btn btn-outline-primary btn-sm fw-bold" href="estimate.jsp"> <i class="bi bi-calculator"></i> 온라인 견적
				</a></li>
				<li class="nav-item"><a class="btn btn-outline-dark btn-sm" href="board_list.jsp">견적 게시판</a></li>

				<li class="nav-item vr d-none d-lg-block mx-2"></li>

				<%
				if (userID == null) {
				%>
				<li class="nav-item"><a class="btn btn-outline-secondary btn-sm" href="login.jsp">로그인</a></li>
				<li class="nav-item"><a class="btn btn-primary btn-sm" href="join.jsp">회원가입</a></li>
				<%
				} else {
				%>
				<li class="nav-item"><span class="nav-link small fw-bold text-secondary"> <i class="bi bi-person-circle"></i> <%=userName%>님
				</span></li>
				<li class="nav-item"><a class="btn btn-outline-secondary btn-sm" href="mypage.jsp">마이페이지</a></li>
				<li class="nav-item"><a class="btn btn-outline-danger btn-sm" href="logout.jsp">로그아웃</a></li>
				<%
				}
				%>
			</ul>
		</div>
	</div>
</nav>