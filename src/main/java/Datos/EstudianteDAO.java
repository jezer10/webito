package Datos;

import Entidades.Estudiante;
import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class EstudianteDAO {
    
    public void registrarEstudiante(String dni, String nombres, String apellidos, 
                                    LocalDate fechaNacimiento, String sexo, String direccion,
                                    String telefono, String correo, int idPais, String codigoEstudiante) throws SQLException {
        Connection conn = ConexionBD.getConnection();
        try (CallableStatement cstmt = conn.prepareCall("{CALL sp_registrar_estudiante(?, ?, ?, ?, ?, ?, ?, ?, ?, ?)}")) {
            cstmt.setString(1, dni);
            cstmt.setString(2, nombres);
            cstmt.setString(3, apellidos);
            cstmt.setDate(4, Date.valueOf(fechaNacimiento));
            cstmt.setString(5, sexo);
            cstmt.setString(6, direccion);
            cstmt.setString(7, telefono);
            cstmt.setString(8, correo);
            cstmt.setInt(9, idPais);
            cstmt.setString(10, codigoEstudiante);
            
            cstmt.execute();
        } finally {
            ConexionBD.closeConnection(conn);
        }
    }

    public List<Estudiante> listarEstudiantes() throws SQLException {
        List<Estudiante> lista = new ArrayList<>();
        Connection conn = ConexionBD.getConnection();
        try (CallableStatement cstmt = conn.prepareCall("{CALL sp_listar_estudiantes()}")) {
            ResultSet rs = cstmt.executeQuery();
            
            while (rs.next()) {
                Estudiante est = new Estudiante();
                est.setIdEstudiante(rs.getInt("id_estudiante"));
                est.setCodigoEstudiante(rs.getString("codigo_estudiante"));
                est.setDni(rs.getString("dni"));
                est.setNombres(rs.getString("nombres"));
                est.setApellidos(rs.getString("apellidos"));
                est.setFechaNacimiento(rs.getDate("fecha_nacimiento").toLocalDate());
                est.setSexo(rs.getString("sexo"));
                est.setDireccion(rs.getString("direccion"));
                est.setTelefono(rs.getString("telefono"));
                est.setCorreo(rs.getString("correo"));
                est.setPais(rs.getString("pais"));
                est.setEstado(rs.getString("estado"));
                
                lista.add(est);
            }
        } finally {
            ConexionBD.closeConnection(conn);
        }
        return lista;
    }

    public Estudiante obtenerEstudiante(int idEstudiante) throws SQLException {
        Connection conn = ConexionBD.getConnection();
        try (CallableStatement cstmt = conn.prepareCall("{CALL sp_obtener_estudiante(?)}")) {
            cstmt.setInt(1, idEstudiante);
            
            ResultSet rs = cstmt.executeQuery();
            if (rs.next()) {
                Estudiante est = new Estudiante();
                est.setIdEstudiante(rs.getInt("id_estudiante"));
                est.setIdPersona(rs.getInt("id_persona"));
                est.setCodigoEstudiante(rs.getString("codigo_estudiante"));
                est.setDni(rs.getString("dni"));
                est.setNombres(rs.getString("nombres"));
                est.setApellidos(rs.getString("apellidos"));
                est.setFechaNacimiento(rs.getDate("fecha_nacimiento").toLocalDate());
                est.setSexo(rs.getString("sexo"));
                est.setDireccion(rs.getString("direccion"));
                est.setTelefono(rs.getString("telefono"));
                est.setCorreo(rs.getString("correo"));
                est.setIdPais(rs.getInt("id_pais"));
                est.setPais(rs.getString("pais"));
                est.setEstado(rs.getString("estado"));
                
                return est;
            }
        } finally {
            ConexionBD.closeConnection(conn);
        }
        return null;
    }

    public void actualizarEstudiante(int idEstudiante, String dni, String nombres, String apellidos,
                                     LocalDate fechaNacimiento, String sexo, String direccion,
                                     String telefono, String correo, int idPais, String codigoEstudiante) throws SQLException {
        Connection conn = ConexionBD.getConnection();
        try (CallableStatement cstmt = conn.prepareCall("{CALL sp_actualizar_estudiante(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)}")) {
            cstmt.setInt(1, idEstudiante);
            cstmt.setString(2, dni);
            cstmt.setString(3, nombres);
            cstmt.setString(4, apellidos);
            cstmt.setDate(5, Date.valueOf(fechaNacimiento));
            cstmt.setString(6, sexo);
            cstmt.setString(7, direccion);
            cstmt.setString(8, telefono);
            cstmt.setString(9, correo);
            cstmt.setInt(10, idPais);
            cstmt.setString(11, codigoEstudiante);
            
            cstmt.execute();
        } finally {
            ConexionBD.closeConnection(conn);
        }
    }

    public void eliminarEstudiante(int idEstudiante) throws SQLException {
        Connection conn = ConexionBD.getConnection();
        try (CallableStatement cstmt = conn.prepareCall("{CALL sp_eliminar_estudiante(?)}")) {
            cstmt.setInt(1, idEstudiante);
            cstmt.execute();
        } finally {
            ConexionBD.closeConnection(conn);
        }
    }
}
