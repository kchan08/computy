<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%

    String savedId = ""; // 아이디를 담을 변수
    String isChecked = ""; // 체크박스 체크 여부

    Cookie[] cookies = request.getCookies(); // 브라우저의 모든 쿠키 배달
    if (cookies != null) {
        for (Cookie c : cookies) {
            // "savedId"라는 이름의 쿠키를 찾음
            if (c.getName().equals("savedId")) {
                savedId = c.getValue(); // 쿠키에 있는 아이디 꺼내기
                isChecked = "checked";  // 체크박스에도 체크 표시
                break;
            }
        }
    }
%>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>로그인 - COMPUTY</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<style>
/* 로그인 카드 디자인 */
.login-card {
	max-width: 400px; /* 카드 최대 너비 제한 */
	margin: 0 auto; /* 중앙 정렬 */
	border-radius: 15px;
}

.form-floating>.form-control:focus {
	border-color: #0d6efd;
	box-shadow: 0 0 0 0.25rem rgba(13, 110, 253, 0.25);
}

.login-header {
	background: #f8f9fa;
	border-bottom: 1px solid #eee;
	border-radius: 15px 15px 0 0;
}
</style>
</head>
<body class="bg-light">

	<jsp:include page="menu.jsp" />

	<div class="container mt-5 mb-5">
		<div class="row justify-content-center">
			<div class="col-md-6 col-lg-4">

				<div class="card shadow-sm border-0 login-card">
					<div class="login-header text-center py-4">
						<h4 class="fw-bold text-primary mb-0">
							<i class="bi bi-shield-lock"></i> MEMBER LOGIN
						</h4>
						<small class="text-secondary">COMPUTY 서비스 이용을 위해 로그인하세요.</small>
					</div>

					<div class="card-body p-4">
						<form action="process_login.jsp" method="post">

							<div class="form-floating mb-3">
								<input type="text" class="form-control" id="id" name="id" placeholder="아이디" required value="<%= savedId %>"> <label for="id">아이디</label>
							</div>

							<div class="form-floating mb-3">
								<input type="password" class="form-control" id="pw" name="pw" placeholder="비밀번호" required> <label for="pw">비밀번호</label>
							</div>

							<div class="form-check mb-3">
								<input class="form-check-input" type="checkbox" id="saveId" name="saveId" <%=isChecked%>> <label class="form-check-label text-secondary small"
									for="saveId"> 아이디 저장 </label>
							</div>

							<div class="d-grid gap-2 mb-3">
								<button type="submit" class="btn btn-primary btn-lg fw-bold">로그인</button>
							</div>

							<div class="text-center mb-3">
								<span class="text-secondary small">또는 소셜 계정으로 로그인</span>
								<div class="d-flex justify-content-center gap-2 mt-2">
									<button type="button" class="btn btn-outline-secondary btn-sm rounded-circle" onclick="alert('현재 서비스 준비 중입니다.\n(구글 연동 예정)')">
										<i class="bi bi-google"></i>
									</button>
									<button type="button" class="btn btn-outline-secondary btn-sm rounded-circle" onclick="alert('현재 서비스 준비 중입니다.\n(페이스북 연동 예정)')">
										<i class="bi bi-facebook"></i>
									</button>
								</div>
							</div>

						</form>
					</div>

					<div class="card-footer text-center py-3 bg-white border-top-0">
						<small class="text-secondary">계정이 없으신가요?</small> <a href="join.jsp" class="text-primary fw-bold text-decoration-none ms-1">회원가입</a>
					</div>
				</div>

			</div>
		</div>
	</div>

	<jsp:include page="footer.jsp" />

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>