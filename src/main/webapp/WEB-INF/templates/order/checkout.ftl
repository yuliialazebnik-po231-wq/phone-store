<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <title>Оформлення замовлення</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; color: #333; }
        nav { background: #1a1a2e; padding: 0 2rem; display: flex; align-items: center; justify-content: space-between; height: 60px; }
        nav .brand { font-size: 1.4rem; font-weight: 700; color: #ffffff; text-decoration: none; }
        nav .nav-links { display: flex; gap: 1.5rem; }
        nav a { color: #ccc; text-decoration: none; font-size: .95rem; }
        nav a:hover { color: #2196F3; }
        .cart-badge { background: #2196F3; color: #fff; border-radius: 50%; padding: 2px 7px; font-size: .75rem; margin-left: 3px; }
        main { max-width: 860px; margin: 2rem auto; padding: 0 1rem; display: grid; grid-template-columns: 1fr 320px; gap: 2rem; }
        footer { text-align: center; padding: 2rem; color: #888; font-size: .85rem; border-top: 1px solid #ddd; }
        .btn { display: block; width: 100%; padding: .75rem; border: none; border-radius: 8px; cursor: pointer; font-size: 1rem; font-weight: 600; text-align: center; text-decoration: none; }
        .btn-primary { background: #2196F3; color: #fff; }
        .btn-primary:hover { background: #1976D2; }
        .card { background: #fff; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,.08); padding: 1.5rem; height: fit-content; }
        .card h2 { font-size: 1.1rem; font-weight: 700; margin-bottom: 1.2rem; color: #1a1a2e; }
        .form-group { margin-bottom: 1rem; }
        .form-group label { display: block; margin-bottom: .4rem; font-weight: 500; font-size: .9rem; }
        .form-group textarea { width: 100%; padding: .6rem .8rem; border: 1px solid #ccc; border-radius: 6px; font-size: .95rem; }
        .form-group textarea:focus { outline: none; border-color: #2196F3; }
        .order-row { display: flex; justify-content: space-between; padding: .5rem 0; border-bottom: 1px solid #f0f0f0; font-size: .9rem; }
        .order-total { font-size: 1.1rem; font-weight: 800; color: #2196F3; margin-top: 1rem; text-align: right; }
        h1 { font-size: 1.5rem; font-weight: 700; color: #1a1a2e; margin-bottom: 1.5rem; grid-column: 1 / -1; }
    </style>
</head>
<body>
<nav>
    <a href="${contextPath}/" class="brand">📱 PhoneStore</a>
    <div class="nav-links">
        <a href="${contextPath}/catalog">Каталог</a>
        <a href="${contextPath}/cart">🛒 Кошик <span class="cart-badge">${cartItemCount!0}</span></a>
        <a href="${contextPath}/user/profile">${currentUserName!"Профіль"}</a>
        <a href="${contextPath}/user/logout">Вийти</a>
    </div>
</nav>

<main>
    <h1>Оформлення замовлення</h1>

    <div>
        <form method="post" action="${contextPath}/order/confirm">
            <div class="card" style="margin-bottom:1rem;">
                <h2>📦 Адреса доставки</h2>
                <div class="form-group">
                    <label>Повна адреса</label>
                    <textarea name="shippingAddress" rows="3"
                              placeholder="Місто, вулиця, будинок, квартира..." required></textarea>
                </div>
            </div>
            <button type="submit" class="btn btn-primary">✅ Підтвердити замовлення</button>
        </form>
    </div>

    <div class="card">
        <h2>🧾 Ваше замовлення</h2>
        <#list cartItems as item>
            <div class="order-row">
                <span>${item.phoneName} × ${item.quantity}</span>
                <span>${item.subtotal} грн</span>
            </div>
        </#list>
        <div class="order-total">Разом: ${cartTotal} грн</div>
    </div>
</main>

<footer>&copy; 2026 PhoneStore. Всі права захищено.</footer>
</body>
</html>