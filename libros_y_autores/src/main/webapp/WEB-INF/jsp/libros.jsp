<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Libros</title>
</head>
<body>
    <h1>Catálogo de Libros y Autores</h1>
    
    <c:if test="${not empty mensaje}">
        <p style="color: green; font-weight: bold;">${mensaje}</p>
    </c:if>

    <p><a href="/libros/formulario">Agregar Nuevo Libro</a></p>

    <h2>Libros Disponibles:</h2>
    <ul>
        <c:forEach var="entrada" items="${listaLibros}">
            <li>
                <a href="/libros/${entrada.key}">
                    <c:out value="${entrada.key}"/>
                </a>
            </li>
        </c:forEach>
    </ul>
</body>
</html>