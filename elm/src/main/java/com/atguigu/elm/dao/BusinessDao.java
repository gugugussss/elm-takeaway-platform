package com.atguigu.elm.dao;

import com.atguigu.elm.pojo.Business;

import java.util.List;

public interface BusinessDao {
    public List<Business> listBusinessByOrderTypeId(Integer orderTypeId) throws Exception;
    public Business getBusinessById(Integer businessId) throws Exception;
    List<Business> listBusiness(String businessName, String businessAddress) throws Exception;
    int saveBusiness(Business business) throws Exception;
    int updateBusiness(Business business) throws Exception;
    int removeBusiness(Integer businessId) throws Exception;
    Business getBusinessByIdByPass(Integer businessId, String password) throws Exception;
}
