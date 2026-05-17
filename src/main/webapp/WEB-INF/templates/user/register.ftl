<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <title>Реєстрація</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; min-height: 100vh; display: flex; flex-direction: column; }
        nav { background: #1a1a2e; padding: 0 2rem; display: flex; align-items: center; justify-content: space-between; height: 60px; }
        nav .brand { font-size: 1.4rem; font-weight: 700; color: #ffffff; text-decoration: none; }
        nav a { color: #ccc; text-decoration: none; font-size: .95rem; }
        nav a:hover { color: #2196F3; }
        main { flex: 1; display: flex; align-items: center; justify-content: center; padding: 2rem; }
        footer { text-align: center; padding: 1.5rem; color: #888; font-size: .85rem; border-top: 1px solid #ddd; }
        .form-card { background: #fff; border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,.1); padding: 2.5rem; width: 100%; max-width: 420px; }
        .form-card h2 { font-size: 1.6rem; font-weight: 800; color: #1a1a2e; margin-bottom: .4rem; }
        .form-card p { color: #888; margin-bottom: 2rem; font-size: .95rem; }
        .form-group { margin-bottom: 1.2rem; }
        .form-group label { display: block; margin-bottom: .4rem; font-weight: 600; font-size: .9rem; }
        .form-group input { width: 100%; padding: .7rem 1rem; border: 1.5px solid #ddd; border-radius: 8px; font-size: .95rem; }
        .form-group input:focus { outline: none; border-color: #2196F3; }
        .btn { display: block; width: 100%; padding: .75rem; border: none; border-radius: 8px; cursor: pointer; font-size: 1rem; font-weight: 600; text-align: center; text-decoration: none; }
        .btn-primary { background: #2196F3; color: #fff; }
        .btn-primary:hover { background: #1976D2; }
        .alert-error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; padding: .8rem 1rem; border-radius: 8px; margin-bottom: 1.2rem; font-size: .9rem; }
        .divider { text-align: center; margin: 1.2rem 0; color: #aaa; font-size: .9rem; }
        .link-btn { display: block; width: 100%; padding: .65rem; border: 2px solid #6c757d; border-radius: 8px; background: transparent; color: #6c757d; text-align: center; text-decoration: none; font-weight: 600; }
        .link-btn:hover { background: #6c757d; color: #fff; }
    </style>
</head>
<body>
<nav>
    <a href="${contextPath}/" class="brand">📱 PhoneStore</a>
    <a href="${contextPath}/catalog">Каталог</a>
</nav>

<main>
    <div class="form-card">
        <h2>Реєстрація</h2>
        <p>Створіть акаунт, щоб робити замовлення</p>

        <#if error??>
            <div class="alert-error">⚠️ ${error}</div>
        </#if>

        <form method="post" action="${contextPath}/user/register">
            <div class="form-group">
                <label>Ім'я</label>
                <input type="text" name="name" placeholder="Ваше ім'я" required>
            </div>
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" placeholder="your@email.com" required>
            </div>
            <div class="form-group">
                <label>Пароль</label>
                <input type="password" name="password" placeholder="Мінімум 6 символів" minlength="6" required>
            </div>
            <button type="submit" class="btn btn-primary">Зареєструватись</button>
        </form>

        <div class="divider">вже є акаунт?</div>
        <a href="${contextPath}/user/login" class="link-btn">Увійти</a>
    </div>
</main>

<footer>&copy; 2026 PhoneStore. Всі права захищено.</footer>
</body>
</html>