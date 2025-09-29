package com.priscilla.controladores;

import java.util.HashMap;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class ControladorLibros {
	

    // almacena los libros y autores
	
	
    private static final HashMap<String, String> listaLibros = new HashMap<String, String>();

    
    // llena el HashMap con datos de prueba
    
    
    public ControladorLibros() {
        listaLibros.put("Odisea", "Homero");
        listaLibros.put("Don Quijote de la Mancha", "Miguel de Cervantes");
        listaLibros.put("El Código Da Vinci", "Dan Brown");
        listaLibros.put("Alicia en el país de las maravillas", "Lewis Carroll");
        listaLibros.put("El Hobbit", "J.R.R. Tolkien");
        listaLibros.put("El alquimista", "Paulo Coelho");
    }

    
    // muestra todos los libros 
    
    
    @GetMapping("/libros")
    public String obtenerTodosLosLibros(Model modelo) {
        modelo.addAttribute("listaLibros", listaLibros);
        return "libros"; 
    }

    
    // muestra información de un libro específico 
    
    
    @GetMapping("/libros/{nombre}")
    public String obtenerInformacionDeLibro(@PathVariable("nombre") String nombre, Model modelo) {
        String autor = listaLibros.get(nombre);
        
        modelo.addAttribute("nombreLibro", nombre);
        
        if (autor != null) {
            modelo.addAttribute("nombreAutor", autor);
        }
        return "detalleLibro"; 
    }

    
    //  formulario para agregar libro 
    
    
    @GetMapping("/libros/formulario")
    public String formularioLibro() {
        return "formularioLibros"; 
    }

    
    // Procesa el formulario 
    
    
    @PostMapping("/procesa/libro")
    public String procesaLibro(
        @RequestParam("nombreLibro") String nombreLibro,
        @RequestParam("nombreAutor") String nombreAutor,
        RedirectAttributes redirectAttributes) {

    	
        // agrega el nuevo libro 
    	
    	
        listaLibros.put(nombreLibro, nombreAutor);
        
        
        // Agregar un mensaje
        
        
        redirectAttributes.addFlashAttribute("mensaje", "¡Libro '" + nombreLibro + "' agregado con éxito!");

 
        return "redirect:/libros";
    }
}