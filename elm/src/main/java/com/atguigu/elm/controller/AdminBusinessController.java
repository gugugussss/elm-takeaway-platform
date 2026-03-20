package com.atguigu.elm.controller;

import com.atguigu.elm.pojo.Business;
import com.atguigu.elm.service.BusinessService;
import com.atguigu.elm.service.impl.BusinessServiceImpl;
import jakarta.servlet.http.HttpServletRequest;

import java.util.List;

public class AdminBusinessController {
    private BusinessService service = new BusinessServiceImpl();

    public Object listBusiness(HttpServletRequest request) throws Exception {
        String businessName = request.getParameter("businessName");
        String businessAddress = request.getParameter("businessAddress");
        List<Business> list = service.listBusiness(businessName, businessAddress);
        return list;
    }

    public Object saveBusiness(HttpServletRequest request) throws Exception {
        Business business = parseBusiness(request);
        int result = service.saveBusiness(business);
        return result;
    }

    public Object updateBusiness(HttpServletRequest request) throws Exception {
        Business business = parseBusiness(request);
        business.setBusinessId(Integer.valueOf(request.getParameter("businessId")));
        int result = service.updateBusiness(business);
        return result;
    }

    public Object removeBusiness(HttpServletRequest request) throws Exception {
        Integer businessId = Integer.valueOf(request.getParameter("businessId"));
        int result = service.removeBusiness(businessId);
        return result;
    }

    public Object getBusinessByIdByPass(HttpServletRequest request) throws Exception {
        Integer businessId = Integer.valueOf(request.getParameter("businessId"));
        String password = request.getParameter("password");
        Business business = service.getBusinessByIdByPass(businessId, password);
        return business;
    }

    private Business parseBusiness(HttpServletRequest request) {
        Business business = new Business();
        String name = request.getParameter("businessName");
        String address = request.getParameter("businessAddress");
        String explain = request.getParameter("businessExplain");
        String img = request.getParameter("businessImg");
        String orderTypeId = request.getParameter("orderTypeId");
        String starPrice = request.getParameter("starPrice");
        String deliveryPrice = request.getParameter("deliveryPrice");
        String remarks = request.getParameter("remarks");
        String pwd = request.getParameter("password");
        business.setBusinessName(name);
        business.setBusinessAddress(address);
        business.setBusinessExplain(explain);
        business.setBusinessImg(img);
        business.setOrderTypeId(orderTypeId != null && !orderTypeId.isEmpty() ? Integer.valueOf(orderTypeId) : 1);
        business.setStarPrice(starPrice != null && !starPrice.isEmpty() ? Double.parseDouble(starPrice) : 0);
        business.setDeliveryPrice(deliveryPrice != null && !deliveryPrice.isEmpty() ? Double.parseDouble(deliveryPrice) : 0);
        business.setRemarks(remarks);
        business.setPassword(pwd);
        return business;
    }
}
