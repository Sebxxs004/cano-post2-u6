<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:if test="${param.lang == 'es' || param.lang == 'en'}">
    <c:set var="locale" value="${param.lang}" scope="session" />
</c:if>
<fmt:setLocale value="${empty sessionScope.locale ? 'en' : sessionScope.locale}" />
<fmt:setBundle basename="messages" />
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title><fmt:message key="app.titulo" /></title>
    <link rel="stylesheet" href="<c:url value='/css/estilos-lista.css' />">
</head>
<body>
    <h1><fmt:message key="app.titulo" /></h1>
    <p class="usuario"><fmt:message key="app.bienvenida" />: ${sessionScope.usuarioActual.username}</p>

    <p>
        <a href="<c:url value='/idioma?lang=es' />">Espanol</a> |
        <a href="<c:url value='/idioma?lang=en' />">English</a> |
        <a href="<c:url value='/logout' />">Logout</a>
    </p>

    <c:if test="${not empty mensaje}">
        <p class="alert-success"><fmt:message key="${mensaje}" /></p>
    </c:if>

    <p>
        <a href="<c:url value='/productos?accion=formulario' />">+ <fmt:message key="menu.nuevo" /></a>
    </p>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th><fmt:message key="tabla.nombre" /></th>
                <th><fmt:message key="tabla.categoria" /></th>
                <th><fmt:message key="tabla.precio" /></th>
                <th><fmt:message key="tabla.stock" /></th>
                <th><fmt:message key="tabla.acciones" /></th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="p" items="${productos}" varStatus="s">
                <tr class="${s.index % 2 == 0 ? 'par' : 'impar'}">
                    <td>${p.id}</td>
                    <td><c:out value="${p.nombre}" /></td>
                    <td><c:out value="${p.categoria}" /></td>
                    <td><fmt:formatNumber value="${p.precio}" type="currency" currencySymbol="$" /></td>
                    <td>${p.stock}</td>
                    <td>
                        <a href="<c:url value='/productos?accion=editar&id=${p.id}' />"><fmt:message key="btn.editar" /></a>
                        |
                        <a href="<c:url value='/productos?accion=eliminar&id=${p.id}' />"><fmt:message key="btn.eliminar" /></a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>