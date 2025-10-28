package com.sree.erp.repository;

import com.sree.erp.entity.ProductEntity;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Query;
import java.util.Collections;
import java.util.List;

@Repository
@Slf4j
public class ProductRepositoryImpl implements ProductRepository {

    public ProductRepositoryImpl() {
        log.info("ProductRepositoryImpl initialized");
    }


    @Autowired
    private EntityManagerFactory entityManagerFactory;




    @Override
    public long count() {
        EntityManager entityManager = null;
        try{
            entityManager = entityManagerFactory.createEntityManager();
         Query query= entityManager.createNamedQuery("ProductEntity.getByProductCode");
         long count= (long) query.getSingleResult();
         return count;
        }catch (Exception e){
            e.printStackTrace();
        }finally {
            if (entityManager != null && entityManager.isOpen()) {
                entityManager.close();
            }
        }
        return 0;
    }

    @Override
    public boolean save(ProductEntity productEntity) {
        EntityManager entityManager = null;
        EntityTransaction entityTransaction = null;

        try{
            entityManager=entityManagerFactory.createEntityManager();
            entityTransaction=entityManager.getTransaction();
            entityTransaction.begin();
            entityManager.persist(productEntity);
            entityTransaction.commit();
            return true;

        }catch (Exception e){
            if (entityTransaction !=null){
                entityTransaction.rollback();
            }
            e.printStackTrace();
        }finally {
            if (entityManager != null && entityManager.isOpen()) {
                entityManager.close();
            }
        }
        return false;
    }

    @Override
    public List<ProductEntity> findAllProduct() {
        EntityManager entityManager = null;
        try {
            entityManager = entityManagerFactory.createEntityManager();
            Query query = entityManager.createNamedQuery("ProductEntity.findAllProducts");
            List<ProductEntity> productEntities = query.getResultList();
            log.info("Retrieved products: {}", productEntities);
            return productEntities;
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (entityManager != null && entityManager.isOpen()) {
                entityManager.close();
            }
        }
        return Collections.emptyList();
    }

}
