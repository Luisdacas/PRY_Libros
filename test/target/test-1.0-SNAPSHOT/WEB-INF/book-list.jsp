<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Libros</title>
    <style>

        body {
            font-family: Arial, sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 20px;
        }


        .container {
            max-width: 900px;
            margin: 0 auto;
            background: white;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        h1 {
            text-align: center;
            color: #5d4037;
            border-bottom: 2px solid #5d4037;
            padding-bottom: 10px;
        }


        .btn-new {
            background-color: #074014;
            color: white;
            padding: 10px 15px;
            text-decoration: none;
            border-radius: 4px;
            display: inline-block;
            margin-bottom: 15px;
            font-weight: bold;
        }
        .btn-new:hover { background-color: #218838; }


        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        th {
            background-color: #5d4037;
            color: white;
            padding: 10px;
            text-align: left;
        }

        td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }


        tr:hover { background-color: #f5f5f5; }


        .actions a {
            text-decoration: none;
            margin-right: 10px;
            font-weight: bold;
        }

        .link-edit { color: #4895a6; }
        .link-delete { color: #dc3545; }


        .msg { padding: 10px; margin-bottom: 15px; border-radius: 4px; }
        .error { background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }

    </style>
</head>
<body>

<div class="container">
    <h1>Inventario de Libros</h1>

    <c:if test="${not empty error}">
        <div class="msg error"><c:out value="${error}"/></div>
    </c:if>

    <div>
        <a href="${pageContext.request.contextPath}/books?action=new" class="btn-new">
            + Nuevo Libro
        </a>
    </div>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Título</th>
            <th>Autor</th>
            <th>Precio</th>
            <th>Acciones</th>
        </tr>
        </thead>
        <tbody>

        <c:choose>
            <c:when test="${empty books}">
                <tr>
                    <td colspan="5" style="text-align: center; color: #666;">
                        No hay libros registrados actualmente.
                    </td>
                </tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="b" items="${books}">
                    <tr>
                        <td><c:out value="${b.id}"/></td>
                        <td><c:out value="${b.title}"/></td>
                        <td><c:out value="${b.author}"/></td>
                        <td>$ <c:out value="${b.price}"/></td>
                        <td class="actions">
                            <a href="${pageContext.request.contextPath}/books?action=edit&id=${b.id}" class="link-edit">Editar</a>
                            <a href="${pageContext.request.contextPath}/books?action=delete&id=${b.id}"
                               class="link-delete"
                               onclick="return confirm('¿Seguro que deseas eliminar este libro?');">Eliminar</a>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>

        </tbody>
    </table>
</div>

</body>
</html>