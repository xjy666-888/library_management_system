package com.library.dao;

import com.library.pojo.User;
import org.apache.ibatis.annotations.Param;

public interface UserDao {
    // 根据用户名查询用户
    User selectByUsername(@Param("username") String username);
    
    // 根据ID查询用户
    User selectById(@Param("id") Integer id);
    
    // 插入用户
    int insert(User user);
    
    // 更新用户
    int update(User user);
    
    // 删除用户
    int delete(@Param("id") Integer id);
}
