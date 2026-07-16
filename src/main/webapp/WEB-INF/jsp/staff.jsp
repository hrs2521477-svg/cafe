<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>従業員管理システム - CafeDX</title>
    <link rel="stylesheet" type="text/css" href="/css/staff.css">
</head>
<body>
    <div id="loginCard" class="login-card">
        <h1>CafeDX Staff</h1>
        <p>内部管理システムログイン</p>
        <div class="input-group">
            <label for="staffId">従業員ID</label>
            <input type="text" id="staffId" placeholder="IDを入力してください（空欄でも可）">
        </div>
        <div class="input-group">
            <label for="password">パスワード</label>
            <input type="password" id="password" placeholder="••••••••">
        </div>
        <button class="login-btn" onclick="handleLogin()">ログイン</button>
    </div>

    <div id="dashboardContainer" class="dashboard-container">
        <div class="dashboard-header">
            <h2>CafeDX 統括管理ボード <span>STAFF MODE</span></h2>
            <button class="logout-btn" onclick="handleLogout()">ログアウト</button>
        </div>
        
        <div class="menu-grid">
            <div id="tab-orders" class="menu-card active" onclick="switchTab('orders')">📋 予約確認画面</div>
            <div id="tab-stock" class="menu-card" onclick="switchTab('stock')">📦 在庫確認</div>
            <div id="tab-sales" class="menu-card" onclick="switchTab('sales')">📊 売上確認</div>
        </div>
        
        <div class="content-panel">
            <div id="panel-orders" class="panel-section active">
                <div class="order-system-layout">
                    <div>
                        <h3 class="column-title">注文受け取りメニュー <span class="badge" id="receivedCount">0</span></h3>
                        <div class="order-list" id="receivedList"></div>
                    </div>
                    <div>
                        <h3 class="column-title">お届け完了メニュー <span class="badge" id="completedCount">0</span></h3>
                        <div class="order-list" id="completedList"></div>
                    </div>
                </div>
            </div>
            <div id="panel-stock" class="panel-section">
                <h3>📦 現在の在庫状況</h3>
                <p style="color:#57606a;"></p>
                <div id="stockArea">
				    <c:forEach var="item"
				        items="${makeCounts}">
				
				        <div>
				            ${item.key}
				            あと
				            ${item.value}
				            個
				        </div>
				
				    </c:forEach>
				</div>
            </div>
            <div id="panel-sales" class="panel-section">
                <h3>📊 本日のリアルタイム売上</h3>
                <p style="color:#57606a;"></p>
            </div>
        </div>
        <div class="footer-area"><a href="/" class="back-to-customer">← お客様用トップ画面に戻る</a></div>
    </div>

    <script>
    	let staffOrders = [];

        function handleLogin() {
            document.getElementById('loginCard').style.display = 'none';
            document.getElementById('dashboardContainer').classList.add('show');
            syncCustomerOrders(); renderOrders(); setInterval(syncCustomerOrders, 1000);
        }
        function handleLogout() { document.getElementById('dashboardContainer').classList.remove('show'); setTimeout(() => { document.getElementById('loginCard').style.display = 'block'; }, 300); }
        function switchTab(tabName) {
            document.querySelectorAll('.menu-card').forEach(c => c.classList.remove('active'));
            document.querySelectorAll('.panel-section').forEach(p => p.classList.remove('active'));
            document.getElementById(`tab-\${tabName}`).classList.add('active');
            document.getElementById(`panel-\${tabName}`).classList.add('active');
        }
        function syncCustomerOrders() {
            let customerHistory = JSON.parse(localStorage.getItem('cafe_order_history')) || {};
            let isUpdated = false;
            for (let name in customerHistory) {
                let exists = staffOrders.some(o => o.name === name);
                if (!exists) {
                    staffOrders.push({ id: Date.now() + Math.random(), name: name, count: customerHistory[name].count, status: 'received' });
                    isUpdated = true;
                } else {
                    let target = staffOrders.find(o => o.name === name && o.status === 'received');
                    if(target && target.count !== customerHistory[name].count) { target.count = customerHistory[name].count; isUpdated = true; }
                }
            }
            if (isUpdated) { localStorage.setItem('cafe_staff_orders', JSON.stringify(staffOrders)); renderOrders(); }
        }
        function renderOrders() {
            const receivedList = document.getElementById('receivedList');
            const completedList = document.getElementById('completedList');
            receivedList.innerHTML = ''; completedList.innerHTML = '';
            let rCount = 0; let cCount = 0;

            staffOrders.forEach(order => {
                let itemHtml = `<div class="order-item \${order.status === 'canceled' ? 'canceled' : ''}"><div class="order-info"><strong>\${order.name}</strong><br><span>数量: \${order.count} 点</span></div>\${order.status === 'received' ? `<div class="action-btns"><button class="btn-done" onclick="completeOrder(\${order.id})">完了</button><button class="btn-cancel" onclick="cancelOrder(\${order.id})">取消</button></div>` : order.status === 'canceled' ? `<div class="action-btns"><button disabled>取消済み</button></div>` : `<div class="action-btns"><button disabled style="background:#eaeef2; color:#57606a;">お届け済</button></div>`}</div>`;
                if (order.status === 'received' || order.status === 'canceled') { receivedList.innerHTML += itemHtml; if(order.status === 'received') rCount++; } 
                else if (order.status === 'completed') { completedList.innerHTML += itemHtml; cCount++; }
            });
            document.getElementById('receivedCount').innerText = rCount; document.getElementById('completedCount').innerText = cCount;
        }
        async function completeOrder(id) {

            let target = staffOrders.find(o => o.id === id);

            if (!target) return;

            target.status = 'completed';

            try {

            	const response =
            	    await fetch('/complete-order', {
            	        method: 'POST',
            	        headers: {
            	            'Content-Type': 'application/json'
            	        },
            	        body: JSON.stringify(target)
            	    });

            	const makeCounts =
            	    await response.json();
            	console.log(JSON.stringify(makeCounts));

            	updateStockArea(makeCounts);

            	let customerHistory =
            	    JSON.parse(
            	        localStorage.getItem(
            	            'cafe_order_history'
            	        )
            	    ) || {};

            	if (customerHistory[target.name]) {

            	    customerHistory[target.name].count -=
            	            target.count;

            	    if (customerHistory[target.name].count <= 0) {

            	        delete customerHistory[target.name];
            	    }

            	    localStorage.setItem(
            	        'cafe_order_history',
            	        JSON.stringify(customerHistory)
            	    );
            	}

            	target.status = 'completed';

            	localStorage.setItem(
            	    'cafe_staff_orders',
            	    JSON.stringify(staffOrders)
            	);

            	renderOrders();

            	

            } catch (e) {
                alert('DB登録に失敗しました');
                console.error(e);
            }
        }
        function updateStockArea(makeCounts) {

            const stockArea =
                document.getElementById("stockArea");

            stockArea.innerHTML = "";

            for (const menuName in makeCounts) {

                const div =
                    document.createElement("div");

                div.textContent =
                    menuName +
                    " あと " +
                    makeCounts[menuName] +
                    " 個";

                stockArea.appendChild(div);
            }
        }
        function cancelOrder(id) {
            let target = staffOrders.find(o => o.id === id);

            if (target) {

                let customerHistory =
                    JSON.parse(
                        localStorage.getItem(
                            'cafe_order_history'
                        )
                    ) || {};

                if (customerHistory[target.name]) {

                    customerHistory[target.name].count -=
                            target.count;

                    if (customerHistory[target.name].count <= 0) {

                        delete customerHistory[target.name];
                    }

                    localStorage.setItem(
                        'cafe_order_history',
                        JSON.stringify(customerHistory)
                    );
                }

                staffOrders =
                    staffOrders.filter(order =>
                        !(order.id === target.id)
                    );

                localStorage.setItem(
                    'cafe_staff_orders',
                    JSON.stringify(staffOrders)
                );

                renderOrders();
            }
        }
    </script>
</body>
</html>