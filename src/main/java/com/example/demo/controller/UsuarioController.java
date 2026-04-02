package com.example.demo.controller;

import com.example.demo.entity.Usuario;
import com.example.demo.repository.UsuarioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

// Controlador para gestionar las peticiones HTTP de la tabla Usuario
@RestController
@RequestMapping("/usuarios")
public class UsuarioController {

    @Autowired
    private UsuarioRepository repo;

    @GetMapping
    public List<Usuario> listar() {
        return repo.findAll();
    }

    // Metodo Post para registro de usuarios
    @PostMapping
    public String guardar(@RequestBody Usuario usuario) {
        repo.save(usuario);
        return "Usuario registrado correctamente";
    }
}