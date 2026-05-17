<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <title>Кошик</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; color: #333; }
        nav { background: #1a1a2e; padding: 0 2rem; display: flex; align-items: center; justify-content: space-between; height: 60px; }
        nav .brand { font-size: 1.4rem; font-weight: 700; color: #ffffff; text-decoration: none; }
        nav .nav-links { display: flex; gap: 1.5rem; align-items: center; }
        nav a { color: #ccc; text-decoration: none; font-size: .95rem; }
        nav a:hover { color: #2196F3; }
        .cart-badge { background: #2196F3; color: #fff; border-radius: 50%; padding: 2px 7px; font-size: .75rem; margin-left: 3px; }
        main { max-width: 900px; margin: 2rem auto; padding: 0 1rem; }
        footer { text-align: center; padding: 2rem; color: #888; font-size: .85rem; border-top: 1px solid #ddd; }
        .btn { display: inline-block; padding: .55rem 1.2rem; border-radius: 6px; border: none; cursor: pointer; font-size: .9rem; text-decoration: none; transition: background .2s; }
        .btn-primary { background: #2196F3; color: #fff; }
        .btn-primary:hover { background: #1976D2; }
        .btn-danger { background: #dc3545; color: #fff; }
        .btn-outline { background: transparent; border: 2px solid #2196F3; color: #2196F3; }
        .btn-outline:hover { background: #2196F3; color: #fff; }
        h1 { font-size: 1.6rem; font-weight: 700; color: #1a1a2e; margin-bottom: 1.5rem; }
        .cart-table { width: 100%; background: #fff; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,.08); overflow: hidden; border-collapse: collapse; }
        .cart-table th { background: #1a1a2e; color: #fff; text-align: left; padding: 1rem; font-size: .9rem; }
        .cart-table td { padding: 1rem; border-bottom: 1px solid #f0f0f0; vertical-align: middle; }
        .cart-table tr:last-child td { border-bottom: none; }
        .item-name { font-weight: 600; }
        .item-price, .item-total { color: #2196F3; font-weight: 700; }
        .qty-form { display: flex; align-items: center; gap: .5rem; }
        .qty-form input { width: 60px; padding: .35rem; border: 1px solid #ccc; border-radius: 5px; text-align: center; }
        .cart-summary { background: #fff; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,.08); padding: 1.5rem; margin-top: 1.5rem; display: flex; justify-content: space-between; align-items: center; }
        .total-price { font-size: 1.6rem; font-weight: 800; color: #2196F3; }
        .cart-actions { display: flex; gap: 1rem; align-items: center; }
        .empty-cart { text-align: center; padding: 4rem; background: #fff; border-radius: 12px; }
        .empty-cart .icon { font-size: 4rem; margin-bottom: 1rem; }
        .empty-cart p { color: #888; margin-bottom: 1.5rem; }
    </style>
</head>
<body>
<nav>
    <a href="${contextPath}/" class="brand">📱 PhoneStore</a>
    <div class="nav-links">
        <a href="${contextPath}/">Головна</a>
        <a href="${contextPath}/catalog">Каталог</a>
        <#if isAuthenticated!false>
            <a href="${contextPath}/cart">🛒 Кошик <span class="cart-badge">${cartItemCount!0}</span></a>
            <a href="${contextPath}/my-orders">Мої замовлення</a>
            <a href="${contextPath}/user/profile">${currentUserName!"Профіль"}</a>
            <a href="${contextPath}/user/logout">Вийти</a>
        <#else>
            <a href="${contextPath}/cart">🛒 Кошик <span class="cart-badge">${cartItemCount!0}</span></a>
            <a href="${contextPath}/user/login">Вхід</a>
            <a href="${contextPath}/user/register">Реєстрація</a>
        </#if>
    </div>
</nav>

<main>
    <h1>🛒 Кошик</h1>

    <#if cartItems?has_content>
        <table class="cart-table">
            <thead>
                <tr>
                    <th>Товар</th>
                    <th>Ціна</th>
                    <th>Кількість</th>
                    <th>Сума</th>
                    <th></th>
                </tr>
            </thead>
            <tbody>
                <#list cartItems as item>
                    <tr>
                        <td class="item-name">${item.phoneName}</td>
                        <td class="item-price">${item.unitPrice} грн</td>
                        <td>
                            <form method="post" action="${contextPath}/cart/update" class="qty-form">
                                <input type="hidden" name="phoneId" value="${item.phoneId}">
                                <input type="number" name="quantity" value="${item.quantity}" min="0" max="99">
                                <button type="submit" class="btn btn-outline" style="padding:.35rem .7rem;font-size:.8rem;">↻</button>
                            </form>
                        </td>
                        <td class="item-total">${item.subtotal} грн</td>
                        <td>
                            <form method="post" action="${contextPath}/cart/remove">
                                <input type="hidden" name="phoneId" value="${item.phoneId}">
                                <button type="submit" class="btn btn-danger" style="font-size:.8rem;padding:.35rem .7rem;">✕</button>
                            </form>
                        </td>
                    </tr>
                </#list>
            </tbody>
        </table>

        <div class="cart-summary">
            <div>
                <div style="font-size:1.1rem;font-weight:600;">Загальна сума:</div>
                <div class="total-price">${cartTotal} грн</div>
            </div>
            <div class="cart-actions">
                <a href="${contextPath}/catalog" class="btn btn-outline">← Продовжити покупки</a>
                <a href="${contextPath}/order/checkout" class="btn btn-primary">Оформити замовлення →</a>
            </div>
        </div>
    <#else>
        <div class="empty-cart">
            <div class="icon">🛒</div>
            <h2 style="margin-bottom:.5rem;">Кошик порожній</h2>
            <p>Додайте товари до кошика, щоб зробити замовлення</p>
            <a href="${contextPath}/catalog" class="btn btn-primary">Перейти до каталогу</a>
        </div>
    </#if>
</main>

<footer>&copy; 2026 PhoneStore. Всі права захищено.</footer>
</body>
</html>
