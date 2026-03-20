package com.atguigu.elm.controller;

import com.atguigu.elm.pojo.Food;
import com.atguigu.elm.service.FoodService;
import com.atguigu.elm.service.impl.FoodServiceImpl;
import jakarta.servlet.http.HttpServletRequest;

import java.util.List;

public class AdminFoodController {
    private FoodService service = new FoodServiceImpl();

    public Object listFoodByBusinessId(HttpServletRequest request) throws Exception {
        Integer businessId = Integer.valueOf(request.getParameter("businessId"));
        List<Food> list = service.listFoodByBusinessId(businessId);
        return list;
    }

    public Object getFoodById(HttpServletRequest request) throws Exception {
        Integer foodId = Integer.valueOf(request.getParameter("foodId"));
        Food food = service.getFoodById(foodId);
        return food;
    }

    public Object saveFood(HttpServletRequest request) throws Exception {
        Food food = parseFood(request);
        int result = service.saveFood(food);
        return result;
    }

    public Object updateFood(HttpServletRequest request) throws Exception {
        Food food = parseFood(request);
        food.setFoodId(Integer.valueOf(request.getParameter("foodId")));
        int result = service.updateFood(food);
        return result;
    }

    public Object removeFood(HttpServletRequest request) throws Exception {
        Integer foodId = Integer.valueOf(request.getParameter("foodId"));
        int result = service.removeFood(foodId);
        return result;
    }

    private Food parseFood(HttpServletRequest request) {
        Food food = new Food();
        food.setFoodName(request.getParameter("foodName"));
        food.setFoodExplain(request.getParameter("foodExplain"));
        food.setFoodImg(request.getParameter("foodImg"));
        String price = request.getParameter("foodPrice");
        food.setFoodPrice(price != null && !price.isEmpty() ? Double.parseDouble(price) : 0);
        String bid = request.getParameter("businessId");
        food.setBusinessId(bid != null && !bid.isEmpty() ? Integer.valueOf(bid) : null);
        food.setRemarks(request.getParameter("remarks"));
        return food;
    }
}
