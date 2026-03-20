package com.atguigu.elm.controller;

import com.atguigu.elm.pojo.Food;
import com.atguigu.elm.service.FoodService;
import com.atguigu.elm.service.impl.FoodServiceImpl;
import jakarta.servlet.http.HttpServletRequest;

import java.util.List;

public class FoodController {
    public Object listFoodByBusinessId(HttpServletRequest request) throws Exception{
        Integer businessId = Integer.valueOf(request.getParameter("businessId"));
        FoodService service = new FoodServiceImpl();
        List<Food> list = service.listFoodByBusinessId(businessId);
        return list;
    }
}
