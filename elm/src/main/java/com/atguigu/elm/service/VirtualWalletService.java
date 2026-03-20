package com.atguigu.elm.service;

import java.math.BigDecimal;

public interface VirtualWalletService {
    BigDecimal getBalance(String userId);
    int recharge(String userId, BigDecimal amount);
    int payOrder(String userId, Integer orderId);
}
