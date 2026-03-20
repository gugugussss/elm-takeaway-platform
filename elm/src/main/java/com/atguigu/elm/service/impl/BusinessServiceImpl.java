package com.atguigu.elm.service.impl;

import com.atguigu.elm.dao.BusinessDao;
import com.atguigu.elm.dao.impl.BusinessDaoImpl;
import com.atguigu.elm.pojo.Business;
import com.atguigu.elm.service.BusinessService;
import com.atguigu.elm.util.DBUtil;

import java.util.ArrayList;
import java.util.List;

public class BusinessServiceImpl implements BusinessService {
    @Override
    public List<Business> listBusinessByOrderTypeId(Integer orderTypeId) {
        List<Business> list = new ArrayList<>();
        BusinessDao dao = new BusinessDaoImpl();
        try {
            DBUtil.getConnection();
            list = dao.listBusinessByOrderTypeId(orderTypeId);
        }catch (Exception e) {
            e.printStackTrace();
        }finally {
            DBUtil.close();
        }
        return list;
    }

    @Override
    public Business getBusinessById(Integer businessId) {
        Business business = null;
        BusinessDao dao = new BusinessDaoImpl();
        try {
            DBUtil.getConnection();
            business = dao.getBusinessById(businessId);
        }catch (Exception e) {
            e.printStackTrace();
        }finally {
            DBUtil.close();
        }
        return business;
    }

    @Override
    public List<Business> listBusiness(String businessName, String businessAddress) throws Exception {
        BusinessDao dao = new BusinessDaoImpl();
        try {
            DBUtil.getConnection();
            return dao.listBusiness(businessName, businessAddress);
        } finally {
            DBUtil.close();
        }
    }

    @Override
    public int saveBusiness(Business business) throws Exception {
        BusinessDao dao = new BusinessDaoImpl();
        try {
            DBUtil.getConnection();
            return dao.saveBusiness(business);
        } finally {
            DBUtil.close();
        }
    }

    @Override
    public int updateBusiness(Business business) throws Exception {
        BusinessDao dao = new BusinessDaoImpl();
        try {
            DBUtil.getConnection();
            return dao.updateBusiness(business);
        } finally {
            DBUtil.close();
        }
    }

    @Override
    public int removeBusiness(Integer businessId) throws Exception {
        BusinessDao dao = new BusinessDaoImpl();
        try {
            DBUtil.getConnection();
            return dao.removeBusiness(businessId);
        } finally {
            DBUtil.close();
        }
    }

    @Override
    public Business getBusinessByIdByPass(Integer businessId, String password) throws Exception {
        BusinessDao dao = new BusinessDaoImpl();
        try {
            DBUtil.getConnection();
            return dao.getBusinessByIdByPass(businessId, password);
        } finally {
            DBUtil.close();
        }
    }
}
