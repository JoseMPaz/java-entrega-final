package com.techlab.api_techlab.model;

import java.math.BigDecimal;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;

@Entity
public class Producto 
{
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    private String nombre;
    private BigDecimal precio;
    private int stock;
    private String imagen; 

    @ManyToOne
    @JoinColumn(name = "categoria_id")
    private Categoria categoria;

    public Producto(String nombre, BigDecimal precio, int stock, String imagen, Categoria categoria) {
    this.nombre = nombre;
    this.precio = precio;
    this.stock = stock;
    this.imagen = imagen;
    this.categoria = categoria;
}

    // Constructor vacío: lo necesita JPA para crear los objetos al leer la base
    public Producto() 
    {
    }

    public int getId() 
    {
        return id;
    }

    public void setId(int id) 
    {
        this.id = id;
    }

    public String getNombre() 
    {
        return nombre;
    }

    public void setNombre(String nombre) 
    {
        this.nombre = nombre;
    }

    public BigDecimal getPrecio() 
    {
        return precio;
    }

    public void setPrecio(BigDecimal precio) 
    {
        this.precio = precio;
    }

    public int getStock() 
    {
        return stock;
    }

    public void setStock(int stock) 
    {
        this.stock = stock;
    }

    public Categoria getCategoria() 
    {
        return categoria;
    }

    public void setCategoria(Categoria categoria) 
    {
        this.categoria = categoria;
    }
    
    public String getImagen() {
    	return imagen;
	}

	public void setImagen(String imagen) {
		this.imagen = imagen;
	}

    @Override
    public String toString() 
    {
        String nombreCategoria = (categoria != null) ? categoria.getNombre() : "sin categoría";
        return "ID: " + id +
                " | " + nombre +
                " | $" + precio +
                " | Stock: " + stock +
                " | Categoría: " + nombreCategoria;
    }

    public void mostrar() 
    {
        System.out.println(this);
    }
}
