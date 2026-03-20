package com.atguigu.elm.service;

import com.atguigu.elm.pojo.Orders;

import java.util.List;

public interface OrdersService {
    public int createOrders(String userId,Integer businessId,Integer daId,Double orderTotal);
    public Orders getOrdersById(Integer orderId);
    public List<Orders> listOrdersByUserId(String userId);
    public int OrderPaymentById(Integer orderId);

    /**
     * 取消订单：仅允许 0(待支付) -> 2(已取消)
     */
    public int cancelOrder(Integer orderId);

    /**
     * 完成订单：仅允许 1(已支付) -> 3(已完成)
     */
    public int completeOrder(Integer orderId);

}
