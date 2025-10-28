package com.sree.erp.repository;

import com.sree.erp.entity.PurchaseEntity;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.stereotype.Service;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;


@Repository
@Slf4j
public class PurchaseRepositoryImpl implements PurchaseRepository{

    public PurchaseRepositoryImpl() {
        log.info("PurchaseRepositoryImpl initialized");
    }

    @Autowired
    private EntityManagerFactory entityManagerFactory;


    @Override
    public boolean savePurchaseOrder(PurchaseEntity purchaseEntity) {
        log.info("Saving PurchaseEntity: {}", purchaseEntity);
        EntityManager entityManager =null;
        EntityTransaction entityTransaction = null;
        try {
           entityManager = entityManagerFactory.createEntityManager();
           entityTransaction = entityManager.getTransaction();
           entityTransaction.begin();
              entityManager.persist(purchaseEntity);
              entityTransaction.commit();
            return true;
        } catch (Exception e) {
            if (entityTransaction != null && entityTransaction.isActive()) {
                entityTransaction.rollback();
            }
            e.printStackTrace();
        } finally {
            if (entityManager != null && entityManager.isOpen()) {
                entityManager.close();
            }
        }

        return false;
    }

}
