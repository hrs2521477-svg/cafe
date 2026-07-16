<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>注文確認</title>
    <link rel="stylesheet" type="text/css" href="/css/cart.css">
</head>
<body>
    <div class="cart-container">
        <h1>📋 今回の注文内容（未送信）</h1>
        <div id="cartList"></div>
        <div class="total-section">
            <span>合計金額</span>
            <span>¥<span id="cartTotal">0</span></span>
        </div>
        <div class="btn-group">
            <button id="sendOrderBtn" class="btn-confirm" onclick="submitOrder()">厨房へ注文を送信する</button>
            <a href="/menu" class="btn-back">← メニューに戻って追加する</a>
        </div>
    </div>

    <script>
        let cart = JSON.parse(localStorage.getItem('cafe_cart')) || {};
        let orderHistory = JSON.parse(localStorage.getItem('cafe_order_history')) || {};

        function displayCart() {
            const cartList = document.getElementById('cartList');
            let total = 0; let hasItems = false;
            cartList.innerHTML = '';
            for (let name in cart) {
                hasItems = true; let item = cart[name]; total += item.price * item.count;
                cartList.innerHTML += `<div class="cart-item"><div class="item-info"><h3>\${name}</h3><p>¥\${item.price}</p></div><div class="quantity-control"><button class="qty-btn" onclick="changeCount('\${name}', -1)">-</button><span>\${item.count}</span><button class="qty-btn" onclick="changeCount('\${name}', 1)">+</button></div></div>`;
            }
            document.getElementById('sendOrderBtn').disabled = !hasItems;
            document.getElementById('cartTotal').innerText = total;
        }
        function changeCount(name, amount) { cart[name].count += amount; if (cart[name].count <= 0) { delete cart[name]; } localStorage.setItem('cafe_cart', JSON.stringify(cart)); displayCart(); }

        function submitOrder() {
            alert('厨房へ注文を送信しました！');
            for (let name in cart) { if (orderHistory[name]) { orderHistory[name].count += cart[name].count; } else { orderHistory[name] = { price: cart[name].price, count: cart[name].count }; } }
            localStorage.setItem('cafe_order_history', JSON.stringify(orderHistory));
            localStorage.removeItem('cafe_cart');
            window.location.href = '/menu'; 
        }
        displayCart();
    </script>
</body>
</html>