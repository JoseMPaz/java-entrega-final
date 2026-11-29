package com.techlab.api_techlab.config;

import java.math.BigDecimal;

import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import com.techlab.api_techlab.model.Categoria;
import com.techlab.api_techlab.model.Producto;
import com.techlab.api_techlab.repository.CategoriaRepository;
import com.techlab.api_techlab.repository.ProductoRepository;

@Component
public class DataInitializer implements CommandLineRunner {

    private final CategoriaRepository categoriaRepository;
    private final ProductoRepository productoRepository;

    public DataInitializer(CategoriaRepository categoriaRepository, ProductoRepository productoRepository) {
        this.categoriaRepository = categoriaRepository;
        this.productoRepository = productoRepository;
    }

    @Override
    public void run(String... args) {
        // Solo carga datos si la base está vacía
        if (categoriaRepository.count() == 0 && productoRepository.count() == 0) {
            Categoria bicis = new Categoria();
            bicis.setNombre("Bicicletas");
            bicis = categoriaRepository.save(bicis);

            Categoria repuestos = new Categoria();
            repuestos.setNombre("Repuestos");
            repuestos = categoriaRepository.save(repuestos);

            Categoria accesorios = new Categoria();
            accesorios.setNombre("Accesorios");
            accesorios = categoriaRepository.save(accesorios);

            productoRepository.save(new Producto(
                    "Bicicleta Mountain Bike Pro",
                    new BigDecimal("380000"),
                    12,
                    "https://ibb.co...", // <-- Pega aquí tu URL real
                    bicis));

            productoRepository.save(new Producto(
                    "Casco Urbano",
                    new BigDecimal("28000"),
                    3,
                    "https://ibb.co...", // <-- Pega aquí tu URL real
                    accesorios));

            productoRepository.save(new Producto(
                    "Caliper",
                    new BigDecimal("20000"),
                    7,
                    "https://ibb.co...", // <-- Pega aquí tu URL real
                    repuestos));

            productoRepository.save(new Producto(
                    "Cadena",
                    new BigDecimal("15000"),
                    25,
                    "https://ibb.covv302LFB/cadena.jpg",
                    repuestos));
        }
    }
}

