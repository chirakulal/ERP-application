package com.sree.erp.controller;

import com.sree.erp.dto.ProductDto;
import com.sree.erp.service.ProductService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

import java.util.List;

@Controller
@RequestMapping("/")
@Slf4j
public class LayoutController {

    @Autowired
    private ProductService productService;


    public LayoutController() {
        log.info("LayoutController initialized");
    }


    @GetMapping("/")
    public String index() {
        return "layout"; // maps to layout.jsp (your main ERP page)
    }

    // Dashboard content
    @GetMapping("dashboard")
    @ResponseBody
    public String dashboard() {
        return "dashboard"; // maps to dashboard.jsp
    }
    @GetMapping("products")

    public ModelAndView showProductsPage(ModelAndView modelAndView) {

        log.info("Running View Product Page");
        List<ProductDto> products = productService.getAllProducts();
        log.info("Fetched products: {}", products);
        modelAndView.addObject("products", products);
        modelAndView.setViewName("product");
        return modelAndView;
    }

    // Stock content
    @GetMapping("stock")

    public ModelAndView showStockPage(ModelAndView modelAndView) {


        return modelAndView; // maps to stock.jsp
    }

    // Sales content
    @GetMapping("sales")

    public String showSalesPage() {
        return "sales"; // maps to sales.jsp
    }

    // Purchase content
    @GetMapping("purchase")
    public ModelAndView showPurchasePage(ModelAndView modelAndView) {
        List<ProductDto> products = productService.getAllProducts();
        modelAndView.addObject("products", products);
        modelAndView.setViewName("purchase");
        return modelAndView;// maps to purchase.jsp
    }

    // Reports content
    @GetMapping("reports")

    public String showReportsPage() {
        return "reports"; // maps to reports.jsp
    }


}
