import React, { useState } from 'react';

// Componente para el registro de usuarios en el sistema PuntoParkU.
const FormularioUsuario = () => {
  // Estado local para capturar los datos del formulario
  const [formData, setFormData] = useState({
    nombre: '',
    apellido: '',
    correo: '',
    telefono: '',
    tipo_documento: 'CC',
    numero_documento: ''
  });

  // Manejador de cambios en los inputs
  const handleChange = (e) => {
    setFormData({
      ...formData,
      [e.target.name]: e.target.value
    });
  };

  // Simulación del envío de datos (Sin conexión al backend por ahora)
  const handleSubmit = (e) => {
    e.preventDefault();
    console.log("Datos capturados:", formData);
    alert("Simulación de registro exitosa para: " + formData.nombre);
  };

  return (
    <div className="registro-container">
      <h2>Registro de Usuario</h2>
      <form onSubmit={handleSubmit}>
        <input type="text" name="nombre" placeholder="Nombre" onChange={handleChange} required />
        <input type="text" name="apellido" placeholder="Apellido" onChange={handleChange} required />
        <input type="email" name="correo" placeholder="Correo Electrónico" onChange={handleChange} required />

        <select name="tipo_documento" onChange={handleChange}>
          <option value="CC">Cédula de Ciudadanía</option>
          <option value="TI">Tarjeta de Identidad</option>
          <option value="CE">Cédula de Extranjería</option>
        </select>

        <input type="text" name="numero_documento" placeholder="Número de Documento" onChange={handleChange} required />
        <input type="text" name="telefono" placeholder="Teléfono" onChange={handleChange} />

        <button type="submit">Guardar en Sistema</button>
      </form>
    </div>
  );
};

export default FormularioUsuario;