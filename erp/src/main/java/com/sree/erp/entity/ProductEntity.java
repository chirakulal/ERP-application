package com.sree.erp.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

import javax.persistence.*;
import java.math.BigDecimal;


@Entity
@Table(name = "products")
@Data
@NoArgsConstructor
@AllArgsConstructor
@NamedQuery(name = "ProductEntity.getByProductCode",
        query = "SELECT count(p.productCode) FROM ProductEntity p")

@NamedQuery(name = "ProductEntity.findAllProducts",
        query = "SELECT p FROM ProductEntity p"
)
public class ProductEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "product_code", unique = true, nullable = false, length = 50)
    private String productCode;

    @Column(name = "product_name", nullable = false)
    private String productName;

    @Column(length = 100)
    private String category;

    @Column(length = 20)
    private String unitOfMeasure;

    @Column(name = "purchase_price", precision = 10, scale = 2)
    private BigDecimal purchasePrice;

    @Column(name = "selling_price", precision = 10, scale = 2)
    private BigDecimal sellingPrice;

    @Column(name = "reorder_level")
    private Integer reorderLevel;

    @Column(name = "current_stock")
    private Integer currentStock = 0;
}
