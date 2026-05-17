<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <title>Профіль</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; }
        nav { background: #1a1a2e; padding: 0 2rem; display: flex; align-items: center; justify-content: space-between; height: 60px; }
        nav .brand { font-size: 1.4rem; font-weight: 700; color: #ffffff; text-decoration: none; }
        nav .nav-links { display: flex; gap: 1.5rem; }
        nav a { color: #ccc; text-decoration: none; font-size: .95rem; }
        nav a:hover { color: #2196F3; }
        .cart-badge { background: #2196F3; color: #fff; border-radius: 50%; padding: 2px 7px; font-size: .75rem; }
        main { max-width: 600px; margin: 3rem auto; padding: 0 1rem; }
        footer { text-align: center; padding: 2rem; color: #888; font-size: .85rem; border-top: 1px solid #ddd; margin-top: 3rem; }
        .profile-card { background: #fff; border-radius: 16px; box-shadow: 0 4px 16px rgba(0,0,0,.08); padding: 2.5rem; }
        .profile-avatar { width: 80px; height: 80px; background: #2196F3; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 2rem; color: #fff; margin: 0 auto 1.5rem; }
        .profile-name { text-align: center; font-size: 1.4rem; font-weight: 700; color: #1a1a2e; margin-bottom: .4rem; }
        .profile-email { text-align: center; color: #888; margin-bottom: 2rem; }
        .info-row { display: flex; justify-content: space-between; padding: .8rem 0; border-bottom: 1px solid #f0f0f0; font-size: .95rem; }
        .info-label { color: #888; }
        .info-value { font-weight: 600; }
        .btn { display: inline-block; padding: .6rem 1.4rem; border-radius: 8px; border: 2px solid; cursor: pointer; font-size: .9rem; text-decoration: none; }
        .btn-outline { border-color: #2196F3; color: #2196F3; background: transparent; }
        .btn-outline:hover { background: #2196F3; color: #fff; }
        .btn-danger { border-color: #dc3545; color: #dc3545; background: transparent; }
        .btn-danger:hover { background: #dc3545; color: #fff; }
        .actions { display: flex; gap: 1rem; margin-top: 1.5rem; }
    </style>
</head>
<body>
<nav>
    <a href="${contextPath}/" class="brand">📱 PhoneStore</a>
    <div class="nav-links">
        <a href="${contextPath}/catalog">Каталог</a>
        <a href="${contextPath}/cart">🛒 Кошик <span class="cart-badge">${cartItemCount!0}</span></a>
        <a href="${contextPath}/my-orders">Мої замовлення</a>
        <a href="${contextPath}/user/logout">Вийти</a>
    </div>
</nav>

<main>
    <div class="profile-card">
        <div class="profile-avatar">👤</div>
        <div class="profile-name">${currentUserName!"Користувач"}</div>
        <div class="profile-email">${currentUserEmail!""}</div>

        <div class="info-row">
            <span class="info-label">Роль</span>
            <span class="info-value">
                <#if currentUserRole == "ADMIN">👑 Адміністратор<#else>🛍️ Покупець</#if>
            </span>
        </div>
        <div class="info-row">
            <span class="info-label">ID</span>
            <span class="info-value">#${currentUserId!"—"}</span>
        </div>

        <div class="actions">
            <a href="${contextPath}/my-orders" class="btn btn-outline">Мої замовлення</a>
            <a href="${contextPath}/user/logout" class="btn btn-danger">Вийти</a>
        </div>
    </div>
</main>

<footer>&copy; 2026 PhoneStore. Всі права захищено.</footer>
</body>
</html>