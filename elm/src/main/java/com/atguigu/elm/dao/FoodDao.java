package com.atguigu.elm.dao;

import com.atguigu.elm.pojo.Food;

import java.util.List;

public interface FoodDao {
    public List<Food> listFoodByBusinessId(Integer businessId) throws Exception;
    Food getFoodById(Integer foodId) throws Exception;
    int saveFood(Food food) throws Exception;
    int updateFood(Food food) throws Exception;
    int removeFood(Integer foodId) throws Exception;
}
