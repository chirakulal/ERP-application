package com.sree.erp.repository;

import com.sree.erp.entity.PurchaseEntity;

public interface PurchaseRepository {

    boolean savePurchaseOrder(PurchaseEntity purchaseEntity);
}
