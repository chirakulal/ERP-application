package com.sree.erp.service;

import com.sree.erp.dto.PurchaseDto;
import com.sree.erp.entity.ProductEntity;
import com.sree.erp.entity.PurchaseEntity;
import com.sree.erp.repository.ProductRepository;
import com.sree.erp.repository.PurchaseRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;

@Service
@Slf4j
public class PurchaseServiceImpl implements PurchaseService{


    @Autowired
    private PurchaseRepository purchaseRepository;

    @Autowired
    private ProductRepository productRepository;

    public PurchaseServiceImpl() {
        log.info("PurchaseServiceImpl initialized");


    }

    @Override
    public boolean savePurchaseOrder(PurchaseDto purchaseDto) {
        log.info("Saving purchase order: {}", purchaseDto);
        if (purchaseDto == null || purchaseDto.getProduct() == null) {
            return false;
        }

        // Auto-generate PO Number (e.g., PO20251028001)
        String poNumber = "PO" + java.time.LocalDate.now().toString().replace("-", "")
                + String.format("%03d", (int) (Math.random() * 1000));

        // Calculate total amount
        BigDecimal totalAmount = purchaseDto.getUnitPrice()
                .multiply(BigDecimal.valueOf(purchaseDto.getQuantity()));

        // Convert DTO → Entity
        PurchaseEntity purchaseEntity = new PurchaseEntity();
        purchaseEntity.setPoNumber(poNumber);
        purchaseEntity.setPurchaseDate(purchaseDto.getPurchaseDate());
        purchaseEntity.setVendorName(purchaseDto.getVendorName());
        purchaseEntity.setProduct(purchaseDto.getProduct());
        purchaseEntity.setQuantity(purchaseDto.getQuantity());
        purchaseEntity.setUnitPrice(purchaseDto.getUnitPrice());
        purchaseEntity.setTotalAmount(totalAmount);


        log.info("Converted PurchaseEntity: {}", purchaseEntity);
        // Save Purchase
        boolean result =  purchaseRepository.savePurchaseOrder(purchaseEntity);


        if(result==false){
            log.error("Failed to save purchase order entity.");
            return false;
        }else {
            // Update current stock in Product table
            ProductEntity product = purchaseDto.getProduct();
            int updatedStock = product.getCurrentStock() + purchaseDto.getQuantity();
            product.setCurrentStock(updatedStock);
            productRepository.save(product);

            return true;
        }
    }
}
