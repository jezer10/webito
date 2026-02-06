<%@ page session="false" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lista de Estudiantes</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f5f5;
            padding: 20px;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        h1 {
            color: #333;
            margin-bottom: 30px;
            text-align: center;
        }
        .header-buttons {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            justify-content: center;
        }
        a {
            display: inline-block;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            transition: all 0.3s;
        }
        .btn-primary {
            background: #667eea;
            color: white;
        }
        .btn-primary:hover {
            background: #5568d3;
            transform: translateY(-2px);
        }
        .btn-secondary {
            background: #764ba2;
            color: white;
        }
        .btn-secondary:hover {
            background: #633a7f;
        }
        .btn-danger {
            background: #f56565;
            color: white;
            padding: 8px 12px;
            font-size: 12px;
        }
        .btn-danger:hover {
            background: #e53e3e;
        }
        .btn-info {
            background: #4299e1;
            color: white;
            padding: 8px 12px;
            font-size: 12px;
        }
        .btn-info:hover {
            background: #3182ce;
        }
        .table-responsive {
            overflow-x: auto;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th {
            background: #667eea;
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: bold;
        }
        td {
            padding: 12px 15px;
            border-bottom: 1px solid #ddd;
        }
        tr:hover {
            background: #f9f9f9;
        }
        .mensaje {
            background: #48bb78;
            color: white;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            text-align: center;
        }
        .error {
            background: #f56565;
            color: white;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            text-align: center;
        }
        .sin-datos {
            text-align: center;
            color: #999;
            padding: 40px;
            font-size: 16px;
        }
        .acciones {
            display: flex;
            gap: 5px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>📋 Lista de Estudiantes</h1>
        
        <c:if test="${not empty mensaje}">
            <div class="mensaje">${mensaje}</div>
        </c:if>
        
        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>

        <div class="header-buttons">
            <a href="${pageContext.request.contextPath}/" class="btn-secondary">← Volver al inicio</a>
            <a href="${pageContext.request.contextPath}/registar" class="btn-primary">➕ Registrar Nuevo</a>
        </div>

        <div class="table-responsive">
            <c:choose>
                <c:when test="${empty estudiantes}">
                    <div class="sin-datos">
                        <p>No hay estudiantes registrados.</p>
                        <a href="${pageContext.request.contextPath}/registar" class="btn-primary">Registrar el primero</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <table>
                        <thead>
                            <tr>
                                <th>Código</th>
                                <th>DNI</th>
                                <th>Nombres</th>
                                <th>Apellidos</th>
                                <th>Teléfono</th>
                                <th>Correo</th>
                                <th>País</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="estudiante" items="${estudiantes}">
                                <tr>
                                    <td>${estudiante.codigoEstudiante}</td>
                                    <td>${estudiante.dni}</td>
                                    <td>${estudiante.nombres}</td>
                                    <td>${estudiante.apellidos}</td>
                                    <td>${estudiante.telefono}</td>
                                    <td>${estudiante.correo}</td>
                                    <td>${estudiante.pais}</td>
                                    <td>
                                        <div class="acciones">
                                            <a href="${pageContext.request.contextPath}/actualizar?id=${estudiante.idEstudiante}" class="btn-info">✏️ Editar</a>
                                            <a href="${pageContext.request.contextPath}/eliminar?id=${estudiante.idEstudiante}" class="btn-danger" onclick="return confirm('¿Está seguro que desea eliminar este estudiante?');">🗑️ Eliminar</a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>
