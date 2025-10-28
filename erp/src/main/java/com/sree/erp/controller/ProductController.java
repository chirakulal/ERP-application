package com.sree.erp.controller;

import com.sree.erp.dto.ProductDto;
import com.sree.erp.service.ProductService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@Slf4j
public class ProductController {

    @Autowired
    private ProductService productService;

    public ProductController() {
        log.info("ProductController initialized");
    }

    @PostMapping("/saveProduct")
    public ModelAndView saveProduct(ProductDto productDto, ModelAndView modelAndView) {
        log.info("Saving product: {}", productDto);

        boolean result = productService.saveProduct(productDto);
        if (result) {
            modelAndView.addObject("success", "Product saved successfully");
        } else {
            modelAndView.addObject("error", "Failed to save product");
        }
        modelAndView.setViewName("redirect:/products");

        return modelAndView;
    }

//    @GetMapping("products")
//    public ModelAndView viewProduct(ModelAndView modelAndView) {
//        log.info("Running View Product Page");
//        List<ProductDto> products = productService.getAllProducts();
//        log.info("Fetched products: {}", products);
//        modelAndView.addObject("products", products);
//        modelAndView.setViewName("product");
//        return modelAndView;
//    }


//    @GetMapping(value = "names")
//    public ModelAndView getAllProductNames(ModelAndView modelAndView) {
//        List<ProductDto> products = productService.getAllProducts();
//        modelAndView.addObject("products", products);
//        modelAndView.setViewName("purchase");
//        return modelAndView;
//    }



}
