import { registrarUsuario } from '../../servicios/api';
import React, { useState } from 'react';
import './Autenticacion.css';

function Registro({ alCambiarAInicioSesion }) {
  const [nombre, setNombre] = useState('');
  const [correo, setCorreo] = useState('');
  const [contrasena, setContrasena] = useState('');
  const [rol, setRol] = useState('alumno');
  const [error, setError] = useState('');
  const [exito, setExito] = useState('');

  const manejarRegistro = async (e) => {
    e.preventDefault();
    setError('');
    setExito('');

    // Validación: ningún campo puede estar vacío
    if (!nombre || !correo || !contrasena) {
      setError('Por favor, completa todos los campos.');
      return;
    }

    try {
      // Llamada a la API
      const respuesta = await registrarUsuario({ nombre, correo, contrasena, rol });

      if (respuesta.error) {
        setError(respuesta.error);
        return;
      }

      setExito('¡Registro exitoso! Ya puedes iniciar sesión.');
      setNombre('');
      setCorreo('');
      setContrasena('');
    } catch (err) {
      setError('Error al registrar. Intenta más tarde.');
    }
  };

  return (
    <div className="tarjeta-auth">
      <h2>Crear Cuenta</h2>
      <p className="subtitulo-auth">Regístrate para ordenar en CECyT Eats</p>

      <form onSubmit={manejarRegistro}>
        <div className="grupo-campo">
          <label>Nombre Completo</label>
          <input type="text" value={nombre}
            onChange={(e) => setNombre(e.target.value)}
            placeholder="Ej. Juan Pérez" />
        </div>

        <div className="grupo-campo">
          <label>Correo Electrónico</label>
          <input type="email" value={correo}
            onChange={(e) => setCorreo(e.target.value)}
            placeholder="usuario@correo.com" />
        </div>

        <div className="grupo-campo">
          <label>Contraseña</label>
          <input type="password" value={contrasena}
            onChange={(e) => setContrasena(e.target.value)}
            placeholder="Mínimo 6 caracteres" />
        </div>

        <div className="grupo-campo">
          <label>Tipo de Usuario (Rol)</label>
          <select value={rol} onChange={(e) => setRol(e.target.value)}>
            <option value="alumno">Alumno</option>
            <option value="administrador">Personal de Cafetería (Admin)</option>
          </select>
        </div>

        {error && <p className="mensaje-error">{error}</p>}
        {exito && <p className="mensaje-exito">{exito}</p>}

        <button type="submit" className="btn-auth">Registrarme</button>
      </form>

      <p className="texto-cambio-auth">
        ¿Ya tienes una cuenta?{" "}
        <span onClick={alCambiarAInicioSesion}>Inicia Sesión aquí</span>
      </p>
    </div>
  );
}

export default Registro;
