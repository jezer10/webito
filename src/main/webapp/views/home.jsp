<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.miapp.controllers.AuthUtil" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Inicio - ColegioBD</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
        }
        
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }
        
        .navbar h1 {
            font-size: 1.5em;
        }
        
        .navbar a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
            padding: 8px 15px;
            border-radius: 5px;
            transition: background 0.3s ease;
        }
        
        .navbar a:hover {
            background: rgba(255, 255, 255, 0.2);
        }
        
        .container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 20px;
        }
        
        h2 {
            color: #333;
            margin-bottom: 30px;
            font-size: 2em;
        }
        
        .welcome {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
        }
        
        .welcome p {
            color: #666;
            font-size: 1.1em;
            margin-bottom: 15px;
        }
        
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }
        
        .menu-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
            transition: all 0.3s ease;
        }
        
        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.15);
        }
        
        .menu-card h3 {
            color: #667eea;
            margin-bottom: 15px;
            font-size: 1.5em;
        }
        
        .menu-card p {
            color: #666;
            margin-bottom: 20px;
        }
        
        .menu-card a {
            display: inline-block;
            padding: 10px 20px;
            background-color: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: background 0.3s ease;
        }
        
        .menu-card a:hover {
            background-color: #5568d3;
        }
        
        .emoji {
            font-size: 2.5em;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <h1>🎯 ColegioBD</h1>
        <div>
            <span>Bienvenido, <%= AuthUtil.getUsuarioNombre(request.getSession()) %></span>
            <a href="${pageContext.request.contextPath}/logout">Cerrar Sesión</a>
        </div>
    </div>
    
    <div class="container">
        <h2>Panel Principal</h2>
        
        <div class="welcome">
            <p><strong>Hola <%= AuthUtil.getUsuarioNombre(request.getSession()) %>, </strong>bienvenido al sistema de voluntariado.</p>
            <p>Usa el menú a continuación para gestionar actividades y voluntarios.</p>
        </div>
        
        <div class="menu-grid">
            <div class="menu-card">
                <div class="emoji">📋</div>
                <h3>Actividades</h3>
                <p>Gestiona todas las actividades disponibles.</p>
                <a href="${pageContext.request.contextPath}/actividades">Ir a Actividades</a>
            </div>
            
            <div class="menu-card">
                <div class="emoji">👥</div>
                <h3>Voluntarios</h3>
                <p>Visualiza y gestiona los voluntarios registrados.</p>
                <a href="${pageContext.request.contextPath}/voluntarios">Ir a Voluntarios</a>
            </div>
            
            <div class="menu-card">
                <div class="emoji">⚙️</div>
                <h3>Configuración</h3>
                <p>Ajusta tu perfil y preferencias.</p>
                <a href="${pageContext.request.contextPath}/menu">Ir a Configuración</a>
            </div>
        </div>
    </div>
</body>
</html>
