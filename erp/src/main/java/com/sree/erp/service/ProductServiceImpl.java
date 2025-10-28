package com.sree.erp.service;

import com.sree.erp.dto.ProductDto;
import com.sree.erp.entity.ProductEntity;
import com.sree.erp.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;


@Service
public class ProductServiceImpl implements ProductService {

    @Autowired
   private ProductRepository productRepository;


    @Override
    public boolean saveProduct(ProductDto productDto) {
        ProductEntity productEntity = new ProductEntity();
        productEntity.setProductName(productDto.getProductName());
        productEntity.setCategory(productDto.getCategory());
        productEntity.setUnitOfMeasure(productDto.getUnitOfMeasure());
        productEntity.setPurchasePrice(productDto.getPurchasePrice());
        productEntity.setSellingPrice(productDto.getSellingPrice());
        productEntity.setReorderLevel(productDto.getReorderLevel());
        productEntity.setCurrentStock(productDto.getCurrentStock());
        if (productDto.getProductCode() == null || productDto.getProductCode().isEmpty()) {
            long count = productRepository.count();
            productEntity.setProductCode(String.format("P%05d", count + 1));
        } else {
            productEntity.setProductCode(productDto.getProductCode());
        }
        boolean result = productRepository.save(productEntity);

        return result;
        // Additional mapping logic here
    }

    @Override
    public List<ProductDto> getAllProducts() {
        List<ProductDto> productDtos = new ArrayList<>();

        List<ProductEntity> productEntities = productRepository.findAllProduct();

        for (ProductEntity entity : productEntities) {
            ProductDto dto = new ProductDto();
            dto.setProductCode(entity.getProductCode());
            dto.setProductName(entity.getProductName());
            dto.setCategory(entity.getCategory());
            dto.setUnitOfMeasure(entity.getUnitOfMeasure());
            dto.setPurchasePrice(entity.getPurchasePrice());
            dto.setSellingPrice(entity.getSellingPrice());
            dto.setReorderLevel(entity.getReorderLevel());
            dto.setCurrentStock(entity.getCurrentStock());
            // Add dto to a list to return
            productDtos.add(dto);

        }


        return productDtos; // Replace with actual list of ProductDto
    }

//    @Override
//    public List<ProductDto> getAllProductName() {
//
//        List<ProductDto> productDtos = new ArrayList<>();
//
//        List<ProductEntity> productEntities = productRepository.findAllProduct();
//
//        for (ProductEntity entity : productEntities) {
//            ProductDto dto = new ProductDto();
//            dto.setProductName(entity.getProductName());
//            productDtos.add(dto);
//        }
//
//        return productDtos;
//    }
}
