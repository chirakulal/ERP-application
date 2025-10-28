package com.sree.erp.repository;

import com.sree.erp.entity.ProductEntity;

import java.util.List;

public interface ProductRepository {
    long count();

    boolean save(ProductEntity productEntity);

    List<ProductEntity> findAllProduct();


}
