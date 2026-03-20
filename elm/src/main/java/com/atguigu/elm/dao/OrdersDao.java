package com.atguigu.elm.dao;

import com.atguigu.elm.pojo.Orders;

import java.util.List;

public interface OrdersDao {
    public int saveOrders(Orders orders) throws Exception;
    public Orders getOrdersById(Integer orderId) throws Exception;
    public List<Orders> listOrdersByUserId(String userId) throws Exception;

    /**
     * 按“期望的当前状态”更新订单状态。
     * @return 受影响行数（1=成功，0=订单不存在或状态不符合）
     */
    public int updateOrderState(Integer orderId, Integer expectedState, Integer newState);

    /** 直接更新订单为已支付（用于钱包支付，已事前校验过状态） */
    int updateOrderStateToPaid(Integer orderId) throws Exception;
}
