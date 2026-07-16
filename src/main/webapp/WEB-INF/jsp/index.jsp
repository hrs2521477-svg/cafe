<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>カフェ注文トップ</title>
    <link rel="stylesheet" type="text/css" href="/css/index.css">
</head>
<body>
    <div class="welcome-box">
        <h1>☕ カフェ CafeDX</h1>
        <p>いらっしゃいませ！お席でのご注文へようこそ。</p>
        <button onclick="startOrder()" class="start-btn" id="startBtn">注文を開始する</button>
    </div>
    <a href="/staff" class="staff-link">従業員用画面 ➡</a>

    <script>
        window.onload = function() {
            let orderHistory = JSON.parse(localStorage.getItem('cafe_order_history')) || {};
            let hasHistory = Object.keys(orderHistory).length > 0;
            if (hasHistory) {
                document.getElementById('startBtn').innerText = '注文を再開する';
                document.getElementById('startBtn').style.backgroundColor = '#ffa502';
                document.getElementById('startBtn').style.boxShadow = '0 6px 0 #b37400';
            }
        };
        function startOrder() { window.location.href = '/menu'; }
    </script>
</body>
</html>