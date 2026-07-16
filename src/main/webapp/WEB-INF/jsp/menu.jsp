<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>カフェ注文メニュー</title>
    <link rel="stylesheet" type="text/css" href="/css/menu.css">
</head>
<body>
    <div class="header-bar">
        <h1>☕ カフェ 注文メニュー (DX試作版)</h1>
        <button class="nav-btn" onclick="openHistoryModal()">予約確認・お会計</button>
    </div>
    <button id="backBtn" class="back-btn" onclick="resetPage()">← もどる</button>
    
    <div class="main-layout">
        <div class="menu-side">
            <div id="categoryContainer" class="category-container">
                <button class="category-btn btn-drink" onclick="filterCategory('DRINK')">ドリンク</button>
                <button class="category-btn btn-food" onclick="filterCategory('FOOD')">フード</button>
                <button class="category-btn btn-sweet" onclick="filterCategory('DESSERT')">スイーツ</button>
            </div>
            
			<div class="menu-container">

			    <c:forEach var="menu" items="${menus}">
			
			        <div class="menu-item hidden"
			             data-category="${menu.category}">
			
			            <h3>${menu.name}</h3>
			
			            <p class="price">
			                ¥${menu.price}
			            </p>
			
			            <button class="add-cart"
			                onclick="addToCart('${menu.name}', ${menu.price})">
			                カートに入れる
			            </button>
			
			        </div>
			
			    </c:forEach>
			
			</div>
        </div>
    </div>

    <div id="cartBar" class="footer-cart-bar">
        <div>未送信の注文: <span id="cartCount">0</span>点</div>
        <a href="/cart" class="view-cart-btn">注文確認へ進む →</a>
    </div>

    <div id="historyModal" class="modal-overlay">
        <div class="modal-container">
            <h2>📋 これまでの注文履歴</h2>
            <div id="modalHistoryList" class="modal-history-list"></div>
            <div class="modal-total">
                <span>合計金額（お会計分）</span>
                <span>¥<span id="modalHistoryTotalPrice">0</span></span>
            </div>
            <div class="modal-btn-group">
                <button class="m-btn m-btn-back" onclick="closeHistoryModal()">戻る</button>
                <button id="modalPayBtn" class="m-btn m-btn-pay" onclick="openConfirm('pay')">お会計</button>
                <button class="m-btn m-btn-call" onclick="openConfirm('call')">店員呼び出し</button>
            </div>
        </div>
    </div>

    <div id="alertPopupOverlay" class="alert-popup-overlay">
        <div class="alert-popup">
            <p id="alertMessage"></p>
            <div class="alert-btn-group">
                <button class="alert-btn alert-btn-back" onclick="closeConfirm()">戻る</button>
                <button class="alert-btn alert-btn-go" onclick="executeAction()">進める</button>
            </div>
        </div>
    </div>

    <script>
        let cart = JSON.parse(localStorage.getItem('cafe_cart')) || {};
        let orderHistory = JSON.parse(localStorage.getItem('cafe_order_history')) || {};
        let currentAction = ""; 
        
        function filterCategory(category) {

            console.log("クリック:", category);

            const container =
                document.getElementById('categoryContainer');

            console.log(container);

            container.classList.add('minimized');

            console.log(
                "追加直後",
                container.className
            );

            setTimeout(() => {
                console.log(
                    "1秒後",
                    container.className
                );
            }, 1000);

            document.getElementById('backBtn')
                .classList.add('show');

            const items = document.querySelectorAll('.menu-item');

            items.forEach(item => {

                console.log(
                    item.getAttribute('data-category')
                );

                if (item.getAttribute('data-category') === category) {

                    item.classList.remove('hidden');

                    setTimeout(() => {
                        item.classList.add('show');
                    }, 50);

                } else {

                    item.classList.add('hidden');
                    item.classList.remove('show');
                }
            });
        }

        function resetPage() {
            document.getElementById('categoryContainer').classList.remove('minimized');
            document.getElementById('backBtn').classList.remove('show');
            document.querySelectorAll('.menu-item').forEach(item => { item.classList.add('hidden'); item.classList.remove('show'); });
        }
        function addToCart(name, price) {
            if (cart[name]) { cart[name].count++; } else { cart[name] = { price: price, count: 1 }; }
            localStorage.setItem('cafe_cart', JSON.stringify(cart));
            updateCartBar();
        }
        function updateCartBar() {
            const cartBar = document.getElementById('cartBar');
            let totalCount = 0;
            for (let name in cart) { totalCount += cart[name].count; }
            if (totalCount > 0) { document.getElementById('cartCount').innerText = totalCount; cartBar.classList.add('show'); } else { cartBar.classList.remove('show'); }
        }
        function openHistoryModal() {
            const list = document.getElementById('modalHistoryList');
            list.innerHTML = ''; let total = 0; let hasItems = false;
            for (let name in orderHistory) {
                hasItems = true; let item = orderHistory[name]; total += item.price * item.count;
                list.innerHTML += `<div class="modal-history-item"><div><strong>\${name}</strong><br><span style="color:#b22222; font-weight:bold;">¥\${item.price}</span></div><div><span style="font-size:16px; font-weight:bold; color:#5c4033;">\${item.count} 点</span></div></div>`;
            }
            if (!hasItems) {
                list.innerHTML = '<p style="text-align:center; color:#888; margin-top:100px;">まだ何も注文していません</p>';
                document.getElementById('modalPayBtn').disabled = true; document.getElementById('modalPayBtn').style.backgroundColor = '#ccc';
            } else { document.getElementById('modalPayBtn').disabled = false; document.getElementById('modalPayBtn').style.backgroundColor = '#b22222'; }
            document.getElementById('modalHistoryTotalPrice').innerText = total;
            document.getElementById('historyModal').classList.add('open');
        }
        /* ※ JSP内でJavaScriptのバッククォート「`」を使用する際、EL式と誤認されるのを防ぐためドルマークをエスケープしています */
        function closeHistoryModal() { document.getElementById('historyModal').classList.remove('open'); }
        function openConfirm(type) { currentAction = type; document.getElementById('alertMessage').innerText = type === 'pay' ? 'お会計しますか？' : '店員を呼び出しますか？'; document.getElementById('alertPopupOverlay').classList.add('open'); }
        function closeConfirm() { document.getElementById('alertPopupOverlay').classList.remove('open'); }
        function executeAction() {
            closeConfirm();
            if (currentAction === 'pay') {
                alert('お会計リクエストを送信しました。伝票を持ってレジまでお越しください。');
                orderHistory = {}; localStorage.removeItem('cafe_order_history'); closeHistoryModal(); resetPage();
            } else if (currentAction === 'call') { alert('店員を呼び出しています。少々お待ちください。'); }
        }

        updateCartBar();
    </script>
</body>
</html>