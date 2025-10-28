package com.sree.erp.service;

import com.sree.erp.dto.ProductDto;

import java.util.List;

public interface ProductService {

    boolean saveProduct(ProductDto productDto);

    List<ProductDto> getAllProducts();

   // List<ProductDto> getAllProductName();
}
