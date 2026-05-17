<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <title>${title!"Каталог"}</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; color: #333; }
        nav { background: #1a1a2e; padding: 0 2rem; display: flex; align-items: center; justify-content: space-between; height: 60px; }
        nav .brand { font-size: 1.4rem; font-weight: 700; color: #ffffff; text-decoration: none; }
        nav .nav-links { display: flex; gap: 1.5rem; align-items: center; }
        nav a { color: #ccc; text-decoration: none; font-size: .95rem; }
        nav a:hover { color: #2196F3; }
        .cart-badge { background: #2196F3; color: #fff; border-radius: 50%; padding: 2px 7px; font-size: .75rem; margin-left: 3px; }
        footer { text-align: center; padding: 2rem; color: #888; font-size: .85rem; border-top: 1px solid #ddd; }
        .btn { display: inline-block; padding: .55rem 1.2rem; border-radius: 6px; border: none; cursor: pointer; font-size: .9rem; text-decoration: none; transition: background .2s; }
        .btn-primary { background: #2196F3; color: #fff; }
        .btn-primary:hover { background: #1976D2; }
        .btn-outline { background: transparent; border: 2px solid #2196F3; color: #2196F3; }
        .btn-outline:hover { background: #2196F3; color: #fff; }
        .phone-card { background: #fff; border-radius: 10px; box-shadow: 0 2px 8px rgba(0,0,0,.08); overflow: hidden; transition: transform .2s; }
        .phone-card:hover { transform: translateY(-4px); }
        .card-img { width: 100%; height: 180px; object-fit: cover; background: #eee; display: flex; align-items: center; justify-content: center; font-size: 3.5rem; }
        .card-body { padding: 1rem; }
        .card-title { font-size: .95rem; font-weight: 600; margin-bottom: .3rem; }
        .card-price { color: #2196F3; font-size: 1.05rem; font-weight: 700; margin-bottom: .8rem; }
        .grid-3 { display: grid; grid-template-columns: repeat(auto-fill, minmax(220px,1fr)); gap: 1.2rem; }
        .page-wrap { max-width: 1200px; margin: 2rem auto; padding: 0 1rem; display: grid; grid-template-columns: 220px 1fr; gap: 2rem; }
        .sidebar { background: #fff; border-radius: 10px; padding: 1.5rem; box-shadow: 0 2px 8px rgba(0,0,0,.06); height: fit-content; }
        .sidebar h3 { font-size: 1rem; font-weight: 700; margin-bottom: 1rem; color: #1a1a2e; }
        .sidebar a { display: block; padding: .4rem 0; color: #555; text-decoration: none; font-size: .9rem; border-bottom: 1px solid #f0f0f0; }
        .sidebar a:hover, .sidebar a.active { color: #2196F3; font-weight: 600; }
        .search-bar { display: flex; gap: .5rem; margin-bottom: 1.5rem; }
        .search-bar input { flex: 1; padding: .55rem .8rem; border: 1px solid #ccc; border-radius: 6px; font-size: .95rem; }
        .search-bar input:focus { outline: none; border-color: #2196F3; }
        .catalog-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 1rem; }
        .catalog-header h1 { font-size: 1.4rem; font-weight: 700; color: #1a1a2e; }
        .count-label { color: #888; font-size: .9rem; }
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

<div class="page-wrap">
    <aside class="sidebar">
        <h3>Бренди</h3>
        <a href="${contextPath}/catalog" <#if !(currentBrand?has_content)>class="active"</#if>>Всі бренди</a>
        <#if brands?has_content>
            <#list brands as brand>
                <a href="${contextPath}/catalog?brand=${brand}"
                   <#if currentBrand?? && currentBrand == brand>class="active"</#if>>${brand}</a>
            </#list>
        </#if>
    </aside>

    <div>
        <div class="catalog-header">
            <h1>Каталог телефонів</h1>
            <span class="count-label">${phones?size} товарів</span>
        </div>

        <form method="get" action="${contextPath}/catalog" class="search-bar">
            <input type="text" name="q" placeholder="Пошук за назвою або брендом..."
                   value="${searchQuery!}">
            <button type="submit" class="btn btn-primary">Пошук</button>
        </form>

        <#if phones?has_content>
            <div class="grid-3">
                <#list phones as phone>
                    <div class="phone-card">
                       <div class="card-img" style="background:#1a1a2e;display:flex;align-items:center;justify-content:center;flex-direction:column;gap:.5rem;">
                           <span style="font-size:2rem;">📱</span>
                           <span style="color:#fff;font-size:.85rem;font-weight:600;text-align:center;padding:0 .5rem;">${phone.fullName}</span>
                       </div>
                        <div class="card-body">
                            <div class="card-title">${phone.fullName}</div>
                            <div class="card-price">${phone.price} грн</div>
                            <a href="${contextPath}/phone/${phone.id}" class="btn btn-outline"
                               style="width:100%;text-align:center;margin-bottom:.5rem;display:block;">Детальніше</a>
                            <form method="post" action="${contextPath}/cart/add">
                                <input type="hidden" name="phoneId" value="${phone.id}">
                                <input type="hidden" name="quantity" value="1">
                                <button type="submit" class="btn btn-primary" style="width:100%;">🛒 В кошик</button>
                            </form>
                        </div>
                    </div>
                </#list>
            </div>
        <#else>
            <p style="color:#888;text-align:center;margin-top:3rem;font-size:1.1rem;">Нічого не знайдено.</p>
        </#if>
    </div>
</div>

<footer>&copy; 2026 PhoneStore. Всі права захищено.</footer>
</body>
</html>