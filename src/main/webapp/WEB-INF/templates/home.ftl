<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <title>${title!"PhoneStore"}</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; color: #333; }
        nav { background: #1a1a2e; padding: 0 2rem; display: flex; align-items: center; justify-content: space-between; height: 60px; }
        nav .brand { font-size: 1.4rem; font-weight: 700; color: #ffffff; text-decoration: none; }
        nav .nav-links { display: flex; gap: 1.5rem; align-items: center; }
        nav a { color: #ccc; text-decoration: none; font-size: .95rem; }
        nav a:hover { color: #2196F3; }
        .cart-badge { background: #2196F3; color: #fff; border-radius: 50%; padding: 2px 7px; font-size: .75rem; margin-left: 3px; }
        main { max-width: 1200px; margin: 2rem auto; padding: 0 1rem; }
        footer { text-align: center; padding: 2rem; color: #888; font-size: .85rem; margin-top: 3rem; border-top: 1px solid #ddd; }
        .btn { display: inline-block; padding: .55rem 1.2rem; border-radius: 6px; border: none; cursor: pointer; font-size: .9rem; text-decoration: none; transition: background .2s; }
        .btn-primary { background: #2196F3; color: #fff; }
        .btn-primary:hover { background: #1976D2; }
        .btn-outline { background: transparent; border: 2px solid #2196F3; color: #2196F3; }
        .btn-outline:hover { background: #2196F3; color: #fff; }
        .phone-card { background: #fff; border-radius: 10px; box-shadow: 0 2px 8px rgba(0,0,0,.08); overflow: hidden; transition: transform .2s; }
        .phone-card:hover { transform: translateY(-4px); }
        .phone-card .card-body { padding: 1rem; }
        .card-title { font-size: 1rem; font-weight: 600; margin-bottom: .3rem; }
        .card-price { color: #2196F3; font-size: 1.1rem; font-weight: 700; margin-bottom: .8rem; }
        .grid-3 { display: grid; grid-template-columns: repeat(auto-fill, minmax(260px,1fr)); gap: 1.5rem; }
        .hero { background: linear-gradient(135deg, #1a1a2e 0%, #16213e 60%, #0f3460 100%); color: #fff; border-radius: 16px; padding: 4rem 3rem; margin-bottom: 3rem; display: flex; align-items: center; justify-content: space-between; }
        .hero-text h1 { font-size: 2.5rem; font-weight: 800; margin-bottom: 1rem; line-height: 1.2; }
        .hero-text h1 span { color: #2196F3; }
        .hero-text p { color: #aaa; font-size: 1.1rem; margin-bottom: 2rem; max-width: 480px; }
        .hero-emoji { font-size: 8rem; }
        .section-title { font-size: 1.5rem; font-weight: 700; margin-bottom: 1.5rem; color: #1a1a2e; }
        .section-title span { color: #2196F3; }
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
    <div class="hero">
        <div class="hero-text">
            <h1>Найкращі <span>смартфони</span><br>за найкращою ціною</h1>
            <p>Великий вибір телефонів від провідних брендів. Швидка доставка по всій Україні.</p>
            <a href="${contextPath}/catalog" class="btn btn-primary">Переглянути каталог</a>
            &nbsp;
            <a href="${contextPath}/user/register" class="btn btn-outline">Зареєструватись</a>
        </div>
        <div class="hero-emoji">📱</div>
    </div>

    <h2 class="section-title">Рекомендовані <span>товари</span></h2>

    <#if featuredPhones?has_content>
        <div class="grid-3">
            <#list featuredPhones as phone>
                <div class="phone-card">
                   <div style="height:200px;background:#1a1a2e;display:flex;align-items:center;justify-content:center;flex-direction:column;gap:.5rem;">
                       <span style="font-size:2rem;">📱</span>
                       <span style="color:#fff;font-size:.85rem;font-weight:600;text-align:center;padding:0 .5rem;">${phone.fullName}</span>
                   </div>
                    <div class="card-body">
                        <div class="card-title">${phone.fullName}</div>
                        <div class="card-price">${phone.price} грн</div>
                        <a href="${contextPath}/phone/${phone.id}" class="btn btn-outline" style="width:100%;text-align:center;margin-bottom:.5rem;display:block;">Детальніше</a>
                        <form method="post" action="${contextPath}/cart/add">
                            <input type="hidden" name="phoneId" value="${phone.id}">
                            <input type="hidden" name="quantity" value="1">
                            <button type="submit" class="btn btn-primary" style="width:100%;">🛒 Додати до кошика</button>
                        </form>
                    </div>
                </div>
            </#list>
        </div>
    <#else>
        <p style="color:#888;">Товари ще не додані до бази даних.</p>
    </#if>

    <div style="text-align:center;margin-top:2rem;">
        <a href="${contextPath}/catalog" class="btn btn-primary">Показати всі телефони</a>
    </div>
</main>

<footer>&copy; 2026 PhoneStore. Всі права захищено.</footer>
</body>
</html>