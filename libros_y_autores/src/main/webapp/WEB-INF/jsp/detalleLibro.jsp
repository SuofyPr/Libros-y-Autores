<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detalle del Libro</title>
</head>
<body>
    <a href="/libros">Regresar al Catálogo</a>
    
    <div style="border: 1px solid #ccc; padding: 20px; margin-top: 15px;">
        <c:choose>
            <c:when test="${not empty nombreAutor}">
                <h2>Detalle del Libro</h2>
                <p><strong>Libro:</strong> ${nombreLibro}</p>
                <p><strong>Autor:</strong> ${nombreAutor}</p>
            </c:when>
            <c:otherwise>
                <h2>El libro no se encuentra en nuestra lista.</h2>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>