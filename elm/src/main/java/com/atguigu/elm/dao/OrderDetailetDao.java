package com.atguigu.elm.dao;

import com.atguigu.elm.pojo.OrderDetailet;



import java.util.List;

public interface OrderDetailetDao {
    public int saveOrderDetailetBatch(List<OrderDetailet> list) throws Exception;
    public List<OrderDetailet> listOrderDetailetByOrderId(Integer orderId) throws Exception;
}
