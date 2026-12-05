<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="dbconn.jsp" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>견적 짜기 - COMPUTY</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<style>
    .sticky-summary { position: sticky; top: 20px; z-index: 100; }
    .part-img-box { width: 60px; height: 60px; background-color: #e9ecef; border-radius: 5px; display: flex; align-items: center; justify-content: center; font-size: 0.8rem; color: #adb5bd; flex-shrink: 0; overflow: hidden; border: 1px solid #dee2e6; }
    .part-img { width: 100%; height: 100%; object-fit: cover; }
    .list-group-item { cursor: pointer; border: 1px solid #dee2e6; margin-bottom: 0.5rem; transition: all 0.2s; }
    .list-group-item:hover { background-color: #f8f9fa; border-color: #0d6efd; }
    label:has(input:checked) { background-color: #f1f8ff; border-color: #0d6efd; box-shadow: 0 0 0 1px #0d6efd; }
    #list-tab .list-group-item { border: none; padding: 15px 20px; font-weight: 500; margin-bottom: 0; border-bottom: 1px solid #f1f3f5; }
    #list-tab .list-group-item:first-child { background-color: #212529; color: white; border-radius: 5px 5px 0 0; border-bottom: none; }
    #list-tab a.list-group-item:hover { background-color: #e7f1ff; color: #0d6efd; padding-left: 25px; }
    #list-tab a.list-group-item.active { background-color: #0d6efd; color: white; font-weight: bold; box-shadow: 0 4px 6px rgba(13, 110, 253, 0.3); padding-left: 25px; border-radius: 0; }
    #list-tab a.list-group-item:last-child { border-bottom: none; border-radius: 0 0 5px 5px; }
</style>
</head>
<body class="bg-light">

    <jsp:include page="menu.jsp" />

    <div class="container-fluid mt-4 px-4">
        <form action="estimate_save.jsp" method="post" id="estimateForm">
        <div class="row">
            
            <div class="col-md-2 d-none d-md-block">
                <div class="list-group shadow-sm" id="list-tab" role="tablist">
                    <div class="list-group-item bg-dark text-white fw-bold"><i class="bi bi-grid-fill"></i> 부품 카테고리</div>
                    <a class="list-group-item list-group-item-action active" data-bs-toggle="list" href="#tab-cpu">CPU</a>
                    <a class="list-group-item list-group-item-action" data-bs-toggle="list" href="#tab-mb">메인보드</a>
                    <a class="list-group-item list-group-item-action" data-bs-toggle="list" href="#tab-ram">RAM (메모리)</a>
                    <a class="list-group-item list-group-item-action" data-bs-toggle="list" href="#tab-vga">그래픽카드</a>
                    <a class="list-group-item list-group-item-action" data-bs-toggle="list" href="#tab-ssd">SSD</a>
                    <a class="list-group-item list-group-item-action" data-bs-toggle="list" href="#tab-hdd">HDD </a>
                    <a class="list-group-item list-group-item-action" data-bs-toggle="list" href="#tab-power">파워서플라이</a>
                </div>
            </div>

            <div class="col-md-7">
                <div class="tab-content" id="nav-tabContent">
                    <%
                        String[] cats = {"cpu", "mb", "ram", "vga", "ssd", "hdd", "power"};
                        String[] names = {"CPU", "메인보드", "메모리", "그래픽카드", "SSD", "HDD", "파워"};
                        String[] icons = {"cpu", "motherboard", "memory", "gpu-card", "device-ssd", "device-hdd", "plug"};
                        
                        String[] cartItems = {
                            (String)session.getAttribute("cart_cpu"), (String)session.getAttribute("cart_mb"),
                            (String)session.getAttribute("cart_ram"), (String)session.getAttribute("cart_vga"),
                            (String)session.getAttribute("cart_ssd"), (String)session.getAttribute("cart_hdd"),
                            (String)session.getAttribute("cart_power")
                        };

                        for(int i=0; i<cats.length; i++) {
                            String activeClass = (i==0) ? "show active" : "";
                    %>
                    <div class="tab-pane fade <%= activeClass %>" id="tab-<%= cats[i] %>">
                        <div class="card shadow-sm border-0 mb-3">
                            <div class="card-header bg-white fw-bold py-3"><i class="bi bi-<%= icons[i] %>"></i> <%= names[i] %> 선택</div>
                            <div class="card-body p-0"><div class="list-group list-group-flush p-3">
                                <%
                                    PreparedStatement pstmt = null; ResultSet rs = null;
                                    try {
                                        String sql = "SELECT * FROM PRODUCT WHERE CATEGORY = ? ORDER BY PRICE ASC";
                                        pstmt = conn.prepareStatement(sql);
                                        pstmt.setString(1, cats[i]);
                                        rs = pstmt.executeQuery();
                                        while(rs.next()) {
                                            String pName = rs.getString("p_name");
                                            int price = rs.getInt("price");
                                            String img = rs.getString("img_file");
                                            String socket = rs.getString("socket_type");
                                            if(socket == null) socket = "";
                                            
                                            String desc = rs.getString("description");
                                            if(desc == null) desc = "";
                                            
                                            String isChecked = "";
                                            if(cartItems[i] != null && cartItems[i].equals(pName)) isChecked = "checked";
                                %>
                                    <label class="list-group-item d-flex gap-3 align-items-center p-3 shadow-sm">
                                        <input class="form-check-input flex-shrink-0" type="radio" 
                                               name="<%= cats[i] %>" value="<%= pName %>" 
                                               data-price="<%= price %>" data-socket="<%= socket %>" 
                                               style="font-size: 1.2rem;" <%= isChecked %>
                                               onclick="handlePartClick(this)">
                                        
                                        <div class="part-img-box">
                                            <% if(img != null && !img.equals("")) { %>
                                                <img src="uploads/<%= img %>" class="part-img">
                                            <% } else { %> No Img <% } %>
                                        </div>
                                        <div class="flex-grow-1">
                                            <h6 class="mb-0 fw-bold"><%= pName %></h6>
                                            <% if(!socket.equals("")) { %><small class="badge bg-light text-dark border"><%= socket %></small><% } %>
                                            <small class="text-secondary d-block mb-1" style="font-size: 0.75rem;"><%= desc %></small>
                                        </div>
                                        <div class="text-end"><h5 class="text-primary fw-bold mb-0"><%= String.format("%,d", price) %>원</h5></div>
                                    </label>
                                <%  } 
                                    } catch(Exception e) { e.printStackTrace(); } 
                                    finally { if(rs!=null) rs.close(); if(pstmt!=null) pstmt.close(); } 
                                %>
                            </div></div>
                        </div>
                    </div>
                    <% } %>
                </div> 
            </div>

            <div class="col-md-3">
                <div class="card shadow border-primary sticky-summary">
                    <div class="card-header bg-primary text-white fw-bold text-center py-3">
                        <i class="bi bi-cart-check"></i> 현재 견적서
                    </div>
                    <div class="card-body bg-white">
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-secondary">견적 제목</label>
                            <input type="text" name="title" class="form-control form-control-sm" placeholder="예: 게임용 본체 견적" required>
                        </div>
                        
                        <table class="table table-sm table-borderless small">
                            <colgroup><col width="30%"><col width="70%"></colgroup>
                            <tr><th class="text-secondary">CPU</th><td class="text-end" id="result-cpu">-</td></tr>
                            <tr><th class="text-secondary">메인보드</th><td class="text-end" id="result-mb">-</td></tr>
                            <tr><th class="text-secondary">RAM</th><td class="text-end" id="result-ram">-</td></tr>
                            <tr><th class="text-secondary">VGA</th><td class="text-end" id="result-vga">-</td></tr>
                            <tr><th class="text-secondary">SSD</th><td class="text-end" id="result-ssd">-</td></tr>
                            <tr><th class="text-secondary">HDD</th><td class="text-end" id="result-hdd">-</td></tr>
                            <tr><th class="text-secondary">파워</th><td class="text-end" id="result-power">-</td></tr>
                        </table>
                        
                        <hr class="my-2">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <span class="fw-bold">총 합계</span>
                            <div class="text-danger fw-bold"><span class="h4 mb-0" id="total-price-view">0</span><span>원</span></div>
                            <input type="hidden" name="total_price" id="total-price-input" value="0">
                            <input type="hidden" name="compatible_yn" id="compatible-yn" value="N">
                        </div>
                        
                        <div id="compat-alert" class="alert alert-secondary text-center p-2 mb-2 small" role="alert">
                            <i class="bi bi-question-circle"></i> 호환성이 검사되지 않은 견적입니다.
                        </div>

                        <div class="d-grid gap-2 mb-2">
                            <button type="button" class="btn btn-warning fw-bold text-dark" onclick="checkCompatibility()">
                                <i class="bi bi-check-circle-fill"></i> 호환성 검사
                            </button>
                        </div>

                        <div class="d-grid gap-2">
                            <button type="submit" id="btn-save" class="btn btn-primary fw-bold py-2">
                                <i class="bi bi-save"></i> 견적 저장하기
                            </button>
                            <button type="button" class="btn btn-light btn-sm text-muted" onclick="resetEstimate()">초기화</button>
                        </div>
                    </div>
                </div>
            </div>

        </div> </form>
    </div>

    <jsp:include page="footer.jsp" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        var lastChecked = {};

        window.onload = function() {
            var allRadios = document.querySelectorAll('input[type="radio"]');
            for(var i=0; i<allRadios.length; i++) {
                if(allRadios[i].checked) {
                    lastChecked[allRadios[i].name] = allRadios[i];
                }
            }
            updateTotal();
            
            const urlParams = new URLSearchParams(window.location.search);
            const category = urlParams.get('category');

            if (category) {
                const tabLink = document.querySelector('a[href="#tab-' + category + '"]');
                
                if (tabLink) {
                    tabLink.click();
                }
            }
        }

        function handlePartClick(radio) {
            var category = radio.name;
            if (lastChecked[category] === radio) {
                radio.checked = false;
                lastChecked[category] = null;
                updateSession(category, ""); 
            } else {
                lastChecked[category] = radio;
                updateSession(category, radio.value);
            }
            updateTotal();
        }

        function updateSession(category, pName) {
            fetch('update_session.jsp', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8' },
                body: 'category=' + category + '&pname=' + encodeURIComponent(pName)
            });
        }

        function updateTotal() {
            var total = 0;
            var categories = ['cpu', 'mb', 'ram', 'vga', 'ssd', 'hdd', 'power'];

            for(var i=0; i<categories.length; i++) {
                var cat = categories[i];
                var selected = document.querySelector('input[name="' + cat + '"]:checked');
                var resultElem = document.getElementById('result-' + cat);
                
                if (selected) {
                    var price = parseInt(selected.getAttribute('data-price')) || 0;
                    total += price;

                    if(resultElem) {
                        resultElem.innerHTML = selected.value + '<br><span class="text-muted small" style="font-size:0.8em">' + price.toLocaleString() + '원</span>';
                        resultElem.classList.add('text-primary', 'fw-bold');
                    }
                } else {
                    if(resultElem) {
                        resultElem.innerText = "-";
                        resultElem.classList.remove('text-primary', 'fw-bold');
                    }
                }
            }

            var totalView = document.getElementById('total-price-view');
            var totalInput = document.getElementById('total-price-input');
            if(totalView) totalView.innerText = total.toLocaleString();
            if(totalInput) totalInput.value = total;

            document.getElementById('compatible-yn').value = "N";
            var alertBox = document.getElementById('compat-alert');
            if(alertBox) {
                alertBox.className = "alert alert-secondary text-center p-2 mb-2 small";
                alertBox.innerHTML = "<i class='bi bi-question-circle'></i> 호환성이 검사되지 않은 견적입니다.";
            }
        }

        function checkCompatibility() {
            var cpu = document.querySelector('input[name="cpu"]:checked');
            var mb = document.querySelector('input[name="mb"]:checked');
            var alertBox = document.getElementById('compat-alert');
            var hiddenYn = document.getElementById('compatible-yn');

            if (!cpu || !mb) {
                alert("CPU와 메인보드를 모두 선택해야 검사할 수 있습니다.");
                return;
            }

            var cpuSocket = cpu.getAttribute('data-socket');
            var mbSocket = mb.getAttribute('data-socket');

            if (cpuSocket === mbSocket) {
                alertBox.className = "alert alert-success text-center p-2 mb-2 small";
                alertBox.innerHTML = "<i class='bi bi-check-circle-fill'></i> 호환성 검사된 견적입니다.";
                hiddenYn.value = "Y"; 
            } else {
                alertBox.className = "alert alert-danger text-center p-2 mb-2 small";
                alertBox.innerHTML = "<i class='bi bi-exclamation-triangle-fill'></i> 호환 실패! 소켓 불일치";
                hiddenYn.value = "N";
                alert("소켓 규격이 서로 다릅니다.\n(CPU: " + cpuSocket + " vs MB: " + mbSocket + ")");
            }
        }

        function resetEstimate() {
            var allRadios = document.querySelectorAll('input[type="radio"]');
            for(var i=0; i<allRadios.length; i++) {
                allRadios[i].checked = false;
            }
            lastChecked = {};
            
            var categories = ['cpu', 'mb', 'ram', 'vga', 'ssd', 'hdd', 'power'];
            for(var i=0; i<categories.length; i++) {
                updateSession(categories[i], "");
                
                var resultElem = document.getElementById('result-' + categories[i]);
                if(resultElem) {
                    resultElem.innerText = "-";
                    resultElem.classList.remove('text-primary', 'fw-bold');
                }
            }
            
            document.getElementById('total-price-view').innerText = "0";
            document.getElementById('total-price-input').value = "0";

            document.getElementById('compatible-yn').value = "N";
            var alertBox = document.getElementById('compat-alert');
            if(alertBox) {
                alertBox.className = "alert alert-secondary text-center p-2 mb-2 small";
                alertBox.innerHTML = "<i class='bi bi-question-circle'></i> 호환성이 검사되지 않은 견적입니다.";
            }
        }
    </script>
</body>
</html>