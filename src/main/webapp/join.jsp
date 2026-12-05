<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%
String lang = request.getParameter("lang");

if (lang != null && !lang.equals("")) {
	session.setAttribute("language", lang);
}

String currentLang = (String) session.getAttribute("language");
if (currentLang == null)
	currentLang = "ko";
%>

<fmt:setLocale value="<%=currentLang%>" />
<fmt:setBundle basename="bundle.message" />

<!DOCTYPE html>
<html lang="<%=currentLang%>">
<head>
<meta charset="UTF-8">
<title><fmt:message key="title" /> - COMPUTY</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<style>
.join-card {
	max-width: 600px;
	margin: 0 auto;
	border-radius: 15px;
}

.join-header {
	background: #f8f9fa;
	border-bottom: 1px solid #eee;
	border-radius: 15px 15px 0 0;
}
</style>
<script>
    function checkForm() {
        var f = document.joinForm;

        if (f.id.value == "") {
            alert("아이디를 입력해주세요.");
            f.id.focus();
            return false;
        }
        
        var idCheck = document.getElementById('idDuplication').value;
        if(idCheck != "Y") {
            alert("아이디 중복 확인을 해주세요.");
            return false;
        }

        var pwStr = f.pw.value;
        var regExp = /^(?=.*[a-zA-Z])(?=.*[0-9]).{4,12}$/;

        if (pwStr == "") {
            alert("비밀번호를 입력해주세요.");
            f.pw.focus();
            return false;
        }
        
        if (!regExp.test(pwStr)) {
            alert("비밀번호는 영문과 숫자를 포함하여 4~12자로 설정해야 합니다.");
            f.pw.select(); 
            return false;
        }

        if (f.pw.value != f.pw2.value) {
            alert("비밀번호가 일치하지 않습니다.");
            f.pw2.value = "";
            f.pw2.focus();
            return false;
        }

        if (f.name.value == "") {
            alert("이름을 입력해주세요.");
            f.name.focus();
            return false;
        }

        return true;
    }

    function checkId() {
        const idInput = document.getElementById('userId');
        const msgBox = document.getElementById('idCheckMsg');
        const hiddenCheck = document.getElementById('idDuplication');
        const msgOk = document.getElementById('msgIdOkText').value;
        const msgDup = document.getElementById('msgIdDupText').value;
        const id = idInput.value.trim();

        if(id === "") { alert("아이디를 입력하세요"); return; }

        fetch('check_id.jsp?id=' + encodeURIComponent(id))
        .then(response => response.text())
        .then(data => {
            const result = data.trim();
            if(result === 'YES') {
            	msgBox.innerHTML = "<span class='text-success fw-bold'>" + msgOk + "</span>";
                hiddenCheck.value = "Y";
                idInput.classList.add("is-valid");
                idInput.classList.remove("is-invalid");
            } else {
            	msgBox.innerHTML = "<span class='text-danger fw-bold'>" + msgDup + "</span>";
                hiddenCheck.value = "N";
                idInput.classList.add("is-invalid");
                idInput.classList.remove("is-valid");
            }
        });
    }
    
    function resetCheckId() {
        document.getElementById('idDuplication').value = "N";
        document.getElementById('userId').classList.remove("is-valid", "is-invalid");
    }
    
    function checkPwRealtime() {
        const pwInput = document.getElementById('pw');
        const msgBox = document.getElementById('pwMsg');
        
        const msgRule = document.getElementById('msgPwRuleText').value;
        const msgOk = document.getElementById('msgPwOkText').value;
        
        const pw = pwInput.value;
        const regExp = /^(?=.*[a-zA-Z])(?=.*[0-9]).{4,12}$/;

        if(regExp.test(pw)) {
            msgBox.innerHTML = "<i class='bi bi-check-circle'></i> " + msgOk;
            msgBox.classList.remove('text-danger');
            msgBox.classList.add('text-success', 'fw-bold');
            pwInput.classList.add('is-valid'); 
            pwInput.classList.remove('is-invalid');
        } else {
            msgBox.innerText = msgRule;
            msgBox.classList.remove('text-success', 'fw-bold');
            msgBox.classList.add('text-danger');
            pwInput.classList.remove('is-valid');
        }
    }
</script>
</head>
<body class="bg-light">

	<jsp:include page="menu.jsp" />

	<div class="container mt-5 mb-5">

		<div class="text-end mb-2" style="max-width: 600px; margin: 0 auto;">
			<a href="join.jsp?lang=ko" class="btn btn-sm <%=currentLang.equals("ko") ? "btn-dark" : "btn-outline-dark"%>">한국어</a> <a href="join.jsp?lang=en"
				class="btn btn-sm <%=currentLang.equals("en") ? "btn-dark" : "btn-outline-dark"%>">English</a>
		</div>

		<div class="row justify-content-center">
			<div class="col-md-8 col-lg-6">

				<div class="card shadow-sm border-0 join-card">
					<div class="join-header text-center py-4">
						<h4 class="fw-bold text-primary mb-0">
							<i class="bi bi-person-plus-fill"></i>
							<fmt:message key="title" />
						</h4>
						<small class="text-secondary"><fmt:message key="subtitle" /></small>
					</div>

					<div class="card-body p-4">
						<form action="process_join.jsp" method="post" name="joinForm" onsubmit="return checkForm()">

							<div class="mb-3">
								<label class="form-label fw-bold"><fmt:message key="id" /> <span class="text-danger">*</span></label> <input type="hidden" id="msgIdOkText"
									value="<fmt:message key='msg_id_ok'/>"> <input type="hidden" id="msgIdDupText" value="<fmt:message key='msg_id_duplicate'/>">
								<div class="input-group">
									<input type="text" class="form-control" name="id" id="userId" placeholder="<fmt:message key='placeholder_id'/>" oninput="resetCheckId()">
									<button class="btn btn-outline-secondary" type="button" onclick="checkId()">
										<fmt:message key="btn_check" />
									</button>
								</div>
								<div id="idCheckMsg" class="form-text mt-1">
									<fmt:message key="msg_id_rule" />
								</div>
								<input type="hidden" id="idDuplication" value="N">
							</div>

							<input type="hidden" id="msgPwRuleText" value="<fmt:message key='msg_pw_rule'/>"> <input type="hidden" id="msgPwOkText"
								value="<fmt:message key='msg_pw_ok'/>">

							<div class="row mb-3">
								<div class="col-md-6">
									<label class="form-label fw-bold"><fmt:message key="pw" /> <span class="text-danger">*</span></label> <input type="password" class="form-control"
										name="pw" id="pw" placeholder="<fmt:message key='placeholder_pw'/>" oninput="checkPwRealtime()">
									<div id="pwMsg" class="form-text small text-danger">
										<fmt:message key="msg_pw_rule" />
									</div>
								</div>
								<div class="col-md-6">
									<label class="form-label fw-bold"><fmt:message key="pw_confirm" /> <span class="text-danger">*</span></label> <input type="password"
										class="form-control" name="pw2" id="pw2">
								</div>
							</div>

							<div class="mb-3">
								<label class="form-label fw-bold"><fmt:message key="name" /> <span class="text-danger">*</span></label> <input type="text" class="form-control"
									name="name" placeholder="<fmt:message key='placeholder_name'/>">
							</div>

							<div class="mb-4">
								<label class="form-label fw-bold"><fmt:message key="email" /></label> <input type="email" class="form-control" name="email"
									placeholder="<fmt:message key='placeholder_email'/>">
							</div>

							<div class="d-grid gap-2">
								<button type="submit" class="btn btn-primary btn-lg fw-bold">
									<fmt:message key="btn_join" />
								</button>
								<a href="main.jsp" class="btn btn-light btn-lg"><fmt:message key="btn_cancel" /></a>
							</div>

						</form>
					</div>
				</div>

			</div>
		</div>
	</div>

	<jsp:include page="footer.jsp" />
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>