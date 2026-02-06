<%@ page session="false" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty estudiante ? 'Registrar' : 'Actualizar'} Estudiante</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
            max-width: 600px;
            width: 100%;
        }
        h1 {
            color: #333;
            margin-bottom: 30px;
            text-align: center;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            color: #333;
            font-weight: bold;
            margin-bottom: 8px;
        }
        input, select, textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            font-family: inherit;
        }
        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        .error {
            background: #f56565;
            color: white;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        .buttons {
            display: flex;
            gap: 10px;
            margin-top: 30px;
        }
        button, a {
            flex: 1;
            padding: 12px;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            text-align: center;
        }
        .btn-submit {
            background: #667eea;
            color: white;
        }
        .btn-submit:hover {
            background: #5568d3;
        }
        .btn-cancel {
            background: #ccc;
            color: #333;
        }
        .btn-cancel:hover {
            background: #bbb;
        }
        textarea {
            resize: vertical;
            min-height: 80px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>${empty estudiante ? '➕ Registrar Nuevo Estudiante' : '✏️ Actualizar Estudiante'}</h1>
        
        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>

        <form method="post" action="${empty estudiante ? 'registar' : 'actualizar'}">
            <c:if test="${not empty estudiante}">
                <input type="hidden" name="id_estudiante" value="${estudiante.idEstudiante}">
            </c:if>

            <div class="form-row">
                <div class="form-group">
                    <label for="dni">DNI *</label>
                    <input type="text" id="dni" name="dni" value="${estudiante.dni}" required maxlength="8">
                </div>
                <div class="form-group">
                    <label for="codigo_estudiante">Código Estudiante *</label>
                    <input type="text" id="codigo_estudiante" name="codigo_estudiante" value="${estudiante.codigoEstudiante}" required>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="nombres">Nombres *</label>
                    <input type="text" id="nombres" name="nombres" value="${estudiante.nombres}" required>
                </div>
                <div class="form-group">
                    <label for="apellidos">Apellidos *</label>
                    <input type="text" id="apellidos" name="apellidos" value="${estudiante.apellidos}" required>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="fecha_nacimiento">Fecha de Nacimiento</label>
                    <input type="date" id="fecha_nacimiento" name="fecha_nacimiento" value="${estudiante.fechaNacimiento}">
                </div>
                <div class="form-group">
                    <label for="sexo">Sexo</label>
                    <select id="sexo" name="sexo">
                        <option value="">Seleccionar...</option>
                        <option value="M" ${estudiante.sexo == 'M' ? 'selected' : ''}>Masculino</option>
                        <option value="F" ${estudiante.sexo == 'F' ? 'selected' : ''}>Femenino</option>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label for="direccion">Dirección</label>
                <textarea id="direccion" name="direccion">${estudiante.direccion}</textarea>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="telefono">Teléfono</label>
                    <input type="tel" id="telefono" name="telefono" value="${estudiante.telefono}">
                </div>
                <div class="form-group">
                    <label for="correo">Correo</label>
                    <input type="email" id="correo" name="correo" value="${estudiante.correo}">
                </div>
            </div>

            <div class="form-group">
                <label for="id_pais">País *</label>
                <select id="id_pais" name="id_pais" required>
                    <option value="">Seleccionar país...</option>
                    <option value="1" ${estudiante.idPais == 1 ? 'selected' : ''}>Perú</option>
                    <option value="2" ${estudiante.idPais == 2 ? 'selected' : ''}>Argentina</option>
                    <option value="3" ${estudiante.idPais == 3 ? 'selected' : ''}>Brasil</option>
                    <option value="4" ${estudiante.idPais == 4 ? 'selected' : ''}>Chile</option>
                    <option value="5" ${estudiante.idPais == 5 ? 'selected' : ''}>Colombia</option>
                    <option value="6" ${estudiante.idPais == 6 ? 'selected' : ''}>Ecuador</option>
                    <option value="7" ${estudiante.idPais == 7 ? 'selected' : ''}>Bolivia</option>
                    <option value="8" ${estudiante.idPais == 8 ? 'selected' : ''}>Paraguay</option>
                    <option value="9" ${estudiante.idPais == 9 ? 'selected' : ''}>Uruguay</option>
                    <option value="10" ${estudiante.idPais == 10 ? 'selected' : ''}>Venezuela</option>
                </select>
            </div>

            <div class="buttons">
                <button type="submit" class="btn-submit">${empty estudiante ? 'Registrar' : 'Actualizar'}</button>
                <a href="${pageContext.request.contextPath}/listar" class="btn-cancel">Cancelar</a>
            </div>
        </form>
    </div>
</body>
</html>
