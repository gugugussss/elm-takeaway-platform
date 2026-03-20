package com.atguigu.elm.service;

import com.atguigu.elm.pojo.Business;

import java.util.List;

public interface BusinessService {
    List<Business> listBusinessByOrderTypeId(Integer orderTypeId);
    Business getBusinessById(Integer businessId);
    List<Business> listBusiness(String businessName, String businessAddress) throws Exception;
    int saveBusiness(Business business) throws Exception;
    int updateBusiness(Business business) throws Exception;
    int removeBusiness(Integer businessId) throws Exception;
    Business getBusinessByIdByPass(Integer businessId, String password) throws Exception;
}
