package com.library.dao;

import com.library.pojo.Category;
import java.util.List;

public interface CategoryDao {
    // 查询所有分类
    List<Category> getAllCategories();
    
    // 根据ID查询分类
    Category selectById(Integer id);
    
    // 插入分类
    int insert(Category category);
    
    // 更新分类
    int update(Category category);
    
    // 删除分类
    int delete(Integer id);
}
