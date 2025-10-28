package com.sree.erp.controller;


import com.sree.erp.dto.PurchaseDto;
import com.sree.erp.service.PurchaseService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
@Slf4j
public class PurchaseController {

    @Autowired
    private PurchaseService purchaseService;

    @PostMapping("purchaseSave")
    public ModelAndView savePurchase(ModelAndView modelAndView, PurchaseDto purchaseDto){

        boolean result= purchaseService.savePurchaseOrder(purchaseDto);
        if(result){
            log.info("Purchase order saved successfully.");
            modelAndView.addObject("success", "Purchase order saved successfully.");
        }else{
            log.error("Failed to save purchase order.");
            modelAndView.addObject("error", "Failed to save purchase order.");
        }
        modelAndView.setViewName("purchase");

        return modelAndView;
    }

}
