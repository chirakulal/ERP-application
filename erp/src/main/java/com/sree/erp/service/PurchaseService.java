package com.sree.erp.service;

import com.sree.erp.dto.PurchaseDto;

public interface PurchaseService {

    boolean savePurchaseOrder(PurchaseDto purchaseDto);
}
