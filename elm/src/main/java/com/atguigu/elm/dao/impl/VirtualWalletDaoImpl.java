package com.atguigu.elm.dao.impl;

import com.atguigu.elm.dao.VirtualWalletDao;
import com.atguigu.elm.pojo.VirtualWallet;
import com.atguigu.elm.util.DBUtil;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class VirtualWalletDaoImpl implements VirtualWalletDao {
    private Connection con = null;
    private PreparedStatement pst = null;
    private ResultSet rs = null;

    @Override
    public VirtualWallet getByUserId(String userId) throws Exception {
        VirtualWallet wallet = null;
        String sql = "select * from virtualwallet where userId=?";
        try {
            con = DBUtil.getConnection();
            pst = con.prepareStatement(sql);
            pst.setString(1, userId);
            rs = pst.executeQuery();
            if (rs.next()) {
                wallet = new VirtualWallet();
                wallet.setWalletId(rs.getInt("walletId"));
                wallet.setBalance(rs.getBigDecimal("balance"));
                wallet.setUserId(rs.getString("userId"));
            }
        } finally {
            DBUtil.close(rs, pst);
        }
        return wallet;
    }

    @Override
    public int insert(VirtualWallet wallet) throws Exception {
        int num = 0;
        String sqlMax = "select coalesce(max(walletId),0)+1 from virtualwallet";
        String sql = "insert into virtualwallet values(?,?,?)";
        try {
            con = DBUtil.getConnection();
            pst = con.prepareStatement(sqlMax);
            rs = pst.executeQuery();
            int nextId = 1;
            if (rs.next()) nextId = rs.getInt(1);
            DBUtil.close(rs, pst);

            pst = con.prepareStatement(sql);
            pst.setInt(1, nextId);
            pst.setBigDecimal(2, wallet.getBalance() != null ? wallet.getBalance() : BigDecimal.ZERO);
            pst.setString(3, wallet.getUserId());
            num = pst.executeUpdate();
        } finally {
            DBUtil.close(pst);
        }
        return num;
    }

    @Override
    public int updateBalance(String userId, BigDecimal newBalance) throws Exception {
        int num = 0;
        String sql = "update virtualwallet set balance=? where userId=?";
        try {
            con = DBUtil.getConnection();
            pst = con.prepareStatement(sql);
            pst.setBigDecimal(1, newBalance);
            pst.setString(2, userId);
            num = pst.executeUpdate();
        } finally {
            DBUtil.close(pst);
        }
        return num;
    }
}
