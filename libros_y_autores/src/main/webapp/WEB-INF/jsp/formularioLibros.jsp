<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Agregar Nuevo Libro</title>
</head>
<body>
    <h1>Agregar Nuevo Libro y Autor</h1>
    
    <p><a href="/libros">Regresar al Catálogo</a></p>

    <form action="/procesa/libro" method="POST">
        
        <label for="nombreLibro">Nombre del Libro:</label><br>
        <input type="text" id="nombreLibro" name="nombreLibro" required><br><br>
        
        <label for="nombreAutor">Nombre del Autor:</label><br>
        <input type="text" id="nombreAutor" name="nombreAutor" required><br><br>
        
        <button type="submit">Agregar Libro</button>
    </form>
</body>
</html>