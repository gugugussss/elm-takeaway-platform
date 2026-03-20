package com.atguigu.elm.dao;

import com.atguigu.elm.pojo.Admin;

public interface AdminDao {
    Admin getAdminByNameByPass(String adminName, String password) throws Exception;
}
