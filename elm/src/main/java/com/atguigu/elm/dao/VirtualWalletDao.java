package com.atguigu.elm.dao;

import com.atguigu.elm.pojo.VirtualWallet;

import java.math.BigDecimal;

public interface VirtualWalletDao {
    VirtualWallet getByUserId(String userId) throws Exception;
    int insert(VirtualWallet wallet) throws Exception;
    int updateBalance(String userId, BigDecimal newBalance) throws Exception;
}
