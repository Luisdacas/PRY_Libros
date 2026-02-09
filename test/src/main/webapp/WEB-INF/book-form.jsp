<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title>Formulario de Libro</title>
    <style>

        body {
            font-family: Arial, sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 40px 0;
        }


        .form-container {
            background-color: white;
            width: 100%;
            max-width: 450px;
            margin: 0 auto;
            padding: 30px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        h1 {
            text-align: center;
            color: #5d4037;
            margin-top: 0;
            border-bottom: 2px solid #eee;
            padding-bottom: 15px;
            font-size: 24px;
        }


        .field {
            margin-bottom: 15px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 5px;
            color: #333;
        }


        input[type="text"],
        input[type="number"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }


        .id-display {
            display: block;
            padding: 10px;
            background-color: #eee;
            border-radius: 4px;
            color: #666;
        }


        .actions {
            margin-top: 25px;
        }

        .btn-save {
            width: 100%;
            padding: 10px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            cursor: pointer;
            font-weight: bold;
        }
        .btn-save:hover { background-color: #218838; }

        .btn-cancel {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #666;
            text-decoration: none;
            font-size: 14px;
        }
        .btn-cancel:hover { text-decoration: underline; color: #333; }


        .msg { padding: 10px; margin-bottom: 15px; border-radius: 4px; text-align: center; }
        .error { background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }

    </style>
</head>
<body>

<div class="form-container">

    <c:set var="isUpdate" value="${action == 'update'}"/>

    <h1>
        <c:choose>
            <c:when test="${isUpdate}">Editar Libro</c:when>
            <c:otherwise>Nuevo Libro</c:otherwise>
        </c:choose>
    </h1>

    <c:if test="${not empty error}">
        <div class="msg error"><c:out value="${error}"/></div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/books">
        <input type="hidden" name="action" value="${action}"/>

        <c:if test="${isUpdate}">
            <input type="hidden" name="id" value="${book.id}"/>
            <div class="field">
                <label>ID:</label>
                <span class="id-display"><c:out value="${book.id}"/></span>
            </div>
        </c:if>

        <div class="field">
            <label>Título:</label>
            <input type="text" name="title" value="${book.title}" maxlength="120" required placeholder="Ingrese el título"/>
        </div>

        <div class="field">
            <label>Autor:</label>
            <input type="text" name="author" value="${book.author}" maxlength="120" required placeholder="Ingrese el autor"/>
        </div>

        <div class="field">
            <label>Precio ($):</label>
            <input type="number" name="price" value="${book.price}" step="0.01" min="0" required placeholder="0.00"/>
        </div>

        <div class="actions">
            <button type="submit" class="btn-save">Guardar Cambios</button>
            <a href="${pageContext.request.contextPath}/books" class="btn-cancel">Cancelar y volver</a>
        </div>
    </form>
</div>

</body>
</html>