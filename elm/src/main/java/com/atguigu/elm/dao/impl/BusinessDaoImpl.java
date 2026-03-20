package com.atguigu.elm.dao.impl;

import com.atguigu.elm.dao.BusinessDao;
import com.atguigu.elm.pojo.Business;
import com.atguigu.elm.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class BusinessDaoImpl implements BusinessDao {
    private Connection con = null;
    private PreparedStatement pst = null;
    private ResultSet rs = null;
    @Override
    public List<Business> listBusinessByOrderTypeId(Integer orderTypeId) throws Exception {
        List<Business> list = new ArrayList<>();
        String sql = "select businessId, businessName, businessAddress, businessExplain,businessImg, orderTypeId, starPrice, deliveryPrice, remarks from business where orderTypeId=? order by businessId";
        try {
            con = DBUtil.getConnection();
            pst = con.prepareStatement(sql);
            pst.setInt(1, orderTypeId);
            rs = pst.executeQuery();
            while(rs.next()) {
                Business business = new Business();
                business.setBusinessId(rs.getInt("businessId"));
                business.setBusinessName(rs.getString("businessName"));
                business.setBusinessAddress(rs.getString("businessAddress"));
                business.setBusinessExplain(rs.getString("businessExplain"));
                business.setBusinessImg(rs.getString("businessImg"));
                business.setOrderTypeId(rs.getInt("orderTypeId"));
                business.setStarPrice(rs.getDouble("starPrice"));
                business.setDeliveryPrice(rs.getDouble("deliveryPrice"));
                business.setRemarks(rs.getString("remarks"));
                list.add(business);
            }
        }finally {
            DBUtil.close(rs,pst);
        }
        return list;
    }

    @Override
    public Business getBusinessById(Integer businessId) throws Exception{
        Business business = null;
        String sql = "select businessId, businessName, businessAddress, businessExplain,businessImg, orderTypeId, starPrice, deliveryPrice, remarks from business where businessId=?";
        try {
            con = DBUtil.getConnection();
            pst = con.prepareStatement(sql);
            pst.setInt(1, businessId);
            rs = pst.executeQuery();
            while(rs.next()) {
                business = new Business();
                business.setBusinessId(rs.getInt("businessId"));
                business.setBusinessName(rs.getString("businessName"));
                business.setBusinessAddress(rs.getString("businessAddress"));
                business.setBusinessExplain(rs.getString("businessExplain"));
                business.setBusinessImg(rs.getString("businessImg"));
                business.setOrderTypeId(rs.getInt("orderTypeId"));
                business.setStarPrice(rs.getDouble("starPrice"));
                business.setDeliveryPrice(rs.getDouble("deliveryPrice"));
                business.setRemarks(rs.getString("remarks"));
            }
        }finally {
            DBUtil.close(rs,pst);
        }
        return business;
    }

    @Override
    public List<Business> listBusiness(String businessName, String businessAddress) throws Exception {
        List<Business> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("select * from business where 1=1 ");
        List<String> params = new ArrayList<>();
        if (businessName != null && !businessName.trim().isEmpty()) {
            sql.append(" and businessName like ? ");
            params.add("%" + businessName.trim() + "%");
        }
        if (businessAddress != null && !businessAddress.trim().isEmpty()) {
            sql.append(" and businessAddress like ? ");
            params.add("%" + businessAddress.trim() + "%");
        }
        sql.append(" order by businessId");
        try {
            con = DBUtil.getConnection();
            pst = con.prepareStatement(sql.toString());
            for (int i = 0; i < params.size(); i++) {
                pst.setString(i + 1, params.get(i));
            }
            rs = pst.executeQuery();
            while (rs.next()) {
                Business business = new Business();
                business.setBusinessId(rs.getInt("businessId"));
                business.setPassword(rs.getString("password"));
                business.setBusinessName(rs.getString("businessName"));
                business.setBusinessAddress(rs.getString("businessAddress"));
                business.setBusinessExplain(rs.getString("businessExplain"));
                business.setBusinessImg(rs.getString("businessImg"));
                business.setOrderTypeId(rs.getInt("orderTypeId"));
                business.setStarPrice(rs.getDouble("starPrice"));
                business.setDeliveryPrice(rs.getDouble("deliveryPrice"));
                business.setRemarks(rs.getString("remarks"));
                list.add(business);
            }
        } finally {
            DBUtil.close(rs, pst);
        }
        return list;
    }

    @Override
    public int saveBusiness(Business business) throws Exception {
        int result = 0;
        String sql = "insert into business(password,businessName,businessAddress,businessExplain,businessImg,orderTypeId,starPrice,deliveryPrice,remarks) values(?,?,?,?,?,?,?,?,?)";
        try {
            con = DBUtil.getConnection();
            pst = con.prepareStatement(sql);
            pst.setString(1, business.getPassword() != null ? business.getPassword() : "123");
            pst.setString(2, business.getBusinessName());
            pst.setString(3, business.getBusinessAddress() != null ? business.getBusinessAddress() : "");
            pst.setString(4, business.getBusinessExplain() != null ? business.getBusinessExplain() : "");
            pst.setString(5, business.getBusinessImg() != null ? business.getBusinessImg() : "");
            pst.setInt(6, business.getOrderTypeId() != null ? business.getOrderTypeId() : 1);
            pst.setDouble(7, business.getStarPrice());
            pst.setDouble(8, business.getDeliveryPrice());
            pst.setString(9, business.getRemarks());
            result = pst.executeUpdate();
        } finally {
            DBUtil.close(null, pst);
        }
        return result;
    }

    @Override
    public int updateBusiness(Business business) throws Exception {
        int result = 0;
        String sql = "update business set businessName=?,businessAddress=?,businessExplain=?,businessImg=?,orderTypeId=?,starPrice=?,deliveryPrice=?,remarks=? where businessId=?";
        try {
            con = DBUtil.getConnection();
            pst = con.prepareStatement(sql);
            pst.setString(1, business.getBusinessName());
            pst.setString(2, business.getBusinessAddress());
            pst.setString(3, business.getBusinessExplain());
            pst.setString(4, business.getBusinessImg());
            pst.setInt(5, business.getOrderTypeId());
            pst.setDouble(6, business.getStarPrice());
            pst.setDouble(7, business.getDeliveryPrice());
            pst.setString(8, business.getRemarks());
            pst.setInt(9, business.getBusinessId());
            result = pst.executeUpdate();
        } finally {
            DBUtil.close(null, pst);
        }
        return result;
    }

    @Override
    public int removeBusiness(Integer businessId) throws Exception {
        int result = 0;
        String delFoodSql = "delete from food where businessId=?";
        String delBusinessSql = "delete from business where businessId=?";
        try {
            con = DBUtil.getConnection();
            con.setAutoCommit(false);
            pst = con.prepareStatement(delFoodSql);
            pst.setInt(1, businessId);
            pst.executeUpdate();
            pst.close();
            pst = con.prepareStatement(delBusinessSql);
            pst.setInt(1, businessId);
            result = pst.executeUpdate();
            con.commit();
        } catch (Exception e) {
            if (con != null) {
                try { con.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
            }
            throw e;
        } finally {
            DBUtil.close(null, pst, con);
        }
        return result;
    }

    @Override
    public Business getBusinessByIdByPass(Integer businessId, String password) throws Exception {
        Business business = null;
        String sql = "select * from business where businessId=? and password=?";
        try {
            con = DBUtil.getConnection();
            pst = con.prepareStatement(sql);
            pst.setInt(1, businessId);
            pst.setString(2, password);
            rs = pst.executeQuery();
            if (rs.next()) {
                business = new Business();
                business.setBusinessId(rs.getInt("businessId"));
                business.setPassword(rs.getString("password"));
                business.setBusinessName(rs.getString("businessName"));
                business.setBusinessAddress(rs.getString("businessAddress"));
                business.setBusinessExplain(rs.getString("businessExplain"));
                business.setBusinessImg(rs.getString("businessImg"));
                business.setOrderTypeId(rs.getInt("orderTypeId"));
                business.setStarPrice(rs.getDouble("starPrice"));
                business.setDeliveryPrice(rs.getDouble("deliveryPrice"));
                business.setRemarks(rs.getString("remarks"));
            }
        } finally {
            DBUtil.close(rs, pst);
        }
        return business;
    }

}