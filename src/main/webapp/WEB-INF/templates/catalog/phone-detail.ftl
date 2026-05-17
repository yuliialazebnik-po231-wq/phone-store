<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <title>${title!"Телефон"}</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; color: #333; }
        nav { background: #1a1a2e; padding: 0 2rem; display: flex; align-items: center; justify-content: space-between; height: 60px; }
        nav .brand { font-size: 1.4rem; font-weight: 700; color: #ffffff; text-decoration: none; }
        nav .nav-links { display: flex; gap: 1.5rem; }
        nav a { color: #ccc; text-decoration: none; font-size: .95rem; }
        nav a:hover { color: #2196F3; }
        .cart-badge { background: #2196F3; color: #fff; border-radius: 50%; padding: 2px 7px; font-size: .75rem; margin-left: 3px; }
        main { max-width: 900px; margin: 2rem auto; padding: 0 1rem; }
        footer { text-align: center; padding: 2rem; color: #888; font-size: .85rem; border-top: 1px solid #ddd; }
        .btn { display: inline-block; padding: .65rem 1.4rem; border-radius: 6px; border: none; cursor: pointer; font-size: .95rem; text-decoration: none; transition: background .2s; }
        .btn-primary { background: #2196F3; color: #fff; }
        .btn-primary:hover { background: #1976D2; }
        .btn-outline { background: transparent; border: 2px solid #2196F3; color: #2196F3; }
        .btn-outline:hover { background: #2196F3; color: #fff; }
        .detail-card { background: #fff; border-radius: 16px; box-shadow: 0 4px 16px rgba(0,0,0,.1); overflow: hidden; display: grid; grid-template-columns: 1fr 1.2fr; }
        .detail-img { background: #f0f0f0; display: flex; align-items: center; justify-content: center; min-height: 400px; font-size: 8rem; }
        .detail-info { padding: 2.5rem; }
        .detail-brand { color: #888; font-size: .9rem; text-transform: uppercase; letter-spacing: 1px; margin-bottom: .3rem; }
        .detail-name { font-size: 1.8rem; font-weight: 800; color: #1a1a2e; margin-bottom: .5rem; }
        .detail-price { font-size: 2rem; font-weight: 700; color: #2196F3; margin-bottom: 1.5rem; }
        .specs h3 { font-size: 1rem; font-weight: 700; margin-bottom: .8rem; color: #1a1a2e; }
        .spec-row { display: flex; justify-content: space-between; padding: .4rem 0; border-bottom: 1px solid #f0f0f0; font-size: .9rem; }
        .spec-label { color: #888; }
        .spec-value { font-weight: 600; }
        .description { color: #555; line-height: 1.6; margin-bottom: 1.5rem; font-size: .95rem; }
        .stock-label { font-size: .9rem; color: #28a745; margin-bottom: 1rem; }
        .qty-row { display: flex; align-items: center; gap: 1rem; margin-bottom: 1rem; }
        .qty-row label { font-size: .9rem; font-weight: 600; }
        .qty-row input { width: 70px; padding: .4rem .6rem; border: 1px solid #ccc; border-radius: 6px; text-align: center; }
        .breadcrumb { margin-bottom: 1.5rem; font-size: .9rem; color: #888; }
        .breadcrumb a { color: #ffffff; text-decoration: none; }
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
    <div class="breadcrumb">
        <a href="${contextPath}/">Головна</a> › <a href="${contextPath}/catalog">Каталог</a> › ${phone.fullName}
    </div>

    <div class="detail-card">
        <div class="detail-img">
            <#if phone.imageUrl?has_content>
                <img src="${phone.imageUrl}" alt="${phone.fullName}" style="width:100%;height:100%;object-fit:cover;">
            <#else>
                📱
            </#if>
        </div>
        <div class="detail-info">
            <div class="detail-brand">${phone.brand}</div>
            <div class="detail-name">${phone.fullName}</div>
            <div class="detail-price">${phone.price} грн</div>

            <#if phone.description?has_content>
                <p class="description">${phone.description}</p>
            </#if>

            <div class="specs" style="margin-bottom:1.5rem;">
                <h3>Характеристики</h3>
                <#if phone.ram?has_content>
                    <div class="spec-row"><span class="spec-label">RAM</span><span class="spec-value">${phone.ram}</span></div>
                </#if>
                <#if phone.storage?has_content>
                    <div class="spec-row"><span class="spec-label">Пам'ять</span><span class="spec-value">${phone.storage}</span></div>
                </#if>
                <#if phone.display?has_content>
                    <div class="spec-row"><span class="spec-label">Екран</span><span class="spec-value">${phone.display}</span></div>
                </#if>
                <#if phone.camera?has_content>
                    <div class="spec-row"><span class="spec-label">Камера</span><span class="spec-value">${phone.camera}</span></div>
                </#if>
                <#if phone.battery?has_content>
                    <div class="spec-row"><span class="spec-label">Акумулятор</span><span class="spec-value">${phone.battery}</span></div>
                </#if>
            </div>

            <div class="stock-label">✓ В наявності: ${phone.stockQuantity!0} шт.</div>

            <form method="post" action="${contextPath}/cart/add">
                <input type="hidden" name="phoneId" value="${phone.id}">
                <div class="qty-row">
                    <label>Кількість:</label>
                    <input type="number" name="quantity" value="1" min="1" max="${phone.stockQuantity!99}">
                </div>
                <button type="submit" class="btn btn-primary">🛒 Додати до кошика</button>
            </form>
            <br>
            <a href="${contextPath}/catalog" class="btn btn-outline">← Назад до каталогу</a>
        </div>
    </div>
</main>

<footer>&copy; 2026 PhoneStore. Всі права захищено.</footer>
</body>
</html>