<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <title>Мої замовлення</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; color: #333; }
        nav { background: #1a1a2e; padding: 0 2rem; display: flex; align-items: center; justify-content: space-between; height: 60px; }
        nav .brand { font-size: 1.4rem; font-weight: 700; color: #ffffff; text-decoration: none; }
        nav .nav-links { display: flex; gap: 1.5rem; align-items: center; }
        nav a { color: #ccc; text-decoration: none; font-size: .95rem; }
        nav a:hover { color: #2196F3; }
        .cart-badge { background: #2196F3; color: #fff; border-radius: 50%; padding: 2px 7px; font-size: .75rem; margin-left: 3px; }
        main { max-width: 860px; margin: 2rem auto; padding: 0 1rem; }
        footer { text-align: center; padding: 2rem; color: #888; font-size: .85rem; border-top: 1px solid #ddd; }
        .btn { display: inline-block; padding: .45rem 1rem; border-radius: 6px; border: none; cursor: pointer; font-size: .85rem; text-decoration: none; }
        .btn-primary { background: #2196F3; color: #fff; }
        h1 { font-size: 1.6rem; font-weight: 700; color: #1a1a2e; margin-bottom: 1.5rem; }
        .alert-success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; border-radius: 8px; padding: .8rem 1.2rem; margin-bottom: 1rem; }
        .order-card { background: #fff; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,.07); margin-bottom: 1.2rem; overflow: hidden; }
        .order-header { background: #1a1a2e; color: #fff; padding: 1rem 1.5rem; display: flex; justify-content: space-between; align-items: center; }
        .order-id { font-weight: 700; }
        .order-date { font-size: .85rem; color: #aaa; }
        .order-status { font-size: .8rem; padding: .3rem .8rem; border-radius: 20px; font-weight: 600; }
        .status-PENDING { background: #fff3cd; color: #856404; }
        .status-CONFIRMED { background: #d1ecf1; color: #0c5460; }
        .status-SHIPPED { background: #cce5ff; color: #004085; }
        .status-DELIVERED { background: #d4edda; color: #155724; }
        .status-CANCELLED { background: #f8d7da; color: #721c24; }
        .order-body { padding: 1.2rem 1.5rem; }
        .order-item-row { display: flex; justify-content: space-between; padding: .4rem 0; border-bottom: 1px solid #f5f5f5; font-size: .9rem; }
        .order-total-row { margin-top: 1rem; text-align: right; font-weight: 700; color: #2196F3; }
        .order-addr { font-size: .85rem; color: #888; margin-top: .5rem; }
        .empty { text-align: center; padding: 4rem; background: #fff; border-radius: 12px; }
        .empty .icon { font-size: 3.5rem; margin-bottom: 1rem; }
        .empty p { color: #888; margin-bottom: 1.5rem; }
    </style>
</head>
<body>
<nav>
    <a href="${contextPath}/" class="brand">📱 PhoneStore</a>
    <div class="nav-links">
        <a href="${contextPath}/">Головна</a>
        <a href="${contextPath}/catalog">Каталог</a>
        <a href="${contextPath}/cart">🛒 Кошик <span class="cart-badge">${cartItemCount!0}</span></a>
        <a href="${contextPath}/my-orders">Мої замовлення</a>
        <a href="${contextPath}/user/profile">${currentUserName!"Профіль"}</a>
        <a href="${contextPath}/user/logout">Вийти</a>
    </div>
</nav>

<main>
    <h1>📋 Мої замовлення</h1>

    <#if RequestParameters.success??>
        <div class="alert-success">✅ Замовлення успішно оформлено!</div>
    </#if>

    <#if orders?has_content>
        <#list orders as order>
            <div class="order-card">
                <div class="order-header">
                    <div>
                        <div class="order-id">Замовлення #${order.id}</div>
                        <div class="order-date">${order.createdAt?string("dd.MM.yyyy HH:mm")}</div>
                    </div>
                    <span class="order-status status-${order.status}">
                        <#switch order.status>
                            <#case "PENDING">⏳ Очікує<#break>
                            <#case "CONFIRMED">✓ Підтверджено<#break>
                            <#case "SHIPPED">🚚 В дорозі<#break>
                            <#case "DELIVERED">✅ Доставлено<#break>
                            <#case "CANCELLED">✕ Скасовано<#break>
                            <#default>${order.status}
                        </#switch>
                    </span>
                </div>
                <div class="order-body">
                    <#list order.items as item>
                        <div class="order-item-row">
                            <span>${item.phone.fullName} × ${item.quantity}</span>
                            <span>${item.subtotal} грн</span>
                        </div>
                    </#list>
                    <div class="order-total-row">Разом: ${order.totalPrice} грн</div>
                    <#if order.shippingAddress?has_content>
                        <div class="order-addr">📍 ${order.shippingAddress}</div>
                    </#if>
                </div>
            </div>
        </#list>
    <#else>
        <div class="empty">
            <div class="icon">📦</div>
            <h2 style="margin-bottom:.5rem;">Замовлень ще немає</h2>
            <p>Оформіть перше замовлення прямо зараз</p>
            <a href="${contextPath}/catalog" class="btn btn-primary">Перейти до каталогу</a>
        </div>
    </#if>
</main>

<footer>&copy; 2026 PhoneStore. Всі права захищено.</footer>
</body>
</html>
