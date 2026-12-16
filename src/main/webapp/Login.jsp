<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Вход в систему</title>
    <style>
        input { margin: 5px 0; padding: 8px; box-sizing: border-box; }
        button { margin-top: 10px; padding: 8px 15px; }
        .field {
          margin-bottom: 12px;
        }
        .field input {
          display: block;
          margin-top: 4px;
        }

    </style>
</head>
<body>
    <h2>Авторизация</h2>
    <form action="CheckLogin.jsp" method="post">
        <div class="field">
            <label for="login">Логин:</label>
            <input type="text" id="login" name="login" required>
        </div>

        <div class="field">
            <label for="password">Пароль:</label>
            <input type="password" id="password" name="password" required>
        </div>
        <button type="submit">Войти</button>
    </form>
</body>
</html>