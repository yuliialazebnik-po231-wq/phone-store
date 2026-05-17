<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <title>Вхід</title>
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
        .link-btn { display: block; width: 100%; padding: .65rem; border: 2px solid #2196F3; border-radius: 8px; background: transparent; color: #2196F3; text-align: center; text-decoration: none; font-weight: 600; }
        .link-btn:hover { background: #2196F3; color: #fff; }
    </style>
</head>
<body>
<nav>
    <a href="${contextPath}/" class="brand">📱 PhoneStore</a>
    <a href="${contextPath}/catalog">Каталог</a>
</nav>

<main>
    <div class="form-card">
        <h2>Вхід в акаунт</h2>
        <p>Введіть ваші дані для входу</p>

        <#if error??>
            <div class="alert-error">⚠️ ${error}</div>
        </#if>

        <form method="post" action="${contextPath}/user/login">
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" placeholder="your@email.com" required>
            </div>
            <div class="form-group">
                <label>Пароль</label>
                <input type="password" name="password" placeholder="••••••••" required>
            </div>
            <button type="submit" class="btn btn-primary">Увійти</button>
        </form>

<div class="divider">або</div>

<button id="googleBtn" type="button" style="display:flex;align-items:center;justify-content:center;gap:.7rem;width:100%;padding:.75rem;border:2px solid #ddd;border-radius:8px;background:#fff;cursor:pointer;font-size:.95rem;font-weight:600;margin-bottom:1rem;">
    <img src="https://www.google.com/favicon.ico" width="20" height="20">
    Увійти через Google
</button>

        <div class="divider">або</div>
        <a href="${contextPath}/user/register" class="link-btn">Створити акаунт</a>
    </div>
</main>

<footer>&copy; 2026 PhoneStore. Всі права захищено.</footer>
<!-- Firebase SDK -->
<script type="module">
    import { initializeApp } from 'https://www.gstatic.com/firebasejs/10.7.1/firebase-app.js';
    import { getAuth, signInWithPopup, GoogleAuthProvider } from 'https://www.gstatic.com/firebasejs/10.7.1/firebase-auth.js';

    const firebaseConfig = {
      apiKey: "AIzaSyBy5oth3AWMF_eBLl_y69d8lmyJQxhH_qY",
      authDomain: "phone-store-df68b.firebaseapp.com",
      projectId: "phone-store-df68b",
      storageBucket: "phone-store-df68b.firebasestorage.app",
      messagingSenderId: "328771410155",
      appId: "1:328771410155:web:ec76c6217cb30ad807c6ae"
    };

    const app = initializeApp(firebaseConfig);
    const auth = getAuth(app);
    const provider = new GoogleAuthProvider();

    document.getElementById('googleBtn').addEventListener('click', async () => {
        try {
            const result = await signInWithPopup(auth, provider);
            const idToken = await result.user.getIdToken();

            const response = await fetch('${contextPath}/auth/google', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ idToken })
            });

            if (response.ok) {
                window.location.href = '${contextPath}/';
            } else {
                alert('Помилка входу через Google');
            }
        } catch (error) {
            console.error(error);
            alert('Помилка: ' + error.message);
        }
    });
</script>
</body>
</html>