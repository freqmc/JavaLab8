<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>

<html>
<head>
    <title>Результат входа</title>
    <style>
        .success { color: green; font-weight: bold; }
        .error { color: red; font-weight: bold; }
    </style>
</head>
<body>
    <sql:setDataSource var="snapshot" driver="com.mysql.cj.jdbc.Driver"
                       url="jdbc:mysql://localhost:3306/javalab"
                       user="admin" password="123"/>

    <sql:query dataSource="${snapshot}" var="userResult">
        SELECT * FROM users WHERE login = ? AND password = ?
        <sql:param value="${param.login}"/>
        <sql:param value="${param.password}"/>
    </sql:query>

    <c:set var="isLoggedIn" value="${userResult.rowCount > 0}" />
    <c:choose>
        <c:when test="${isLoggedIn}">
            <p class="success">Добро пожаловать, ${param.login}! Вы успешно вошли.</p>

            <sql:update dataSource="${snapshot}" var="updateCount">
                INSERT INTO visit_log (ip_address, user_login) VALUES (?, ?)
                <sql:param value="${pageContext.request.remoteAddr}"/>
                <sql:param value="${param.login}"/>
            </sql:update>

        </c:when>
        <c:otherwise>
            <p class="error">Ошибка: Неверный логин или пароль.</p>
            <a href="Login.jsp">Попробовать снова</a>
        </c:otherwise>
    </c:choose>

    <h3>Журнал успешных посещений</h3>

    <sql:query dataSource="${snapshot}" var="logResult" maxRows="10">
        SELECT ip_address, user_login, visit_time FROM visit_log ORDER BY visit_time DESC
    </sql:query>

    <table>
        <tr>
            <th>IP Адрес</th>
            <th>Логин</th>
            <th>Время захода</th>
        </tr>
        <c:forEach var="row" items="${logResult.rows}">
            <tr>
                <td><c:out value="${row.ip_address}"/></td>
                <td><c:out value="${row.user_login}"/></td>
                <td><c:out value="${row.visit_time}"/></td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>