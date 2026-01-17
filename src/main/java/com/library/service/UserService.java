package com.library.service;

import com.library.pojo.User;

public interface UserService {
    // 用户登录
    User login(String username, String password);
    
    // 用户注册
    int register(User user);
    
    // 根据ID查询用户
    User getUserById(Integer id);
    
    // 更新用户信息
    int updateUser(User user);
    
    // 根据用户名查询用户
    User getUserByUsername(String username);
}
