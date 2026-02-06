package Datos;

import Entidades.Usuario;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UsuarioDAO {
    public Usuario obtenerPorCorreo(String correo) throws SQLException {
        String sql = "SELECT id_usuario, correo, password_hash, rol, estado FROM usuario WHERE correo = ? LIMIT 1";
        Connection conn = ConexionBD.getConnection();
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, correo);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Usuario user = new Usuario();
                user.setIdUsuario(rs.getInt("id_usuario"));
                user.setCorreo(rs.getString("correo"));
                user.setPasswordHash(rs.getString("password_hash"));
                user.setRol(rs.getString("rol"));
                user.setEstado(rs.getString("estado"));
                return user;
            }
            return null;
        } finally {
            ConexionBD.closeConnection(conn);
        }
    }
}
