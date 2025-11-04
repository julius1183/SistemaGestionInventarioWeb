/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import model.Usuario;
import utilidades.Conexion;
/**
 *
 * @author UsuarioDao
 */
public class UsuarioDao {
    
    private Conexion conexion;
    private Connection con; 

    public UsuarioDao() {
        this.conexion = new Conexion ();
        this.con = conexion.conectar ();
    }
    
    public void crearUsuario(Usuario usuario){ 
      PreparedStatement ps = null;
try {
    String sql = "INSERT INTO usuario(nombre, direccion, contacto) VALUES (?, ?, ?)";
    ps = con.prepareStatement(sql);
    ps.setString(1, usuario.getNombre());
    ps.setString(2, usuario.getDireccion());
    ps.setString(3, usuario.getContacto());

    int filasAfectadas = ps.executeUpdate();
    if (filasAfectadas > 0) {
        System.out.println("Huesped registrado exitosamente");
    } else {
        System.out.println("No se pudo registrar el huésped");
    }
} catch (SQLException e) {
    System.out.println("Error al crear usuario" + e.getMessage());
}
    }
}